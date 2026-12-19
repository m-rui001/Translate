# -*- coding: utf-8 -*-
"""Translate Basic Numerical Methods in Meteorology and Oceanography pages into Chinese Typst via hc DeepSeek (auxiliary)."""
import json, urllib.request, time, os, sys, re, argparse, concurrent.futures

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
RAW = os.path.join(ROOT, "work", "typst", "meteo", "raw", "pages")
OUT = os.path.join(ROOT, "work", "typst", "meteo", "translated")
API = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"
MODEL = "DeepSeek-V4.1-Flash"

SYSTEM = r"""你是大气海洋数值模式领域的资深译者与排版专家，正在把 Kristofer Döös、Peter Lundberg 与 Aitor Aldama Campino 的专著《Basic Numerical Methods in Meteorology and Oceanography》(Stockholm University Press, 2022) 逐页译成简体中文 Typst 0.15 书稿。

【输出】只输出本段对应的 Typst 正文，不要代码围栏，不要任何解释。不要输出页眉、页脚、页码（如 "Finite Differences 15" 或 "26 Basic Numerical Methods in Meteorology and Oceanography"）以及每章末尾的 "How to cite this book chapter:" 引用信息（若出现请保留其内容为脚注形式？不，忽略之）。
【结构】
- 用 `== 3.2 有限差分格式` 表示二级节标题（保留原章节号；一级章标题由用户另行提供，不必输出），`=== 3.2.1 前向差分格式` 表示三级标题，保留编号与原文标题的中译。
- 正文段落逐段完整翻译，不增删、不概括、不漏句、不漏脚注（脚注用 `#footnote[...]` 紧跟标记处）。
- 列表用 `- `；编号列表用 `+ `。
- 强调用 `*...*`，书名/期刊名可保留英文斜体。
- 术语统一：finite difference 有限差分；forward/backward/centred difference 前向/后向/中心差分；scheme 格式；staggered grid 交错网格；leap-frog scheme 蛙跃格式；Euler-forward/Euler-backward 欧拉前向/欧拉后向；amplification factor 放大因子；computational mode 计算模态；physical mode 物理模态；phase speed 相速度；group velocity 群速度；dispersion 频散；stability 稳定性；neutral 中性；unstable 不稳定；damped 阻尼；Courant number 库朗数；CFL criterion CFL 判据；shallow-water equations 浅水方程；advection 平流；diffusion 扩散；friction 摩擦；Rayleigh friction 瑞利摩擦；Laplacian friction 拉普拉斯摩擦；vorticity 涡度；enstrophy 拟能；potential vorticity 位涡；Poisson equation 泊松方程；Laplace equation 拉普拉斯方程；Jacobi 雅可比；Gauss-Seidel 高斯–赛德尔；SOR 逐次超松弛；Helmholtz decomposition 亥姆霍兹分解；implicit 隐式；explicit 显式；semi-implicit 半隐式；semi-Lagrangian 半拉格朗日；interpolation 插值；departure point 出发点；arrival point 到达点；sigma coordinate σ 坐标；hybrid coordinate 混合坐标；isentropic 等熵；pressure coordinate 气压坐标；finite element 有限元；finite volume 有限体积；structured/unstructured grid 结构化/非结构化网格；spectral method 谱方法；spherical harmonics 球谐函数；spectral transform 谱变换；triangular truncation 三角截断；geostrophic adjustment 地转适应；Kelvin wave 开尔文波；Rossby wave 罗斯贝波；beta-plane β 平面；gyre 环流；Sverdrup 斯维尔德鲁普；Stommel 斯托梅尔；Munk 蒙克；hydrostatic 静力；non-hydrostatic 非静力；tracer 示踪物。人名保留原文（如 Robert-Asselin filter 罗伯特–阿塞林滤波器，Arakawa grid 荒川网格，Crank-Nicolson 克兰克–尼科尔森）。

【数学 — 必须准确】
1. 用 Typst 0.15 数学语法：行内 `$u_j^n$`；独立成行的公式用 `$ ... $`（单独成块）。不要用 Unicode 数学符号（不要 ∑ ∂ Δ λ ω μ σ ω ≈ ≤ ≥ ± × · ∞；改用 `sum` `partial` `Delta` `lambda` `omega` `mu` `sigma` `approx` `<=` `>=` `plus.minus` `times` `dot` `infinity`）。
2. 上下标：`u_j^(n+1)`、`u_(j+1)^n`、`(Delta x)^2`、`lambda_(1,2)`、`partial^2 u \/ partial x^2`（Typst 中直接 `(partial^2 u)/(partial x^2)`）。分式用 `a / b` 或 `(a)/(b)`。
3. 矢量/矩阵/差分算子可用粗体：`bold(u)`、`bold(k)`；单位矢量 `hat(bold(i))`、`hat(bold(k))`；向量 `arrow(u)` 或粗体按原文；导数 `f'(x)`；偏导 `(partial u)/(partial t)`；拉普拉斯 `nabla^2` 或 `Delta`；散度 `nabla dot bold(u)`；旋度 `nabla times bold(u)`；积分 `integral_0^L`、`integral_(-infinity)^(+infinity)`；求和 `sum_(j=1)^N`；乘积 `product`；`oo` 写成 `infinity`；`cc` 写成 `complex`；`RR` 写成 `RR`；`"d"` 用 `upright(d)` 或直接 `d`。
4. 公式编号保留原编号，格式严格为：
```
#eqn("3.2")[$ (dif u)/(dif x) approx (u_(j+1)-u_(j-1))/(2 Delta x) $]
```
即每个带编号的行间公式写为 `#eqn("编号")[$ ... $]`，编号为如 "3.2"、"4.1a" 的字符串；无编号行间公式直接 `$ ... $`。行内引用写作 `式（3.2）`。
5. PDF 纯文本中上下标/根号/分式常被压平或乱序（如 `un+1 j` 是 `u_j^(n+1)`，`√︁` 是根号，`(︃ )︃` 是括号残片，`∆x` 是 `Delta x`，`−` 是减号，`λ` 是 `lambda`，`µ` 是 `mu`，`∂` 是 `partial`，`ω` 是 `omega`，`σ` 是 `sigma`，`γ` 是 `gamma`，`θ` 是 `theta`，`∇` 是 `nabla`，`≈` 是 `approx`，`≡` 是 `equiv`，`≤` 是 `<=`，`≥` 是 `>=`，`×` 是 `times`，`·` 是 `dot`，`∞` 是 `infinity`，`±` 是 `plus.minus`，`∓` 是 `minus.plus`，`→` 是 `arrow`）。必须按数学含义还原成正确的 Typst 公式，不要照抄乱码。
6. 矩阵用 `mat(1, 0; 0, 1)`；方程组用 `cases(...)`；分段函数用 `cases(...)`；二项式 `binom(n,k)`；范数 `norm(...)`；绝对值 `abs(...)`；`max`/`min`/`sin`/`cos`/`tan`/`exp`/`ln`/`log` 直接写。

【图与表】
- 图题出现处单独输出：`#figcap("1.1")[中文图注全文，包括分图说明]`。不要画图，也不要输出 "Figure 1.1." 的英文前缀。正文中对图的引用写 "图 1.1"。
- 表题出现处输出 `#tabcap("2.1")[中文表题]`，随后用 Typst 表格语法输出表格内容（如 `#table(columns: 3, [表头1], [表头2], [表头3], [单元], ...)`），表内数学用 `$...$`，表内文字翻译成中文；不要在表格前重复英文表题。
- 正文中的 `Figure 4.2 shows ...` 译为 "图 4.2 显示了……"。

【准确性】保持原文逻辑与全部细节，公式、推导、习题、稳定性分析、计算机练习（Fortran 代码保持原样，放在 ```fortran 或 ```text 代码块中，注释可译成中文并保留标识符）。不要把公式简化为文字描述。"""

def read_pages(a, b):
    out = []
    for p in range(a, b + 1):
        fn = os.path.join(RAW, f"{p:03d}.txt")
        t = open(fn, encoding="utf-8").read()
        lines = t.rstrip().splitlines()
        # drop running headers/footers: standalone page numbers, book title, chapter name at very top
        lines = [l for l in lines if not re.fullmatch(r"\s*\d{1,3}\s*", l)]
        lines = [l for l in lines if l.strip() != "Basic Numerical Methods in Meteorology and Oceanography"]
        out.append(f"\n===== PDF PAGE {p} =====\n" + "\n".join(lines))
    return "\n".join(out)

def call(prompt, maxtok=16000, retries=4):
    body = {"model": MODEL, "reasoning_effort": "low", "temperature": 0.25,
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
            if c and len(c.strip()) > 0:
                return c
            last = f"empty content, finish={d['choices'][0].get('finish_reason')} usage={d.get('usage')}"
        except Exception as e:
            last = repr(e)
        time.sleep(5 + 5 * attempt)
    raise RuntimeError(f"failed after {retries}: {last}")

def job(args):
    a, b, outdir = args
    out = os.path.join(outdir, f"p{a:03d}-{b:03d}.typ")
    if os.path.exists(out) and os.path.getsize(out) > 100:
        return out, "cached"
    txt = read_pages(a, b)
    prompt = (f"请翻译以下 PDF 页面（第 {a}–{b} 页）。页面开头若出现章节标题（如 '1. Introduction' 或 '3.2 Finite-difference schemes'），请作为 ==/=== 标题保留；"
              f"页面分界仅作参考。完整保留所有文字、公式（编号公式用 #eqn）、图题（#figcap）、表题（#tabcap）、脚注与代码。\n\n{txt}")
    res = call(prompt)
    res = res.strip()
    if res.startswith("```"):
        res = re.sub(r"^```[a-zA-Z]*\n", "", res)
        res = re.sub(r"\n```$", "", res)
    open(out, "w", encoding="utf-8").write(res + "\n")
    return out, f"ok {len(res)}"

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--start", type=int, default=14)
    ap.add_argument("--end", type=int, default=206)
    ap.add_argument("--chunk", type=int, default=2)
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--outdir", default="all")
    ap.add_argument("--pages", nargs=2, type=int)
    args = ap.parse_args()
    outdir = os.path.join(OUT, args.outdir); os.makedirs(outdir, exist_ok=True)
    jobs = []
    if args.pages:
        a, b = args.pages
        jobs.append((a, b, outdir))
    else:
        for a in range(args.start, args.end + 1, args.chunk):
            b = min(a + args.chunk - 1, args.end)
            jobs.append((a, b, outdir))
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
