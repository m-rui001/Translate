# -*- coding: utf-8 -*-
"""Translate each cleaned book page to Chinese Typst via hcnsec auxiliary model."""
import os, re, json, time, argparse, sys
import urllib.request, concurrent.futures

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "plastonconcept", "raw")
OUT = os.path.join(ROOT, "work", "typst", "plastonconcept", "translated")
API = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"
MODELS = ["sensenova-6.9-flash", "sensenova-6.9-flash", "Qwen3.8-Flash-Next"]

SYSTEM = r"""你是材料科学、固体力学与金属物理领域的资深学术译者与排版专家，正在把 Springer 专著《The Plaston Concept: Plastic Deformation in Structural Materials》(2022) 的英文正文逐页译成简体中文 Typst 0.15 书稿。

【翻译要求】
1. 只输出本页对应的 Typst 正文和文末图注记录，不要代码围栏，不要任何解释、前言、总结，也不要重复页眉页脚或 `=== PAGE n ===` 标记。
2. 忠实完整：逐段逐句翻译，不增删、不概括、不漏句、不合并段落；保持原文段落划分（段落之间空一行）。若本页第一段是上一页末句的续写，请译成通顺的续句（可直接以原句主语/谓语延续），不要添加“接上页”等字样。
3. 标题：原文的节标题（如 `1.2 ...`）写成 `== 1.2 中文标题`；小节标题（如 `3.1.1 ...`）写成 `=== 3.1.1 中文标题`。若原文把编号 `1.2` 与标题分成两块，请合并为一个标题。不要把标题译为列表项。
4. 列表用 `- `；编号列表用 `+ `。强调内容用 `*...*`。
5. 图号、表号、式号引用：`Figure 1.2`/`Fig. 1.2` 译为“图 1.2”，`Table 1.1` 译为“表 1.1”，`Eq. (2.1)` 译为“式（2.1）”，`Sect. 2.3` 译为“2.3 节”。
6. 文献引用：保留作者姓氏与年份，把 `et al.` 改为“等”，英文括号改中文括号，如 `(Tsuji et al. 2020a)` → `（Tsuji 等，2020a）`；多篇文献之间用中文分号“；”。不要虚构或改写文献。
7. 人名、机构名、软件名（VASP、LAMMPS 等）、材料牌号（IF steel、1100-Al、ZKX600 等）、晶体学记号（{10-12}、⟨c + a⟩、[0001] 等）、缩写首次出现保留原文并给出中文；此后可直接用缩写。
8. 中文用全角标点；引号用中文引号“”；数值与单位之间留窄空格（如 300 MPa、0.2 µm）。

【术语统一】
plaston 塑变子；dislocation 位错；disclination 向错；disconnection 位错偶/断开（disconnection）；grain boundary 晶界；subgrain boundary 亚晶界；twin boundary 孪晶界；stacking fault 层错；deformation twinning 形变孪晶；twin 孪晶；partial dislocation 不全位错；Shockley partial 肖克利不全位错；Burgers vector 伯格斯矢量；slip plane 滑移面；slip system 滑移系；slip 滑移；cross-slip 交滑移；climb 攀移；Peierls barrier 佩尔斯势垒；dislocation core 位错芯；nucleation 形核；activation energy 激活能；activation volume 激活体积；activation entropy 激活熵；free energy 自由能；Gibbs free energy 吉布斯自由能；saddle point 鞍点；minimum energy path 最小能量路径（MEP）；nudged elastic band 微动弹性带（NEB）；shear transformation zone 剪切转变区；nanostructured 纳米结构；bulk nanostructured metal 块体纳米结构金属；ultrafine-grained (UFG) 超细晶（UFG）；severe plastic deformation (SPD) 剧烈塑性变形（SPD）；accumulative roll bonding (ARB) 累积叠轧（ARB）；equal-channel angular extrusion (ECAE) 等通道转角挤压（ECAE）；high-pressure torsion (HPT) 高压扭转（HPT）；strain hardening 应变硬化；work hardening 加工硬化；strain-hardening rate 加工硬化率；Hall–Petch 霍尔–佩奇；yield strength 屈服强度；tensile strength 抗拉强度；ductility 延性；plasticity 塑性；toughness 韧性；fracture toughness 断裂韧性；fatigue 疲劳；small crack 小裂纹；crack tip 裂纹尖端；plastic zone 塑性区；stress intensity factor 应力强度因子；first principles 第一性原理；density functional theory (DFT) 密度泛函理论（DFT）；molecular dynamics 分子动力学；phonon 声子；lattice correspondence 晶格对应；nonaffine atomic shuffling 非仿射原子“shuffling”（非仿射原子重排）；martensitic transformation 马氏体相变；twinning-induced plasticity (TWIP) 孪生诱发塑性（TWIP）；transformation-induced plasticity (TRIP) 相变诱发塑性（TRIP）；austenite 奥氏体；ferrite 铁素体；martensite 马氏体；high-Mn steel 高锰钢；magnesium alloy 镁合金；aluminum alloy 铝合金；precipitation hardening 析出强化；solid solution strengthening 固溶强化；grain refinement 晶粒细化；nanoindentation 纳米压痕；micropillar 微柱；TEM 透射电子显微镜（TEM）；EBSD 电子背散射衍射（EBSD）；synchrotron 同步辐射；X-ray diffraction (XRD) X 射线衍射（XRD）；dislocation density 位错密度；texture 织构；recrystallization 再结晶；annealing 退火；extrusion 挤压；alumina α-Al2O3 α-Al₂O₃ 氧化铝；ceramics 陶瓷；intermetallics 金属间化合物；metallic glass 金属玻璃；hetero-nanostructured 异质纳米结构；back stress 背应力；geometrically necessary dislocation 几何必需位错；yield drop 屈服降；Lüders band 吕德斯带；uniform elongation 均匀延伸率；elastic constants 弹性常数；shear modulus 剪切模量；Poisson's ratio 泊松比；stacking fault energy 层错能；surface energy 表面能。

【数学 — 必须使用 Typst 0.15 数学语法】
1. 行内公式写 `$...$`；无编号行间公式单独成行写 `$ ... $`；带编号行间公式写 `#eqn("2.1")[$ ... $]`（保留原编号，如 "2.1"、"3.4a"）。原文 PDF 抽取常把上下标、分式、根号、积分号压平或打乱，必须按物理/数学含义还原成正确公式，不要照抄乱码，也不要漏掉公式。
2. 只用 Typst 数学语法，严禁 LaTeX 命令（不要 `\alpha`、`\frac`、`\times`、`\mathrm`、`\left`、`\right`、`\mathbf`、`\partial` 等）。希腊字母直接写 `alpha beta gamma delta epsilon varepsilon zeta eta theta kappa lambda mu nu xi pi rho sigma tau phi varphi chi psi omega Gamma Delta Theta Lambda Xi Pi Sigma Phi Psi Omega`；运算符 `times dot plus.minus minus.plus approx equiv <= >= != -> arrow infinity partial nabla sum integral sqrt abs norm angle`；分式 `a/b` 或 `(a+b)/(c+d)`；上下标 `x_i^2`、`x_(i+1)^(n+1)`；多字符上下标加括号 `sigma_("xy")`；矢量粗体 `bold(r)`、`bold(b)`；单位正体 `"MPa"`、`"nm"`、`"eV"`、`"m"^(-2)`；矩阵 `mat(1, 0; 0, 1)`；分段函数 `cases(...)`；导数 `(partial u)/(partial x)`；"d" 微分可用 `dif` 或直接 `d`。
3. 张量/矩阵分量：`epsilon_(i j)`、`sigma_(i j)`、`C_(i j k l)`；晶向指数可用行内数学或文本，如 `$[0001]$`、`$angle 1 bar(2) 1 0 rangle$` 或直接 `⟨1̄210⟩`；化学式 `$"Al"_2"O"_3$`、`$alpha"-Al"_2"O"_3$`。
4. 行间公式必须单独成块；不要把公式塞进图注（简短行内符号除外）。

【图注记录（极重要）】
输入末尾会给出本页的图注（`[FIGURE X.Y] ...`，可能多行）。请把每个图注完整译成中文，并放在回答最后，格式严格为：
@@CAP X.Y@@
中文图注全文（删去开头的 "Fig. X.Y"；保留 (a)(b)(c) 等分图标记；保留并翻译来源/版权许可句中的 "Reprinted from ... with permission from ..." 为“转载自……，经……许可”；文献作者与期刊名可保留原文）
@@ENDCAP@@
每个输入图注必须恰好输出一条记录，编号一致；正文中不要再重复图注文字。

现在开始翻译用户给出的页面正文。"""

def load_models():
    return MODELS

def call_model(model, prompt, maxtok=3500, timeout=120):
    body = {"model": model, "reasoning_effort": "none", "temperature": 0.12, "max_tokens": maxtok,
            "messages": [{"role": "system", "content": SYSTEM}, {"role": "user", "content": prompt}]}
    req = urllib.request.Request(API, data=json.dumps(body).encode("utf-8"),
                                 headers={"Content-Type": "application/json", "Authorization": "Bearer " + KEY})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        d = json.load(r)
    ch = d["choices"][0]
    return ch["message"].get("content") or "", ch.get("finish_reason")

def clean_output(s, pn):
    s = s.strip()
    if s.startswith("```"):
        s = re.sub(r'^```[a-zA-Z]*\n', '', s)
        s = re.sub(r'\n```\s*$', '', s)
    # remove echoed page markers
    s = re.sub(r'(?m)^=== PAGE \d+ ===\s*$', '', s).strip()
    return s

def build_prompt(entry, prev_tail, next_head):
    body = entry["body_en"]
    caps = [c for c in entry["caps"] if "num" in c]
    parts = []
    if prev_tail:
        parts.append("【上一页末尾，仅帮助衔接上下文，不要翻译输出】\n" + prev_tail.strip())
    parts.append("【本页正文，请完整翻译】\n" + body)
    if next_head:
        parts.append("【下一页开头，仅帮助衔接上下文，不要翻译输出】\n" + next_head.strip())
    if caps:
        parts.append("【本页图注，请逐条译为中文并按要求输出 @@CAP X.Y@@ 记录】\n" + "\n\n".join(f"[FIGURE {c['num']}] {c['caption_en']}" for c in caps))
    return "\n\n".join(parts)

def do_page(args):
    ch, idx, entry, prev_tail, next_head, outdir = args
    pn = entry["page"]
    fn = os.path.join(outdir, f"p{pn:03d}.typ")
    if os.path.exists(fn) and os.path.getsize(fn) > 60:
        return pn, "cached", 0
    body = entry["body_en"].strip()
    if len(body) < 5 and not [c for c in entry["caps"] if "num" in c]:
        open(fn, "w", encoding="utf-8").write("")
        return pn, "empty", 0
    prompt = build_prompt(entry, prev_tail, next_head)
    models = load_models()
    last_err = None
    for attempt in range(4):
        model = models[min(attempt, len(models) - 1)]
        try:
            txt, finish = call_model(model, prompt, maxtok=3500, timeout=150)
            txt = clean_output(txt, pn)
            if len(txt) < max(30, int(len(body) * 0.25)):
                last_err = f"short({len(txt)}) model={model} finish={finish}"
                time.sleep(2 + attempt * 3)
                continue
            open(fn, "w", encoding="utf-8").write(txt + "\n")
            meta = {"page": pn, "ch": ch, "model": model, "finish": finish, "len": len(txt), "attempts": attempt + 1}
            open(os.path.join(outdir, f"p{pn:03d}.json"), "w", encoding="utf-8").write(json.dumps(meta, ensure_ascii=False))
            return pn, f"ok {len(txt)}", attempt + 1
        except Exception as e:
            last_err = f"{type(e).__name__}: {str(e)[:80]} model={model}"
            time.sleep(2 + attempt * 3)
    return pn, "ERR " + str(last_err), 4

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--chapters", default="1,2,3,4,5,6,7,8,9,10,11,12")
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--pages", default="")
    args = ap.parse_args()
    data = json.load(open(os.path.join(RAW, "pages_clean.json"), encoding="utf-8"))
    chs = [int(x) for x in args.chapters.split(",") if x.strip()]
    only_pages = set(int(x) for x in args.pages.split(",") if x.strip()) if args.pages else None
    jobs = []
    for ch in chs:
        cd = data[str(ch)]
        pages = cd["pages"]
        outdir = os.path.join(OUT, f"ch{ch:02d}")
        os.makedirs(outdir, exist_ok=True)
        for i, entry in enumerate(pages):
            if only_pages and entry["page"] not in only_pages:
                continue
            prev_tail = pages[i-1]["body_en"][-600:] if i > 0 else ""
            next_head = pages[i+1]["body_en"][:400] if i + 1 < len(pages) else ""
            jobs.append((ch, i, entry, prev_tail, next_head, outdir))
    print(f"{len(jobs)} jobs, workers={args.workers}", flush=True)
    ok = 0; errs = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(do_page, j) for j in jobs]
        for f in concurrent.futures.as_completed(futs):
            pn, status, att = f.result()
            print(f"page {pn}: {status} (attempts={att})", flush=True)
            if status.startswith("ERR"):
                errs.append((pn, status))
            else:
                ok += 1
    print(f"DONE ok={ok} errs={len(errs)}", flush=True)
    for e in errs: print("ERR", e, flush=True)

if __name__ == "__main__":
    main()
