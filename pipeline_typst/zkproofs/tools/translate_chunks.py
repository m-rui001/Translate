"""Translate chapter page chunks of ProofsArgsAndZK into Chinese Typst via hc glm-5.3-flash."""
import json, urllib.request, time, os, sys, re, argparse, concurrent.futures

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "zkproofs", "raw")
OUT = os.path.join(ROOT, "work", "typst", "zkproofs", "translated")
BASE = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"

SYSTEM = """你是资深密码学与理论计算机科学译者，正在把 Justin Thaler 的专著《Proofs, Arguments, and Zero-Knowledge》(2023 draft) 逐页译成中文 Typst 0.15 书稿。

【输出格式】只输出本段对应的 Typst 正文，不要代码围栏，不要任何解释，不要页眉页脚，不要单独输出页码。使用 == 表示节标题（如 == 2.1 指纹识别），=== 表示小节标题，保留原编号。

【翻译要求】
1. 用自然、准确、书面化的中文翻译全部正文；不增删内容、不概括、不漏段、不漏脚注。
2. 数学全部使用 Typst 0.15 数学语法：行内 $...$，行间 $ ... $ 单独成块。禁止 Unicode 近似符号（不要写 ≤ ≥ ≠ ∈ ∑ ∏ · −，分别写 <= >= != in sum product dot -；写 `cal(F)`、`bb(F)`、`frak`、`thin`、`dots`、`times`、`eq.def` 等）。
3. 分式直接写成 `a / b` 或 `(a)/(b)`（必要时加括号，不要用 `\/`）；求和 `sum_(i=1)^n`；乘积 `product`；上标下标加花括号以免吞字符；概率 `Pr[...]`；公式编号如需保留用 `$ ... $` 后可加 `#h(1fr) (2.1)`，不强制。
3b. PDF 纯文本中上下标常被压平，必须按数学含义还原：例如 `Fnp` 是 $bb(F)_p^n$，`log2(p)` 是 $log_2(p)$，`n2` 是 $n^2$，`32+4` 若上下文为模运算例子则很可能是 $3^2+4$，`ai+1` 是 $a_(i+1)$，`∑ni=1` 是 $sum_(i=1)^n$。不要照抄压平的写法。中文正文中的 `for all` 等词也要译出。
4. 定理类环境格式严格照原文编号：
   - `*定理 2.2（名称）.*` 或 `*引理 2.3.*`、`*事实 2.1.*`、`*定义 3.1.*`、`*命题 3.4.*`、`*推论 3.5.*`、`*断言 4.1.*`、`*注 4.2.*`。
   - 证明用 `*证明.*` 开头、`#h(1em)□` 结尾。
   - 不要重复英文编号，不要自己编造编号。
5. 脚注用 `#footnote[...]`，放在脚注标记出现处之后。
6. 节标题若在页面文字中缺失（页面开头是上一节的延续），不要凭空补标题；标题照原文出现时写出。
7. 伪代码/协议/算法块用 ```text 围栏，内容保持英文原文与缩进，不翻译代码标识符；协议步骤说明若原文是自然语言可翻译，但保留 Step/回合标识和数学符号。
8. 表格用 `#table(...)` 生成（列对齐、表头加粗中文），并在前后保留 `表 X.Y：...` 中文表题。若太复杂可先保留 `#table-placeholder[表 X.Y]` 并给出表题，后续人工修。
9. 图在正文出现处输出 `#figure-placeholder[图 X.Y]`，并在其下用 `#figcaption[图 X.Y：中文图注]` 给出完整翻译图注；不要画图。
10. 引用如 [GKR08]、[LFKN92] 原样保留；人名保留英文；缩写首次出现可写“中文（English, ABBR）”。
11. 一致术语：interactive proof 交互式证明；argument 论证；prover 证明者；verifier 验证者；witness 见证；zero-knowledge 零知识；succinct 简洁；non-interactive 非交互式；soundness 可靠性；completeness 完备性；knowledge soundness 知识可靠性；public-coin 公共硬币；commitment 承诺；sum-check protocol 求和检验协议；multilinear extension 多线性扩展；low-degree extension 低次扩展；Schwartz-Zippel lemma Schwartz–Zippel 引理；Lagrange interpolation 拉格朗日插值；Fiat-Shamir transformation Fiat–Shamir 变换；random oracle model 随机预言机模型；circuit satisfiability 电路可满足性；arithmetic circuit 算术电路；Boolean circuit 布尔电路；R1CS 保留 R1CS；PCP 保留 PCP（首次注“概率可检验证明”）；IOP 保留 IOP（首次注“交互式预言机证明”）；MIP 保留 MIP（首次注“多证明者交互式证明”）；SNARK 保留 SNARK；zk-SNARK 保留 zk-SNARK；pairing 配对；discrete logarithm 离散对数；trusted setup 可信设置；transparent 透明；Merkle tree 默克尔树；hash 哈希；oracle 预言机；extractor 提取器；negligible 可忽略；field 域；univariate 单变量；multivariate 多变量；polynomial 多项式；degree 次数；round 轮；transcript 转录；challenge 挑战；batch evaluation 批量求值；sparse polynomial 稀疏多项式。
12. 直接输出 Typst，不要用 Markdown 标题(#)。列表用 Typst `- `。强调用 `*...*`。
"""

def read_pages(a, b):
    out = []
    for p in range(a, b + 1):
        fn = os.path.join(RAW, "pages", f"{p:03d}.txt")
        t = open(fn, encoding="utf-8").read()
        # Remove trailing standalone page number
        lines = t.rstrip().splitlines()
        while lines and re.fullmatch(r"\s*\d{1,3}\s*", lines[-1]):
            lines.pop()
        out.append(f"\n===== PDF PAGE {p} =====\n" + "\n".join(lines))
    return "\n".join(out)

def call(model, prompt, maxtok=24000, retries=3):
    body = {"model": model, "reasoning_effort": "low", "temperature": 0.25,
            "messages": [{"role": "system", "content": SYSTEM},
                         {"role": "user", "content": prompt}], "max_tokens": maxtok}
    last = None
    for attempt in range(retries):
        try:
            req = urllib.request.Request(BASE, data=json.dumps(body).encode(), headers={
                "Content-Type": "application/json", "Authorization": "Bearer " + KEY})
            with urllib.request.urlopen(req, timeout=900) as r:
                d = json.load(r)
            msg = d["choices"][0]["message"]
            c = msg.get("content")
            if c and len(c.strip()) > 0:
                return c
            last = f"empty content, usage={d.get('usage')}"
        except Exception as e:
            last = repr(e)
        time.sleep(3 + 3 * attempt)
    raise RuntimeError(f"failed after {retries}: {last}")

def job(args):
    ch, idx, a, b, model, outdir = args
    out = os.path.join(outdir, f"ch{ch:02d}_p{a:03d}-{b:03d}.typ")
    if os.path.exists(out) and os.path.getsize(out) > 200:
        return out, "cached"
    txt = read_pages(a, b)
    prompt = f"请翻译以下 PDF 页面（第 {a}–{b} 页）。注意页面分界仅作参考，完整保留所有文字、数学公式、定理、脚注与图表占位。\n\n{txt}"
    res = call(model, prompt)
    res = res.strip()
    # strip accidental code fence
    if res.startswith("```"):
        res = re.sub(r"^```[a-zA-Z]*\n", "", res)
        res = re.sub(r"\n```$", "", res)
    open(out, "w", encoding="utf-8").write(res + "\n")
    return out, f"ok {len(res)}"

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--chapters", nargs="+", type=int, default=list(range(1, 20)))
    ap.add_argument("--model", default="glm-5.3-flash")
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--pages", nargs=2, type=int)
    ap.add_argument("--chunk", type=int, default=2)
    ap.add_argument("--force", action="store_true")
    args = ap.parse_args()

    ranges = {1:(7,13),2:(14,23),3:(24,33),4:(34,74),5:(75,85),6:(86,107),7:(108,118),8:(119,134),
              9:(135,146),10:(147,170),11:(171,179),12:(180,197),13:(198,208),14:(209,230),
              15:(231,255),16:(256,261),17:(262,280),18:(281,296),19:(297,308)}
    jobs = []
    if args.pages:
        ch = 0
        for c,(s,e) in ranges.items():
            if s <= args.pages[0] <= e: ch = c
        a,b = args.pages
        outdir = os.path.join(OUT, "adhoc"); os.makedirs(outdir, exist_ok=True)
        jobs.append((ch,0,a,b,args.model,outdir))
    else:
        for ch in args.chapters:
            s,e = ranges[ch]
            outdir = os.path.join(OUT, f"ch{ch:02d}"); os.makedirs(outdir, exist_ok=True)
            if args.force:
                for f in os.listdir(outdir):
                    if f.endswith('.typ'): os.remove(os.path.join(outdir,f))
            for i, a in enumerate(range(s, e+1, args.chunk)):
                b = min(a + args.chunk - 1, e)
                jobs.append((ch, i, a, b, args.model, outdir))
    print(f"{len(jobs)} jobs, model={args.model}, workers={args.workers}", flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(job, j) for j in jobs]
        for f in concurrent.futures.as_completed(futs):
            try:
                print(f.result(), flush=True)
            except Exception as e:
                print("ERR", e, flush=True)

if __name__ == "__main__":
    main()
