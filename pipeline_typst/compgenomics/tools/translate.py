# -*- coding: utf-8 -*-
"""Translate extracted book segments into Simplified Chinese via hc gateway."""
import argparse, json, re, threading, time, pathlib, sys
import requests
from concurrent.futures import ThreadPoolExecutor, as_completed
from collections import Counter

ROOT = pathlib.Path(__file__).resolve().parents[3]
WORK = ROOT / 'work/typst/compgenomics'
META = WORK / 'meta'
TR = WORK / 'translated'
TR.mkdir(parents=True, exist_ok=True)
CACHE_PATH = TR / 'zh.json'
MODELSJSON = pathlib.Path.home() / '.pi' / 'agent' / 'models.json'
_prov = json.loads(MODELSJSON.read_text(encoding='utf-8'))['providers']['hcnsec']
API_BASE = _prov['baseUrl'].rstrip('/') + '/chat/completions'
API_KEY = _prov['apiKey']
MODEL = 'glm-5.3-flash'

CHAPTERS = ['ch00_preface','ch00_author','ch01','ch02','ch03','ch04','ch05',
            'ch06','ch07','ch08','ch09','ch10','ch11']

SYSTEM = """你是《Computational Genomics with R》（作者 Altuna Akalin 等）的资深中文译者，精通基因组学、生物信息学、统计学、机器学习与 R 语言。请把用户给出的英文段落逐条译成自然、准确、流畅的简体中文，符合中文科技图书的表达习惯，避免翻译腔。

严格遵守：
1. 每条以 <seg id="..."> 开头、以 </seg> 结尾，保持原顺序；只输出这些 <seg> 块，不要解释、不要 markdown 代码围栏、不要额外文字。
2. 原样保留所有 ⟦...⟧ 占位符（符号、字母、数字都不得改动、翻译、删除或重排）；它们代表数学公式、代码、URL、交叉引用等。
3. 保留 Typst 标记的原样结构，例如 #heading(level: 1, numbering: none)[...]、#emph[...]、#strong[...]、#link(...)[...]、#box(...)、#scale(...)[...]；只翻译方括号内的自然语言，不要改动 #命令、参数、括号和引号。不要新增或删除 # 标记。
4. 人名、地名、基因名、蛋白名、物种拉丁名、R 包名、函数名、数据集名、软件名保持原文（常见缩写如 DNA、RNA、ChIP-seq、RNA-seq、PCA、NMF、FDR 直接保留）；专业术语统一：
   gene expression 基因表达；sequencing 测序；read 读段；alignment 比对；genome 基因组；transcriptome 转录组；epigenome 表观基因组；methylation 甲基化；peak calling 峰识别（peak 可保留 peak）；differential expression 差异表达；clustering 聚类；dimension reduction 降维；principal component analysis 主成分分析；principal component 主成分；eigenvector 特征向量；eigenvalue 特征值；unsupervised learning 无监督学习；supervised learning 监督学习；cross-validation 交叉验证；overfitting 过拟合；regularization 正则化；feature 特征；sample 样本；training set 训练集；test set 测试集；hypothesis testing 假设检验；p-value p 值；confidence interval 置信区间；bootstrap 自助法；false discovery rate（FDR）错误发现率；multiple testing 多重检验；regression 回归；classification 分类；random forest 随机森林；support vector machine 支持向量机；neural network 神经网络；matrix factorization 矩阵分解；latent variable 潜变量；normalization 归一化；batch effect 批次效应；quality control 质量控制；annotation 注释；genomic interval 基因组区间；coverage 覆盖度；motif 基序；promoter 启动子；enhancer 增强子；silencer 沉默子；insulator 绝缘子；transcription factor 转录因子；histone modification 组蛋白修饰；CpG island CpG 岛；bisulfite sequencing 亚硫酸氢盐测序；multi-omics 多组学。
5. 标题、图注、表注、脚注、习题和提示框也照常译成中文；图注保留 A)、B) 等分图编号。
6. 忠实完整：不增删、不省略、不概括，保持原文句间逻辑；中文使用全角标点，英文术语与数字两侧按中文排版习惯留空格（但不得改坏占位符或标记）。"""

TOKEN_RE = re.compile(r'⟦[^⟦⟧\s]+⟧')
FUNC_RE = re.compile(r'#[A-Za-z][A-Za-z0-9_.-]*')


class Protector:
    def __init__(self):
        self.items = []
        self.by_text = {}

    def tok(self, kind, text):
        key = (kind, text)
        if key in self.by_text:
            return self.by_text[key]
        t = f'⟦{kind}{len(self.items)}⟧'
        self.items.append((t, text))
        self.by_text[key] = t
        return t

    def protect(self, s):
        # Order matters: code spans, math, escaped delimiters, URLs, refs, cites.
        def repl_code(m):
            return self.tok('C', m.group(0))
        s = re.sub(r'`[^`\n]+`', repl_code, s)
        s = re.sub(r'(?<!\\)\$[^$\n]+\$', lambda m: self.tok('M', m.group(0)), s)
        s = re.sub(r'\\[()\[\]$#*_`@<>~-]', lambda m: self.tok('E', m.group(0)), s)
        s = re.sub(r'https?:\\/\\/[^\s\")\]]+|https?://[^\s\")\]]+|mailto:[^\s\")\]]+',
                   lambda m: self.tok('U', m.group(0)), s)
        s = re.sub(r'@(?:fig|sec|tbl|eq)-[A-Za-z0-9_-]+',
                   lambda m: self.tok('R', m.group(0)), s)
        s = re.sub(r'#cite\([^)]*\)', lambda m: self.tok('K', m.group(0)), s)
        s = re.sub(r'image\("[^"]+"\)', lambda m: self.tok('G', m.group(0)), s)
        return s

    def restore(self, s):
        for t, v in self.items:
            s = s.replace(t, v)
        return s


def make_batches(items, max_chars=2200, max_n=6):
    batches, cur, size = [], [], 0
    for cid, sid, src, ptext in items:
        extra = len(ptext) + 50
        if cur and (size + extra > max_chars or len(cur) >= max_n):
            batches.append(cur); cur, size = [], 0
        cur.append((cid, sid, src, ptext)); size += extra
    if cur: batches.append(cur)
    return batches


def parse_segs(text):
    out = {}
    text = text.strip()
    if text.startswith('```'):
        text = re.sub(r'^```[A-Za-z]*\s*', '', text)
        text = re.sub(r'\s*```$', '', text)
    for m in re.finditer(r'<seg\s+id="([^"]+)"\s*>\s*(.*?)\s*</seg>', text, re.S):
        out[m.group(1)] = m.group(2).strip()
    return out


def check(src_ptext, zh_ptext, src_orig):
    if not zh_ptext or not zh_ptext.strip():
        return 'empty'
    if sorted(TOKEN_RE.findall(src_ptext)) != sorted(TOKEN_RE.findall(zh_ptext)):
        return 'tokens mismatch'
    if Counter(FUNC_RE.findall(src_ptext)) != Counter(FUNC_RE.findall(zh_ptext)):
        return 'typst func mismatch'
    if src_ptext.count('[') != zh_ptext.count('[') or src_ptext.count(']') != zh_ptext.count(']'):
        return 'brackets mismatch'
    plain = TOKEN_RE.sub('', src_ptext)
    if re.search(r'[A-Za-z]{3,}', plain) and not re.search(r'[\u4e00-\u9fff]', zh_ptext):
        if len(re.findall(r'\b(?:the|and|of|to|in|is|are|with|for|that|this|from|we|you|can|be)\b', plain, re.I)) >= 2:
            return 'no CJK'
    return None


def call_api(model, batch, temperature=0.25):
    user = '\n'.join(f'<seg id="{cid}__{sid}">{ptext}</seg>' for cid, sid, src, ptext in batch)
    payload = {
        'model': model,
        'messages': [{'role': 'system', 'content': SYSTEM}, {'role': 'user', 'content': user}],
        'max_tokens': 16000,
        'temperature': temperature,
    }
    r = requests.post(API_BASE, headers={'Authorization': f'Bearer {API_KEY}',
                                        'Content-Type': 'application/json'}, json=payload, timeout=65)
    r.raise_for_status()
    d = r.json()
    msg = d['choices'][0]['message']
    return (msg.get('content') or '').strip()


def load_items(chapters):
    items, meta = [], {}
    for cid in chapters:
        d = json.loads((META / f'{cid}.json').read_text(encoding='utf-8'))
        for sid, v in d.items():
            src = v['src'].strip()
            if not src: continue
            low = src.lower()
            plain = re.sub(r'⟦[^⟦⟧\s]+⟧', '', src)
            if not re.search(r'[A-Za-z]{2,}', plain):
                continue
            meta[(cid, sid)] = src
            items.append((cid, sid, src))
    return items, meta


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--chapters', default='all')
    ap.add_argument('--workers', type=int, default=14)
    ap.add_argument('--limit', type=int, default=0)
    ap.add_argument('--dry', action='store_true')
    args = ap.parse_args()
    chapters = CHAPTERS if args.chapters == 'all' else args.chapters.split(',')
    cache = json.loads(CACHE_PATH.read_text(encoding='utf-8')) if CACHE_PATH.exists() else {}
    lock = threading.Lock()
    all_items, meta = load_items(chapters)
    # skip fixed ch11 broken-math placeholder segments
    skip = {('ch11','S086'), ('ch11','S087'), ('ch11','S088')}
    pending = []
    for cid, sid, src in all_items:
        key = f'{cid}__{sid}'
        if (cid, sid) in skip: continue
        if key in cache and cache[key].get('src') == src and cache[key].get('zh'):
            continue
        p = Protector(); ptext = p.protect(src)
        pending.append((cid, sid, src, ptext))
    print(f'segments={len(all_items)} pending={len(pending)} cached={len(cache)}', flush=True)
    if args.dry:
        for cid, sid, src, ptext in pending[:5]: print(cid, sid, repr(ptext[:200]))
        return
    if args.limit: pending = pending[:args.limit]
    batches = make_batches(pending)
    print(f'batches={len(batches)}', flush=True)
    bad = []
    done = 0

    def do_batch(batch):
        ids = [(cid, sid) for cid, sid, _, _ in batch]
        for attempt in range(3):
            try:
                content = call_api(MODEL, batch, temperature=0.25 if attempt == 0 else 0.1)
                got = parse_segs(content)
                out, why = {}, []
                for cid, sid, src, ptext in batch:
                    key = f'{cid}__{sid}'
                    zh = got.get(key)
                    if zh is None:
                        why.append((cid, sid, 'missing')); continue
                    pr = Protector()
                    # recreate token map deterministically
                    for t, v in Protector().items: pass
                    # restore using protector rebuilt on src
                    p2 = Protector(); _ = p2.protect(src)
                    zh_rest = p2.restore(zh)
                    err = check(ptext, zh, src)
                    if err:
                        why.append((cid, sid, err)); continue
                    out[key] = {'src': src, 'zh': zh_rest}
                if out: return out, why
            except Exception as e:
                err = f'api:{e}'
            time.sleep(1 + attempt)
        return {}, [(cid, sid, 'failed') for cid, sid, _, _ in batch]

    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = {ex.submit(do_batch, b): b for b in batches}
        for fut in as_completed(futs):
            out, why = fut.result()
            with lock:
                for k, v in out.items(): cache[k] = v
                bad.extend(why)
                done += 1
                if done % 3 == 0 or done == len(batches):
                    tmp = CACHE_PATH.with_suffix('.tmp')
                    tmp.write_text(json.dumps(cache, ensure_ascii=False, indent=0), encoding='utf-8')
                    tmp.replace(CACHE_PATH)
                    print(f'[{done}/{len(batches)}] ok={len(cache)} bad={len(bad)}', flush=True)
    # retry bad individually
    if bad:
        print('retrying', len(bad), 'bad segments', flush=True)
        def retry_one(b):
            cid, sid, _ = b
            src = meta[(cid, sid)]
            p = Protector(); ptext = p.protect(src)
            for attempt in range(4):
                try:
                    content = call_api(MODEL, [(cid, sid, src, ptext)], temperature=0.15)
                    got = parse_segs(content)
                    zh = got.get(f'{cid}__{sid}')
                    if zh and check(ptext, zh, src) is None:
                        p2 = Protector(); p2.protect(src)
                        return f'{cid}__{sid}', {'src': src, 'zh': p2.restore(zh)}
                    if attempt == 3 and zh:
                        p2 = Protector(); p2.protect(src)
                        return f'{cid}__{sid}', {'src': src, 'zh': p2.restore(zh)}
                except Exception:
                    pass
                time.sleep(1 + attempt)
            return None, None
        with ThreadPoolExecutor(max_workers=max(4, args.workers // 2)) as ex:
            for k, v in ex.map(retry_one, bad):
                if k:
                    cache[k] = v
                else:
                    print('STILL FAILED', k, flush=True)
    CACHE_PATH.write_text(json.dumps(cache, ensure_ascii=False, indent=0), encoding='utf-8')
    print('DONE cached=', len(cache), 'bad=', len(bad), flush=True)

if __name__ == '__main__':
    main()
