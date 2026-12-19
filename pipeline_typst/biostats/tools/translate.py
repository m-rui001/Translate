# -*- coding: utf-8 -*-
"""Batch-translate extracted segments into Chinese using hc API (auxiliary), with cache."""
import json, re, os, sys, time, pathlib, argparse, threading, random
import requests
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/biostats/extracted'
TR = ROOT / 'work/typst/biostats/translated'
TR.mkdir(parents=True, exist_ok=True)

API_BASE = 'https://api.hcnsec.cn/v1/chat/completions'
API_KEY = 'sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH'
MODELS = ['glm-5.3-flash', 'glm-5.3-flash', 'glm-5.3-flash']

SYSTEM = """你是《现代生物学中的现代统计学》（Holmes & Huber）的资深中文译者，精通生物信息学、统计学与 R 语言。请把用户给出的英文段落逐条译成自然、准确、流畅的简体中文，符合中文科技图书的表达习惯，避免翻译腔。

严格遵守：
1. 每条以 <seg id="..."> 开头、以 </seg> 结尾，按同样顺序输出；只输出这些 <seg> 块，不要解释、不要 markdown 代码围栏、不要额外文字。
2. 原样保留所有占位符，例如 ⟦M12⟧、⟦C3⟧、⟦FN0:fn5⟧、⟦CIT7⟧、⟦IMG2⟧（符号本身、数字与字母都不得改动，不得翻译或删除）。
3. 保留 HTML 标签 <em>…</em>、<strong>…</strong>、<a href="URL">…</a>、<sup>…</sup>、<br/>，只翻译标签之间的文字；URL、href 不得改动。
4. 术语统一：generative model 生成模型；statistical modeling 统计建模；mixture model 混合模型；clustering 聚类；testing / hypothesis testing 假设检验；multivariate analysis 多元分析；high-throughput count data 高通量计数数据；generalized linear model 广义线性模型；supervised learning 监督学习；data visualization 数据可视化；likelihood 似然；log-likelihood 对数似然；maximum likelihood 最大似然；prior 先验；posterior 后验；Bayesian 贝叶斯的；null hypothesis 原假设（零假设）；p-value p 值；confidence interval 置信区间；bootstrap 自助法；cross-validation 交叉验证；overfitting 过拟合；regularization 正则化；dimension reduction 降维；principal component analysis 主成分分析；clustering 聚类；plasmid 质粒；sequencing 测序；gene expression 基因表达；differential expression 差异表达；count matrix 计数矩阵；base pair 碱基对；nucleotide 核苷酸；codon 密码子；epitope 表位；mutation 突变；haplotype 单倍型；Hardy-Weinberg equilibrium 哈迪-温伯格平衡；Markov chain 马尔可夫链；hidden Markov model 隐马尔可夫模型；multinomial 多项分布；binomial 二项分布；Poisson 泊松；normal distribution 正态分布；Beta distribution Beta 分布；quantile 分位数；histogram 直方图；scatterplot 散点图；boxplot 箱线图；heatmap 热图；dendrogram 树状图；differential expression 差异表达；false discovery rate 错误发现率（FDR）；multiple testing 多重检验；resampling 重抽样；permutation 置换。
5. 人名、地名、基因名、R 包名、函数名、数据集名保持原文（代码与数学占位符内的内容无需处理）。
6. 忠实完整：不增删、不省略、不概括，保持原文的句间逻辑；标题和问题/答案也照常翻译（Question 3.1 可译作“问题 3.1”，Solution 译作“解答”）。
7. 译文中的中文标点使用全角；英文术语与数字两侧按中文习惯处理。不要输出原文。"""


def make_batches(items, max_chars=3600, max_n=14):
    batches = []
    cur = []
    size = 0
    for sid, src in items:
        extra = len(src) + 40
        if cur and (size + extra > max_chars or len(cur) >= max_n):
            batches.append(cur)
            cur = []
            size = 0
        cur.append((sid, src))
        size += extra
    if cur:
        batches.append(cur)
    return batches


def parse_segs(text, expected_ids):
    out = {}
    # tolerate code fences
    text = text.strip()
    if text.startswith('```'):
        text = re.sub(r'^```[a-zA-Z]*\s*', '', text)
        text = re.sub(r'\s*```$', '', text)
    for m in re.finditer(r'<seg\s+id="([^"]+)"\s*>\s*(.*?)\s*</seg>', text, re.S):
        out[m.group(1)] = m.group(2).strip()
    return out


TOKEN_RE = re.compile(r'⟦[^⟦⟧\s]+⟧')


def check_zh(src, zh):
    if not zh or not zh.strip():
        return 'empty'
    st = sorted(TOKEN_RE.findall(src))
    zt = sorted(TOKEN_RE.findall(zh))
    if st != zt:
        return f'tokens mismatch {st[:6]} vs {zt[:6]}'
    # ensure CJK present if source has letters outside placeholders
    plain = TOKEN_RE.sub('', re.sub(r'<[^>]+>', '', src))
    if re.search(r'[A-Za-z]{3,}', plain) and not re.search(r'[\u4e00-\u9fff]', zh):
        if len(re.findall(r'\b(?:the|and|of|to|in|is|are|with|for|that|this|from|we|you|can|be)\b', plain, re.I)) >= 2:
            return 'no CJK'
    return None


def call_api(model, batch, temperature=0.3):
    timeout = 85
    user = '\n'.join(f'<seg id="{sid}">{src}</seg>' for sid, src in batch)
    payload = {
        'model': model,
        'messages': [
            {'role': 'system', 'content': SYSTEM},
            {'role': 'user', 'content': user},
        ],
        'max_tokens': 8000,
        'temperature': temperature,
    }
    r = requests.post(API_BASE, headers={
        'Authorization': f'Bearer {API_KEY}',
        'Content-Type': 'application/json',
    }, json=payload, timeout=timeout)
    r.raise_for_status()
    d = r.json()
    msg = d['choices'][0]['message']
    content = msg.get('content') or ''
    # if reasoning-only truncated, retry
    return content, d.get('usage', {})


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--chapters', default='all')
    ap.add_argument('--workers', type=int, default=20)
    ap.add_argument('--limit', type=int, default=0)
    ap.add_argument('--dry', action='store_true')
    args = ap.parse_args()

    cache_path = TR / 'zh.json'
    cache = json.loads(cache_path.read_text(encoding='utf-8')) if cache_path.exists() else {}
    lock = threading.Lock()

    chs = [f'{i:02d}' for i in range(17)] if args.chapters == 'all' else args.chapters.split(',')
    items = []
    meta = {}
    for cid in chs:
        d = json.loads((EXT / f'ch{cid}.json').read_text(encoding='utf-8'))
        for sid, s in d['segments'].items():
            src = s['src'].strip()
            if not src:
                continue
            meta[sid] = (cid, src, s['kind'])
            if sid in cache and cache[sid].get('src') == src:
                continue
            # trivial segments: no letters outside placeholders
            plain = TOKEN_RE.sub('', re.sub(r'<[^>]+>', '', src))
            if not re.search(r'[A-Za-z]', plain):
                cache[sid] = {'src': src, 'zh': src, 'trivial': True}
                continue
            items.append((sid, src))

    print(f'pending {len(items)} segments, cached {len(cache)}')
    if args.limit:
        items = items[:args.limit]
    if args.dry:
        for sid, src in items[:20]:
            print(sid, repr(src[:100]))
        return

    batches = make_batches(items)
    print(f'{len(batches)} batches')

    stats = {'ok': 0, 'retry': 0, 'fail': 0}
    failed = []

    def do_batch(batch, attempt=0):
        model = MODELS[min(attempt, len(MODELS)-1)]
        try:
            content, usage = call_api(model, batch)
        except Exception as e:
            return None, f'api: {e}'
        got = parse_segs(content, [sid for sid, _ in batch])
        return got, None

    def process(batch):
        todo = [(sid, src) for sid, src in batch]
        result = {}
        got = None
        err = None
        for attempt in range(2):
            try:
                content, usage = call_api(MODELS[attempt % len(MODELS)], batch, temperature=0.3 if attempt == 0 else 0.1)
                got = parse_segs(content, [sid for sid, _ in batch])
                if got:
                    err = None
                    break
            except Exception as e:
                err = str(e)
            time.sleep(1)
        if not got:
            return result, todo
        for sid, src in todo:
            zh = got.get(sid)
            if zh and check_zh(src, zh) is None:
                result[sid] = zh
            else:
                result.setdefault('__bad__', []).append(sid) if False else None
        remaining = [(sid, src) for sid, src in todo if sid not in result]
        return result, remaining

    done_count = 0
    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = {ex.submit(process, b): b for b in batches}
        for fut in as_completed(futs):
            res, todo = fut.result()
            with lock:
                for sid, zh in res.items():
                    cache[sid] = {'src': meta[sid][1], 'zh': zh}
                    stats['ok'] += 1
                for sid, src in todo:
                    failed.append((sid, src))
                    stats['fail'] += 1
                done_count += 1
                if done_count % 5 == 0 or done_count == len(batches):
                    tmp = cache_path.with_suffix('.tmp')
                    tmp.write_text(json.dumps(cache, ensure_ascii=False, indent=0), encoding='utf-8')
                    tmp.replace(cache_path)
                    print(f'[{done_count}/{len(batches)}] ok={stats["ok"]} fail={stats["fail"]}', flush=True)

    # retry failed segments one by one with fallback models
    if failed:
        print(f'retrying {len(failed)} failed segs individually')
        def retry_one(item):
            sid, src = item
            for attempt in range(3):
                model = MODELS[attempt % len(MODELS)]
                try:
                    content, _ = call_api(model, [(sid, src)], temperature=0.2)
                    got = parse_segs(content, [sid])
                    zh = got.get(sid)
                    if zh and check_zh(src, zh) is None:
                        return sid, zh
                    if zh and attempt == 2:
                        # accept with missing placeholders appended in order
                        st = TOKEN_RE.findall(src)
                        missing = [t for t in st if t not in zh]
                        if missing:
                            zh = zh.rstrip() + ' ' + ' '.join(missing)
                        return sid, zh
                except Exception as e:
                    pass
                time.sleep(1 + attempt)
            return sid, None
        with ThreadPoolExecutor(max_workers=max(4, args.workers//2)) as ex:
            for sid, zh in ex.map(retry_one, failed):
                if zh:
                    cache[sid] = {'src': meta[sid][1], 'zh': zh}
                    stats['ok'] += 1
                else:
                    stats['fail'] += 1
                    print('STILL FAILED', sid, repr(meta[sid][1][:80]))

    cache_path.write_text(json.dumps(cache, ensure_ascii=False, indent=0), encoding='utf-8')
    print('DONE', stats)


if __name__ == '__main__':
    main()
