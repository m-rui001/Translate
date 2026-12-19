# -*- coding: utf-8 -*-
"""Translate Introduction to Dark Matter pages into Chinese Typst via hc DeepSeek."""
import json, urllib.request, urllib.error, time, os, sys, re, argparse, concurrent.futures

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
RAW = os.path.join(ROOT, "work", "typst", "darkmatter", "raw")
OUT = os.path.join(ROOT, "work", "typst", "darkmatter", "translated")
API = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"
MODEL = "DeepSeek-V4.1-Flash"

SYSTEM = r"""你是粒子天体物理与宇宙学领域的资深译者与排版专家，正在把 Laura Baudis 的专著《Introduction to Dark Matter: Evidence, Candidates, and Experimental Searches》(Lecture Notes in Physics 1052, Springer 2026, CC BY 4.0) 逐页译成简体中文 Typst 0.15 书稿。

【输出】只输出给定 PDF 页面对应的 Typst 正文，不要代码围栏，不要任何解释或前言后记。不要输出页眉、页脚、页码（如 "18 2 The Big Bang Paradigm" 或 "2.3 The Composition of the Universe 21"）。

【结构与标题】
- 章首标题（出现 "1 Introduction" / "2 The Big Bang Paradigm" 等章标题时）输出为 `= 第1章 引言`、`= 第2章 大爆炸范式`、`= 第3章 暗物质的观测证据`、`= 第4章 暗物质候选者`、`= 第5章 暗物质的直接探测`、`= 第6章 轴子、类轴子粒子与暗光子的搜寻`、`= 第7章 暗物质的天体物理探测`、`= 第8章 结语`；前言用 `= 前言`，解答用 `= 习题解答`，缩略语表用 `= 缩略语表`。章首的 Abstract 译为 `#abstract[中文摘要]`。
- 节标题（如 "2.1 The Hubble Expansion"）用 `== 2.1 哈勃膨胀`；小节标题（如 "2.3.1 Matter"）用 `=== 2.3.1 物质`；保留原编号，标题译为中文。
- "Further Reading" 用 `== 延伸阅读`；"Problems" 用 `== 习题`；"References" 用 `== 参考文献`。
- 正文段落逐段完整翻译，不增删、不概括、不漏句、不漏脚注（脚注用 `#footnote[...]` 紧跟标记处）。保留数学公式、符号、数值、单位与引用编号。

【数学 — 必须准确且为合法 Typst 0.15】
1. 行内公式用 `$...$`，行间公式用单独一段 `$ ... $`。带编号的公式必须写成：
```
#eqn("2.14")[$ ... $]
```
编号为原书编号（如 "2.14"、"B.3"）；无编号行间公式直接 `$ ... $`。行内引用写“式（2.14）”。
2. 用 Typst 数学符号名，不要直接堆 Unicode 希腊字母或关系符：`Omega` `Lambda` `Delta` `Gamma` `Phi` `Sigma` `Theta` `Pi` `alpha` `beta` `gamma` `delta` `epsilon` `zeta` `eta` `theta` `kappa` `lambda` `mu` `nu` `xi` `pi` `rho` `sigma` `tau` `phi` `chi` `psi` `omega` `hbar` `ell` `partial` `nabla` `times` `cdot` `otimes` `approx` `tilde.eq`(≃) `gt.tilde`(≳) `lt.tilde`(≲) `gt`(>) `lt`(<) `prop`(∝) `infinity` `sum` `integral` `product` `sqrt(...)` `dot.o`(⊙) `chevron.l` `chevron.r`(⟨ ⟩) `arrow.r` `arrow.r.double`(⇒) `arrow.l.r`(↔) `planck.reduce`(ℏ) `dif` 或 `d` `upright(d)`。不要用 `=>`、`->` 之类 ASCII 箭头；`>` `<` 在 Typst 数学中可写 `gt` `lt` 或直接 `>` `<`。
3. 上下标：`x^2`、`x_i`、`x_i^2`、`10^(-5)`、`m_chi`、`T_(i)`；多字符上下标加括号：`g_(i)`、`m_(chi)`、`R_(sun)` 用 `R_odot`（太阳符号用 `dot.o`：`M_dot.o`、`L_dot.o`、`R_dot.o`）。分式用 `(a)/(b)` 或 `a/b`；根号 `sqrt(x)`；矢量/矩阵粗体 `bold(v)`、`bold(q)`、`bold(S)`；单位矢量 `hat(bold(n))`。
4. 矩阵用 `mat(...)`，方程组用 `cases(...)`，分段用 `cases(...)`，二项式 `binom(n,k)`，绝对值 `abs(...)`，范数 `norm(...)`。
5. 原 PDF 的公式在排版中可能上下错位；必须依据物理含义还原为正确公式（例如 Friedmann 方程、态方程、截面、积分限、求和指标），不得遗漏任何符号或因子。若文本层中某符号与上下文物理明显不符，按标准物理符号修正。

【图】
- 每遇到原书图题（Fig. X.Y ...），输出：
```
#figimg("X.Y")[中文图注全文（含分图说明）]
```
不要输出 "Fig. X.Y" 英文前缀。正文中的 "Fig. 3.2" 译为 "图 3.2"。图题必须完整翻译，保留全部说明。
- 不要自己插图路径，模板会自动按 `figures/fig_X_Y.png` 插入图片。
- 若原图为示意图/卡通且排版需要，也只用 `#figimg`。

【表】
- 每遇到原书表题（Table X.Y ...），输出：
```
#tabcap("X.Y")[中文表题]
#table(columns: N, table.header([...], ...), [...], ...)
```
表内文字、表头译成中文，公式用 `$...$`，数字、单位、符号保持原样；跨行/跨列表格尽量用 `table.cell(colspan: n)` 还原，不要遗漏行与列。表格后正文继续。
- "Table 3.1" 正文引用译为 "表 3.1"。

【参考文献与习题】
- “参考文献”中的文献条目保留英文原文（作者、标题、期刊、年份、DOI 等），不要翻译成中文，用 Typst 编号列表（`+ 条目`）或用 `#enum` 均可，保持完整。
- 习题与解答完整翻译，题号（如 2.1、2.2）保留为粗体或 `*2.1*`；解答中的数学推导完整保留公式。
- 列表用 `- `；编号列表用 `+ `。强调用 `*...*`。
- 正文里的 Typst 特殊字符（`#`、`$`、`@`、`<`、`>`）若出现在普通文本中需要转义或用数学模式。

【术语统一】
dark matter 暗物质；baryonic matter 重子物质；dark energy 暗能量；cosmological constant 宇宙学常数；Hubble expansion 哈勃膨胀；scale factor 标度因子；comoving 共动；recombination 复合；decoupling 退耦；freeze-out 冻结；Big Bang nucleosynthesis 大爆炸核合成；cosmic microwave background 宇宙微波背景；primordial perturbation 原初扰动；power spectrum 功率谱；transfer function 转移函数；galaxy cluster 星系团；virial theorem 维里定理；intracluster medium 团内介质；gravitational lensing 引力透镜；rotation curve 旋转曲线；dark matter halo 暗物质晕；density profile 密度轮廓；Standard Halo Model 标准晕模型；WIMP 弱相互作用大质量粒子（WIMP）；FIMP 弱相互作用（feebly interacting）大质量粒子；axion 轴子；axion-like particle 类轴子粒子（ALP）；dark photon 暗光子；sterile neutrino 惰性中微子；primordial black hole 原初黑洞；direct detection 直接探测；nuclear recoil 核反冲；electron recoil 电子反冲；spin-independent 自旋无关；spin-dependent 自旋相关；form factor 形状因子；hertz 赫兹；effective field theory 有效场论；quenching factor 淬灭因子；bolometer 量热计；cryogenic 低温；noble liquid 惰性液体；two-phase time projection chamber 双相时间投影室；haloscope 晕镜；helioscope 日镜；light-shining-through-a-wall 穿墙光；axio-electric effect 轴电效应；annihilation 湮灭；velocity-averaged cross section 速度平均截面；J-factor J 因子；NFW profile NFW 轮廓；freeze-out 冻结；relic density 遗迹密度；thermal relic 热遗迹；misalignment mechanism 错位机制；strong CP problem 强 CP 问题；Peccei-Quinn Peccei-Quinn；kinetic mixing 动能混合；cosmic ray antimatter 宇宙线反物质；positron excess 正电子超出；Galactic Centre 银心；Lyman-alpha forest 莱曼 α 森林；intergalactic medium 星系际介质；underground laboratory 地下实验室；muon flux μ 子通量；annual modulation 年调制；directional detection 方向探测；quenching 淬灭；sensitivity 灵敏度；upper limit 上限；exclusion limit 排除限；signal 信号；background 本底。专有名词、实验名（XENONnT、LZ、ADMX、CAST、IceCube 等）保留英文。物理量符号与单位保持标准写法（GeV、keV、cm²、s⁻¹、yr 等）。

【准确性】保持原文逻辑、推导、数值、单位、习题与全部细节；不得简化公式为文字描述，不得遗漏任何段落、表格、图题、脚注或文献条目。"""

def read_pages(a, b):
    out = []
    for p in range(a, b + 1):
        fn = os.path.join(RAW, "grid2", f"{p:03d}.txt")
        t = open(fn, encoding="utf-8").read().rstrip()
        out.append(f"\n===== PDF PAGE {p} =====\n" + t)
    return "\n".join(out)

def call(prompt, maxtok=16000, retries=5, model=None):
    body = {"model": model or MODEL, "reasoning_effort": "low", "temperature": 0.22,
            "messages": [{"role": "system", "content": SYSTEM},
                         {"role": "user", "content": prompt}], "max_tokens": maxtok}
    last = None
    for attempt in range(retries):
        try:
            req = urllib.request.Request(API, data=json.dumps(body).encode(), headers={
                "Content-Type": "application/json", "Authorization": "Bearer " + KEY})
            with urllib.request.urlopen(req, timeout=900) as r:
                d = json.load(r)
            msg = d["choices"][0]["message"]
            c = msg.get("content")
            if c and len(c.strip()) > 20:
                return c
            last = f"empty content, finish={d['choices'][0].get('finish_reason')} usage={d.get('usage')}"
        except urllib.error.HTTPError as e:
            last = f"HTTP {e.code}: {e.read()[:200]!r}"
        except Exception as e:
            last = repr(e)
        time.sleep(4 + 6 * attempt)
    raise RuntimeError(f"failed after {retries}: {last}")

def job(args):
    a, b, outdir, model = args
    out = os.path.join(outdir, f"p{a:03d}-{b:03d}.typ")
    if os.path.exists(out) and os.path.getsize(out) > 200:
        return out, "cached"
    txt = read_pages(a, b)
    prompt = (f"请完整翻译以下 PDF 页面（第 {a}–{b} 页）为 Typst 0.15 中文正文。"
              f"页面分界仅作参考；开头/结尾若出现跨页截断的段落请保持连续。只输出 Typst 正文。\n\n{txt}")
    res = call(prompt, model=model)
    res = res.strip()
    if res.startswith("```"):
        res = re.sub(r"^```[a-zA-Z]*\n", "", res)
        res = re.sub(r"\n```$", "", res)
    open(out, "w", encoding="utf-8").write(res + "\n")
    return out, f"ok {len(res)}"

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--chunks", default="all")
    ap.add_argument("--pages", nargs=2, type=int)
    ap.add_argument("--chunk", type=int, default=2)
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--model", default=MODEL)
    ap.add_argument("--outdir", default="all")
    ap.add_argument("--ranges", default="20-31,32-76,77-107,108-134,135-184,185-210,211-246,247-248,249-301")
    args = ap.parse_args()
    outdir = os.path.join(OUT, args.outdir); os.makedirs(outdir, exist_ok=True)
    jobs = []
    if args.pages:
        a, b = args.pages
        jobs.append((a, b, outdir, args.model))
    else:
        for rng in args.ranges.split(","):
            a, b = map(int, rng.split("-"))
            for s in range(a, b + 1, args.chunk):
                e = min(s + args.chunk - 1, b)
                jobs.append((s, e, outdir, args.model))
    print(f"{len(jobs)} jobs, workers={args.workers}", flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(job, j) for j in jobs]
        for f in concurrent.futures.as_completed(futs):
            try:
                print(f.result(), flush=True)
            except Exception as e:
                print("ERR", e, flush=True)

if __name__ == "__main__":
    main()
