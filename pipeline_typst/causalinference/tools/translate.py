# -*- coding: utf-8 -*-
"""Translate extracted segments of What If into Chinese via the hcnsec API, with cache."""
import json, re, time, random, threading, argparse, pathlib
import requests
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/causalinference/extracted'
TR = ROOT / 'work/typst/causalinference/translated'
TR.mkdir(parents=True, exist_ok=True)

API_BASE = 'https://api.hcnsec.cn/v1/chat/completions'
API_KEY = 'sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH'
MODELS = ['glm-5.3', 'glm-5.3-flash', 'glm-5.3']

SYSTEM = """你是流行病学与因果推断领域的中文译者。用户会给出若干以 <seg id="..."> 开头的英文段落（出自 Hernán & Robins《Causal Inference: What If》），请逐段完整译成自然、准确、流畅的简体中文，并严格按原顺序以 <seg id="...">译文</seg> 的格式输出。只输出这些 <seg> 块，不要输出任何解释、标题或 markdown 代码块。

翻译要求：
1. 忠实完整：不增删、不概括、不省略、不合并段落；保持原文句间逻辑与论证语气。
2. 行内数学表达式用 Typst 数学语法写在 $...$ 中：上标用 ^(…)，下标用 _(…)，例如 $Y^(a=1)$、$E[Y^a]$、$Pr[Y^(a=1) = 1]$、$A ⊥⊥ Y|L$；分数用 frac(a, b) 或 (a)/(b)；求和/积分可写 $∑_(y) f(y)$、$∫ y f(y) d y$；不要使用 LaTeX 的 ^{}、_{}、\\text、\\Pr。普通中文叙述中的变量名可写成 $A$、$Y$、$L$（保持数学斜体）；公式中的括号用普通圆括号或方括号。
3. 原文中的 <b>…</b> 表示加粗（多为术语或段首小标题），请保留 <b> 与 </b> 标签，只翻译其中文字。不要输出其他 HTML 标签。
4. 术语统一：causal effect 因果效应；causal inference 因果推断；counterfactual 反事实；potential outcome 潜在结果；treatment 处理；exposure 暴露；outcome 结局；intervention 干预；confounding 混杂；confounder 混杂因素；exchangeability 可交换性；conditional exchangeability 条件可交换性；consistency 一致性；positivity 正性；interference 干扰；average causal effect 平均因果效应；individual causal effect 个体因果效应；association 关联；causation 因果；randomized experiment 随机实验；randomization 随机化；observational study 观察性研究；identifiability 可识别性；effect modification 效应修饰；effect modifier 效应修饰因素；interaction 交互作用；sufficient cause 充分原因；sufficient-component cause 充分成分原因；causal diagram 因果图；directed acyclic graph 有向无环图（DAG）；backdoor path 后门路径；backdoor criterion 后门准则；collider 对撞点；descendant 后代；d-separation d 分离；selection bias 选择偏倚；measurement error 测量误差；measurement bias 测量偏倚；mismeasured 错分的/测量有误的；censoring 删失；risk 风险；risk ratio 风险比；risk difference 风险差；odds ratio 比值比；hazard 风险率；survival 生存；random variability 随机变异；sampling variability 抽样变异；standard error 标准误；confidence interval 置信区间；null hypothesis 原假设；IP weighting 逆概率加权；IP weight 逆概率权重；marginal structural model 边际结构模型；standardization 标准化；parametric g-formula 参数化 g 公式；g-formula g 公式；g-estimation g 估计；structural nested model 结构嵌套模型；propensity score 倾向评分；outcome regression 结局回归；instrumental variable 工具变量；monotonicity 单调性；homogeneity 同质性；exclusion restriction 排除限制；time-varying treatment 时变处理；time-varying confounder 时变混杂因素；treatment-confounder feedback 处理-混杂因素反馈；sequential exchangeability 序贯可交换性；sequentially randomized experiment 序贯随机实验；static strategy 静态策略；dynamic strategy 动态策略；sustained treatment strategy 持续处理策略；target trial 目标试验；target trial emulation 目标试验模拟；intention-to-treat 意向性治疗；per-protocol 符合方案；time zero 时间零点；immortal time bias 不死时间偏倚；mediation 中介；mediator 中介变量；direct effect 直接效应；indirect effect 间接效应；controlled direct effect 控制直接效应；natural direct effect 自然直接效应；separable effect 可分效应；transportability 可移植性；super-population 超总体；doubly robust 双重稳健；machine learning 机器学习；cross-fitting 交叉拟合；variable selection 变量选择；overfitting 过拟合；bias-variance trade-off 偏差-方差权衡；smoothing 平滑；estimand 估计目标；estimator 估计量；estimate 估计值；point estimate 点估计；precision 精确度；accuracy 准确度。
5. 人名、地名、希腊神话人物名（Zeus、Hera、Rhea、Kronos、Demeter、Hades、Hestia、Poseidon、Artemis、Apollo、Leto、Ares、Athena、Hephaestus、Aphrodite、Polyphemus、Persephone、Hermes、Hebe、Dionysus 等）以及文献作者姓氏保留英文原文。
6. 中文表达自然、专业，避免翻译腔；使用中文全角标点；不要输出英文原文，不要在译文中加入说明或注释。"""

TOKEN_RE = re.compile(r'<seg\s+id="([^"]+)"\s*>\s*(.*?)\s*</seg>', re.S)
CJK_RE = re.compile(r'[\u4e00-\u9fff]')
ENG_WORD_RE = re.compile(r'\b(the|and|of|to|in|is|are|with|for|that|this|from|we|which|be|as|by|on|an|or)\b', re.I)

def make_batches(items, max_chars=2600, max_n=8):
    batches, cur, size = [], [], 0
    for uid, src in items:
        extra = len(src) + 50
        if cur and (size + extra > max_chars or len(cur) >= max_n or any(k in src for k in ('<seg', '</seg>'))):
            batches.append(cur); cur, size = [], 0
        cur.append((uid, src)); size += extra
    if cur:
        batches.append(cur)
    return batches

def parse_segs(text, expected_ids):
    text = text.strip()
    if text.startswith('```'):
        text = re.sub(r'^```[a-zA-Z]*\s*', '', text)
        text = re.sub(r'\s*```$', '', text)
    out = {}
    for m in re.finditer(r'<seg\s+id="([^"]+)"\s*>\s*(.*?)\s*</seg>', text, re.S):
        out[m.group(1)] = m.group(2).strip()
    if not out and len(expected_ids) == 1 and re.search(r'[\u4e00-\u9fff]', text):
        out[expected_ids[0]] = text.strip()
    return out

def check_zh(src, zh, kind='para'):
    if not zh or not zh.strip():
        return 'empty'
    plain = re.sub(r'\$[^$]*\$', '', src)
    plain = re.sub(r'</?b>', '', plain)
    if kind in ('para', 'note', 'bullet', 'box_para', 'heading'):
        if len(re.findall(r'[A-Za-z]{2,}', plain)) >= 4 and not CJK_RE.search(zh):
            return 'no CJK'
    if ENG_WORD_RE.findall(zh):
        hits = ENG_WORD_RE.findall(zh)
        if len(hits) >= 3 and len(hits) > len(zh) / 120:
            return 'too much English: ' + ','.join(hits[:5])
    # unbalanced $ count
    if zh.count('$') % 2 != 0:
        return 'odd number of $'
    return None

def call_api(model, batch, temperature=0.2, max_tokens=5000):
    user = '\n'.join(f'<seg id="{uid}">{src}</seg>' for uid, src in batch)
    payload = {
        'model': model,
        'messages': [
            {'role': 'system', 'content': SYSTEM},
            {'role': 'user', 'content': user},
        ],
        'max_tokens': max_tokens,
        'temperature': temperature,
        'reasoning_effort': 'low',
    }
    r = requests.post(API_BASE, headers={
        'Authorization': f'Bearer {API_KEY}',
        'Content-Type': 'application/json',
    }, json=payload, timeout=180)
    r.raise_for_status()
    d = r.json()
    msg = d['choices'][0]['message']
    return msg.get('content') or '', d.get('usage', {})

def collect_units(chapters):
    units = []   # (uid, text, kind)
    loc = {}     # uid -> (cid, block_index, sub_index)
    def walk(cid, blocks, prefix=''):
        for bi, b in enumerate(blocks):
            t = b['type']
            if t in ('para', 'bullet', 'note', 'heading'):
                if t == 'heading':
                    uid = f'{cid}:{bi}:h'
                    kind = 'heading'
                elif t == 'note':
                    uid = f'{cid}:{bi}:n'
                    kind = 'note'
                else:
                    uid = f'{cid}:{bi}:{t}'
                    kind = t
                units.append((uid, b['text'], kind))
                loc[uid] = (cid, bi, None)
            elif t == 'box':
                for si, sb in enumerate(b['blocks']):
                    if sb['type'] in ('para', 'bullet'):
                        uid = f'{cid}:{bi}:{si}'
                        kind = 'box_para' if sb['type'] == 'para' else 'box_bullet'
                        units.append((uid, sb['text'], kind))
                        loc[uid] = (cid, bi, si)
    for c in chapters:
        walk(c['id'], c['blocks'])
    return units, loc

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--workers', type=int, default=10)
    ap.add_argument('--models', default='')
    ap.add_argument('--limit', type=int, default=0)
    ap.add_argument('--chapters', default='all')
    ap.add_argument('--retry-failed', action='store_true')
    args = ap.parse_args()
    models = args.models.split(',') if args.models else MODELS

    chapters = json.loads((EXT / 'chapters.json').read_text(encoding='utf-8'))
    if args.chapters != 'all':
        allow = set(args.chapters.split(','))
        chapters = [c for c in chapters if c['id'] in allow]
    units, loc = collect_units(chapters)
    cache_path = TR / 'zh.json'
    cache = json.loads(cache_path.read_text(encoding='utf-8')) if cache_path.exists() else {}
    todo = [(uid, src) for uid, src, kind in units if uid not in cache or args.retry_failed]
    kind_of = {uid: kind for uid, src, kind in units}
    src_of = {uid: src for uid, src, kind in units}
    print('units', len(units), 'cached', len(cache), 'todo', len(todo))
    if args.limit:
        todo = todo[:args.limit]
    batches = make_batches(todo, max_chars=2600, max_n=8)
    print('batches', len(batches))

    lock = threading.Lock()
    fail_ids = []

    def work(bi_batch):
        bi, batch = bi_batch
        tried = set()
        for attempt in range(5):
            model = models[(bi + attempt) % len(models)]
            if model in tried and attempt < 3:
                model = models[(attempt) % len(models)]
            tried.add(model)
            try:
                content, usage = call_api(model, batch)
                got = parse_segs(content, [u for u, _ in batch])
                bad = []
                for uid, src in batch:
                    zh = got.get(uid)
                    err = check_zh(src, zh or '', kind_of[uid]) if zh else 'missing'
                    if err:
                        bad.append((uid, err))
                if not bad:
                    with lock:
                        for uid, src in batch:
                            cache[uid] = got[uid]
                        (TR / 'zh.json').write_text(json.dumps(cache, ensure_ascii=False), encoding='utf-8')
                    return (bi, len(batch), 'ok', usage.get('completion_tokens'))
                # partial success: accept good ones
                with lock:
                    n_ok = 0
                    for uid, src in batch:
                        zh = got.get(uid)
                        if zh and not check_zh(src, zh, kind_of[uid]):
                            cache[uid] = zh; n_ok += 1
                    (TR / 'zh.json').write_text(json.dumps(cache, ensure_ascii=False), encoding='utf-8')
                # retry only bad ones singly/in smaller batch
                batch = [(uid, src) for uid, src in batch if uid not in cache]
                if not batch:
                    return (bi, len(got), 'partial-ok', usage.get('completion_tokens'))
            except Exception as e:
                time.sleep(1.5 + attempt)
        for uid, src in batch:
            fail_ids.append((uid, src, kind_of[uid]))
        return (bi, 0, 'FAIL', '')
    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(work, (i, b)) for i, b in enumerate(batches)]
        done = 0
        for f in as_completed(futs):
            res = f.result()
            done += 1
            if res[2] == 'FAIL' or done % 15 == 0:
                print(f'[{done}/{len(batches)}] batch {res[0]} {res[2]} n={res[1]} tok={res[3]}', flush=True)
    if fail_ids:
        (TR / 'failed.json').write_text(json.dumps(fail_ids, ensure_ascii=False, indent=1), encoding='utf-8')
        print('failed', len(fail_ids))
    print('total cached', len(cache))

if __name__ == '__main__':
    main()
