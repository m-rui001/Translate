# -*- coding: utf-8 -*-
"""Translate Quaternion Algebras PDF pages into Chinese Typst via beeaicloud."""
import json, urllib.request, urllib.error, time, os, sys, re, argparse, concurrent.futures, glob

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
RAW = os.path.join(ROOT, "work", "typst", "quaternions", "raw")
OUT = os.path.join(ROOT, "work", "typst", "quaternions", "translated")
API = "https://api.beeaicloud.com/v1/chat/completions"
KEY = "sk-zXNviXhKHHuaAuoMsA4xLx9EYVtNMHPBjdGtpjGMu2GwjTh0"
MODEL = "gpt-6-luna"

SYSTEM = r"""你是代数学、数论与 Typst 排版专家，正在把 John Voight《Quaternion Algebras》(GTM 288, Springer 2021, CC BY 4.0) 逐页译成简体中文 Typst 0.15 书稿。

【输出】只输出给定 PDF 页面对应的 Typst 正文；不要代码围栏，不要解释、前言或后记。删除页眉、页脚、页码、章节运行标题（如 "CHAPTER 2. BEGINNINGS"、"2.4. ▷ROTATIONS"）、版权/DOI 脚注（"© The Author(s) 2021"、"J. Voight, Quaternion Algebras..."、"https://doi.org/..."）。跨页截断的段落/公式/证明必须自然接续，不要重复残缺句；公式编号在同一式跨页时只保留一次。

【标题】
- 章首标题输出为 `= 第2章　开始`（章号保留，标题译成中文；不要保留 "Chapter 2" 英文）。如果本段开头出现整章标题，必须输出该一级标题。
- 部分扉页（如 "Part I Algebra"）输出 `= 第一部分　代数`，若同一页还有题词/引语则完整翻译保留。
- 节标题输出 `== 2.1　约定`；小节输出 `=== 2.3.1　...`；保留原编号，标题译为中文。"Exercises" 用 `== 习题`。章末无编号小标题也译为中文并用 `==`。
- 前置与后置部分：`= 前言`、`= 致谢`、`= 符号定义表`、`= 参考文献`、`= 索引`。
- 标题体单行纯文本，不要用多行 block。

【正文】逐句完整翻译，保留所有段落、脚注、证明、例、注、习题、交叉引用、公式与数值。脚注用 `#footnote[中文内容]` 紧跟标记处。原文 "Theorem 2.3.1" 译 "定理 2.3.1"，"Proposition" 命题，"Lemma" 引理，"Corollary" 推论，"Definition" 定义，"Remark" 注，"Example" 例，"Exercise" 习题，"Figure" 图，"Table" 表，"Chapter" 第…章，"Section" 第…节，"equation (2.3.1)" 式 (2.3.1)。保留引用键如 [Ham67] 不译。保留特殊习题标记（▷、◊、⋄ 等）。

【定理环境】原书带编号的定理类环境用以下宏（正文放在末尾方括号）：
`#thm("2.3.1")[内容]`（定理；有标题时 `#thm("2.3.1", title: [标题])[内容]`）
`#defn("2.4.4")[内容]`、`#lem("1.2.3")[内容]`、`#prop("2.3.1")[内容]`、`#cor("2.4.21")[内容]`、`#ex("1.2.3")[内容]`、`#rem("2.3.11")[内容]`、`#crit("2.3.1")[内容]`。
编号必须照原书，如 "2.3.1"；带标题的命题如 "Main Theorem 5.4.4" 用 `#thm("5.4.4", title: [主定理])[...]` 或在正文写 "*主定理 5.4.4*"。
原书大量使用“编号段落”（如 `2.3.12. 在有些情况下……`）而不是定理框：保留编号并写成 `*2.3.12.* 中文内容`，不要加环境框。
证明以 `*证明.* 内容 □` 形式排版（原书证毕符号 □ 保留）；也可用 `#proof[内容]`，但必须完整。
习题：每条用 `#exer("2.8")[完整题干]`，编号按原书章内序号（如第2章第8题用 "2.8"），子题 (a)(b)(c) 用 `(a)` 分条或行内保留。

【数学 — 必须为合法 Typst 0.15，且保持原书数学含义】
1. 行内公式 `$...$`；无编号行间公式写成单独一行的 `$ ... $`。原书带编号的公式必须写成：
```
#eqn("2.3.13")[$ ... $]
```
编号严格照原书（如 "2.3.13"）。不要漏编号，也不要新造编号；跨页同一条公式只写一次。
2. 使用 Typst 数学符号，不要直接写 Unicode 希腊字母/关系符：`alpha beta gamma delta epsilon varepsilon zeta eta theta vartheta iota kappa lambda mu nu xi pi rho sigma tau upsilon phi varphi chi psi omega Gamma Delta Theta Lambda Xi Pi Sigma Phi Psi Omega`；`times cdot div plus.minus minus.eq approx equiv tilde.eq tilde.approx prop infinity subset subset.eq supset supset.eq in in.not union sect emptyset notin le lt ge gt ne arrow.r arrow.l arrow.l.r arrow.r.double arrow.r.long maps.to |-> hookarrow.r tilde.o cong oplus otimes mapsto`. 箭头写 `arrow.r` 等，不要 `->`/`=>`；`≃` 用 `tilde.eq` 或 `simeq`?（Typst 用 `tilde.eq`）；`≅` 用 `tilde.eq`；`≈` 用 `approx`；`≤ ≥ ≠` 用 `le ge ne`；`⟨ ⟩` 用 `angle.l angle.r` 或 `chevron.l chevron.r`；`|` 用 `|`；范数 `norm(...)`；绝对值 `abs(...)`。
3. 上下标：`x^2`, `x_i`, `x_i^2`, `10^(-4)`, `alpha^2`, 多字符上下标加括号 `g_(i,j)`、`F^times`、`"trd"`。分式 `frac(a,b)` 或 `a/b`；根 `sqrt(a)`；`a bar` 用 `overline(a)`；共轭 `overline(alpha)` 或 `bar(alpha)`；`hat(alpha)`；`tilde(alpha)`；`cal(O)`, `cal(O)_P`, `frak(p)`, `frak(P)`；黑体 `bb(R)` `bb(C)` `bb(Q)` `bb(Z)` `bb(N)` `bb(F)` `bb(H)` `bb(P)`；粗斜体 `bold(a)`/`bold(alpha)`；矩阵 `mat(a, b; c, d)`；分段 `cases(...)`；二项式 `binom(n,k)`；算子 `op("trd")`, `op("nrd")`, `op("GL")`, `op("SL")`, `op("SO")`, `op("Spec")`, `op("Hom")`, `op("Mat")`, `op("char")`, `op("disc")`, `op("rad")` 等或直接 `"GL"_2`。集合花括号用 `{...}` 或 `\\{ ... \\}` 视 Typst 语义；不要留 LaTeX `\\frac`, `\\text`, `\\mathrm`, `\\begin` 等。
4. 原 PDF 文本层会打乱上标、分式、矩阵与根号的先后次序；必须依据上下文代数含义还原成正确的标准公式（例如 `i^2=j^2=k^2=ijk=-1`、矩阵 `mat(...)`、分式、上下标）。不得把公式简化成文字描述或漏项。长公式如超过行宽，可在 `=` 或 `+` 处用 `&` 对齐拆成 `mat` 或 `cases`/`linebreak`? Typst 多行公式用 `$ ... \ ... $`（反斜杠换行）或 `#eqn("x")[$ a &= b \ &= c $]`；尽量用 `$ ... \ ... $` 断行。

【图】
- 遇到原书图题（如 "Figure 2.1.1: 说明文字"）输出：
```
#fig("2.1.1")[完整中文图注，含分图说明与来源]
```
不要写 "Figure" 英文前缀。图题完整翻译；原图由模板自动插入，不要自己写路径。正文中 "Figure 2.1.1" 译 "图 2.1.1"。
- 如果原书图注跨行/跨页，合并到同一条 `#fig(...)`。

【表】
- 遇到表题（如 "Table 25.4.4: ..."）输出：
```
#tabcap("25.4.4")[中文表题]
#table(columns: N, table.header([...], ...), [...], ...)
```
完整还原表格行列、表头、数字与符号，文字译中文；也可用 `#table(...)` 的 `|` 分隔写法前确保合法。表后正文继续。正文中 "Table 25.4.4" 译 "表 25.4.4"。

【参考文献与索引】
- 参考文献条目保留原文（作者、题名、期刊、年份、页码、DOI/URL），只把标题与分组名译中文；每条完整保留，可用 `#bibentry[...]` 或 `- ` 列表（条目以 `[key]` 开头保留）。
- 索引（Index）条目：每条译成 `中文术语　英文原词　页码`，按原书字母顺序保留全部主条目与子条目；页码保留原书数字。用 `#idxentry[中文][英文][页码]` 或简单列表；不得漏项。

【术语统一】quaternion algebra 四元数代数；quaternion 四元数；Hamilton quaternions 哈密顿四元数；order 序（整环中的 order 译为“序”）；maximal order 极大序；Eichler order 艾希勒序；hereditary order 遗传序；extremal order 极值序；ideal 理想；right ideal 右理想；two-sided ideal 双边理想；Picard group 皮卡群；Brandt groupoid 勃兰特群胚；reduced norm 约化范数；reduced trace 约化迹；standard involution 标准对合；conjugation 共轭；discriminant 判别式；reduced discriminant 约化判别式；ramified 分歧的；split/splitting 分裂；local field 局部域；global field 整体域；place 位；valuation 赋值；adele 阿代尔；idele 伊代尔；idèle 伊代尔；class number 类数；mass formula 质量公式；zeta function ζ 函数；modular form 模形式；elliptic curve 椭圆曲线；abelian variety 阿贝尔簇；hyperbolic plane 双曲平面；hyperbolic space 双曲空间；fundamental domain 基本域；unit group 单位群；Hurwitz order 赫尔维茨序；Lipschitz order 利普希茨序；Clifford algebra 克利福德代数；Brauer group 布劳尔群；Skolem–Noether 斯科伦–诺特；Wedderburn–Artin 韦德伯恩–阿廷；Hasse–Minkowski 哈塞–闵可夫斯基；Hilbert symbol 希尔伯特符号；Legendre symbol 勒让德符号；quadratic form 二次型；ternary quadratic form 三元二次型；isotropic 迷向；anisotropic 非迷向；lattice 格；locally principal 局部主；invertible 可逆；projective module 投射模；Jacobson radical 雅各布森根；semisimple 半单；simple algebra 单代数；central simple algebra 中心单代数；splitting field 分裂域；separable 可分；biquaternion algebra 双四元数代数；conic 二次曲线；modular group 模群；Fuchsian group 富克斯群；Fricke 弗里克；quadratic reciprocity 二次互反律。其他术语按数学界通行译法，全文一致。

【准确性】完整翻译全部文字、推导、数值、单位、习题与细节；不得概括、漏段、漏题或简化公式。只输出 Typst 正文。"""

def read_pages(a, b):
    out = []
    for p in range(a, b + 1):
        fn = os.path.join(RAW, "pages", f"{p:03d}.txt")
        t = open(fn, encoding="utf-8").read().rstrip()
        out.append(f"\n===== PDF PAGE {p} =====\n" + t)
    return "\n".join(out)

def call(prompt, maxtok=16000, retries=5, model=None):
    body = {"model": model or MODEL, "temperature": 0.2,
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
            last = f"HTTP {e.code}: {e.read()[:300]!r}"
        except Exception as e:
            last = repr(e)
        time.sleep(4 + 6 * attempt)
    raise RuntimeError(f"failed after {retries}: {last}")

def job(args):
    a, b, outfile, model = args
    if os.path.exists(outfile) and os.path.getsize(outfile) > 150:
        return outfile, "cached"
    txt = read_pages(a, b)
    prompt = (f"请完整翻译以下 PDF 页面（第 {a}–{b} 页）为 Typst 0.15 中文正文。"
              f"页面分界仅作参考；开头/结尾若出现跨页截断的段落请保持连续。只输出 Typst 正文。\n\n{txt}")
    res = call(prompt, model=model)
    res = res.strip()
    if res.startswith("```"):
        res = re.sub(r"^```[a-zA-Z]*\n", "", res)
        res = re.sub(r"\n```$", "", res)
    tmp = outfile + ".tmp"
    open(tmp, "w", encoding="utf-8").write(res + "\n")
    os.replace(tmp, outfile)
    return outfile, f"ok {len(res)}"

def load_segments():
    toc = json.load(open(os.path.join(RAW, "toc.json"), encoding="utf-8"))
    lvl1 = [(title.strip(), pg) for lv, title, pg in toc if lv == 1]
    segs = []
    for i, (title, pg) in enumerate(lvl1):
        end = lvl1[i + 1][1] - 1 if i + 1 < len(lvl1) else 877
        if title == "Contents":
            continue
        slug = re.sub(r"[^a-zA-Z0-9]+", "", title)[:20] or "front"
        if title.lower() == "preface":
            slug = "preface"
        elif title.lower() == "acknowledgements":
            slug = "ack"
        elif title.startswith("Symbol"):
            slug = "symbols"
        elif title.lower() == "bibliography":
            slug = "bib"
        elif title.lower() == "index":
            slug = "index"
        elif title.startswith("Part "):
            slug = "part" + title.split()[1]
        else:
            m = re.match(r"(\d+)", title)
            slug = f"ch{int(m.group(1)):02d}" if m else slug
        segs.append(dict(title=title, start=pg, end=end, slug=slug))
    return segs

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--chunk", type=int, default=3)
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--model", default=MODEL)
    ap.add_argument("--seg", default="")
    ap.add_argument("--pages", nargs=2, type=int)
    args = ap.parse_args()
    os.makedirs(OUT, exist_ok=True)
    segs = load_segments()
    jobs = []
    if args.pages:
        a, b = args.pages
        outfile = os.path.join(OUT, f"test_{a:03d}-{b:03d}.typ")
        jobs.append((a, b, outfile, args.model))
    else:
        for s in segs:
            if args.seg and s["slug"] != args.seg:
                continue
            p = s["start"]
            k = 0
            while p <= s["end"]:
                b = min(p + args.chunk - 1, s["end"])
                outfile = os.path.join(OUT, f"{s['slug']}_{k:02d}_{p:03d}-{b:03d}.typ")
                jobs.append((p, b, outfile, args.model))
                p = b + 1
                k += 1
    print(f"jobs={len(jobs)} workers={args.workers}")
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(job, j) for j in jobs]
        for i, f in enumerate(concurrent.futures.as_completed(futs)):
            try:
                fn, msg = f.result()
                print(f"[{i+1}/{len(jobs)}] {os.path.basename(fn)} {msg}", flush=True)
            except Exception as e:
                print(f"[{i+1}/{len(jobs)}] ERR {e}", flush=True)

if __name__ == "__main__":
    main()
