# -*- coding: utf-8 -*-
"""Translate book segments and figure captions into Chinese Typst via hcnsec auxiliary model."""
import os, re, json, time, argparse, sys, threading
import urllib.request, concurrent.futures

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "plastonconcept", "raw")
OUT = os.path.join(ROOT, "work", "typst", "plastonconcept", "translated")
API = "https://api.hcnsec.cn/v1/chat/completions"
KEYS = ["sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH",
        "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"]
MODELS_PRIMARY = ["sensenova-6.9-flash", "sensenova-6.9-flash", "qwen4-35b-a3b"]

SYSTEM = r"""你是材料科学、固体力学与金属物理领域的资深学术译者，正在把 Springer 专著《The Plaston Concept: Plastic Deformation in Structural Materials》(2022) 译成简体中文 Typst 0.15 书稿。

【翻译要求】
1. 只输出中文 Typst 译文，不要代码围栏，不要解释、前言、后记，绝对不要抄写或重复英文原文。
2. 忠实完整：逐段逐句翻译，不增删、不概括、不漏句、不合并段落；段落之间空一行。保持原段落划分。
3. 标题标记：输入中 `[HEAD X.Y] 英文标题` 表示节标题，译成 `== X.Y 中文标题`；`[HEAD X.Y.Z] 英文标题` 表示小节标题，译成 `=== X.Y.Z 中文标题`。只翻译标题文字，不保留 [HEAD] 标记。正文里的普通段落不要加标题符号。
4. 列表用 `- `，编号列表用 `+ `；强调用 `*...*`。
5. 图号、表号、式号引用：`Fig. 1.2`/`Figure 1.2` → “图 1.2”，`Table 1.1` → “表 1.1”，`Eq. (2.1)` → “式（2.1）”，`Sect. 2.3` → “2.3 节”。
6. 文献引用：保留作者姓氏与年份，`et al.` 改“等”，英文括号改中文括号，如 `(Tsuji et al. 2020a)` → `（Tsuji 等，2020a）`；多篇用中文分号“；”。
7. 人名、材料牌号、软件名、晶体学记号、缩写首次出现保留原文并给中文；中文用全角标点，引号用“”；数值与单位间留空格。

【术语】
plaston 塑变子；dislocation 位错；disclination 向错；grain boundary 晶界；twin boundary 孪晶界；stacking fault 层错；deformation twinning 形变孪晶；partial dislocation 不全位错；Burgers vector 伯格斯矢量；slip plane 滑移面；slip system 滑移系；slip 滑移；cross-slip 交滑移；Peierls barrier 佩尔斯势垒；dislocation core 位错芯；nucleation 形核；activation energy 激活能；activation volume 激活体积；activation entropy 激活熵；free energy 自由能；Gibbs free energy 吉布斯自由能；saddle point 鞍点；minimum energy path 最小能量路径（MEP）；nudged elastic band 微动弹性带（NEB）；shear transformation zone 剪切转变区；nanostructured 纳米结构；bulk nanostructured metal 块体纳米结构金属；ultrafine-grained (UFG) 超细晶（UFG）；severe plastic deformation (SPD) 剧烈塑性变形（SPD）；accumulative roll bonding (ARB) 累积叠轧（ARB）；equal-channel angular extrusion (ECAE) 等通道转角挤压（ECAE）；high-pressure torsion (HPT) 高压扭转（HPT）；strain hardening 应变硬化；work hardening 加工硬化；strain-hardening rate 加工硬化率；Hall–Petch 霍尔–佩奇；yield strength 屈服强度；tensile strength 抗拉强度；ductility 延性；plasticity 塑性；toughness 韧性；fracture toughness 断裂韧性；fatigue 疲劳；small crack 小裂纹；crack tip 裂纹尖端；plastic zone 塑性区；stress intensity factor 应力强度因子；first principles 第一性原理；density functional theory (DFT) 密度泛函理论（DFT）；molecular dynamics 分子动力学；phonon 声子；lattice correspondence 晶格对应；nonaffine atomic shuffling 非仿射原子“shuffling”（非仿射原子重排）；martensitic transformation 马氏体相变；twinning-induced plasticity (TWIP) 孪生诱发塑性（TWIP）；transformation-induced plasticity (TRIP) 相变诱发塑性（TRIP）；austenite 奥氏体；ferrite 铁素体；martensite 马氏体；high-Mn steel 高锰钢；magnesium alloy 镁合金；aluminum alloy 铝合金；precipitation hardening 析出强化；solid solution strengthening 固溶强化；grain refinement 晶粒细化；nanoindentation 纳米压痕；micropillar 微柱；TEM 透射电子显微镜（TEM）；EBSD 电子背散射衍射（EBSD）；synchrotron 同步辐射；X-ray diffraction (XRD) X 射线衍射（XRD）；dislocation density 位错密度；texture 织构；recrystallization 再结晶；annealing 退火；extrusion 挤压；alumina α-Al₂O₃ 氧化铝；ceramics 陶瓷；intermetallics 金属间化合物；metallic glass 金属玻璃；hetero-nanostructured 异质纳米结构；back stress 背应力；geometrically necessary dislocation 几何必需位错；yield drop 屈服降；Lüders band 吕德斯带；uniform elongation 均匀延伸率；elastic constants 弹性常数；shear modulus 剪切模量；Poisson's ratio 泊松比；stacking fault energy 层错能；surface energy 表面能。

【数学 — Typst 0.15 语法】
1. 行内公式写 `$...$`；无编号行间公式单独成行写 `$ ... $`；带编号行间公式写 `#eqn("2.1")[$ ... $]`（保留原编号，如 "2.1"、"3.4a"）。PDF 抽取可能把上下标、分式、根号压平或乱序，必须按物理/数学含义还原为正确公式，不可漏公式。
2. 严禁 LaTeX 命令（不要 `\alpha`、`\frac`、`\times`、`\mathrm`、`\left`、`\right` 等）。希腊字母直接写 `alpha beta gamma delta epsilon varepsilon zeta eta theta kappa lambda mu nu xi pi rho sigma tau phi varphi chi psi omega Gamma Delta Theta Lambda Xi Pi Sigma Phi Psi Omega`；运算符 `times dot plus.minus minus.plus approx equiv <= >= != -> arrow infinity partial nabla sum integral sqrt abs norm angle`；分式 `a/b` 或 `(a+b)/(c+d)`；上下标 `x_i^2`、`x_(i+1)^(n+1)`；多字符下标加括号 `sigma_("xy")`；矢量粗体 `bold(r)`、`bold(b)`；单位正体 `"MPa"`、`"nm"`、`"eV"`；矩阵 `mat(...)`；分段 `cases(...)`；导数 `(partial u)/(partial x)`。
3. 张量分量 `epsilon_(i j)`、`sigma_(i j)`、`C_(i j k l)`；晶向可用 `$[0001]$`、`$angle 1 bar(2) 1 0 rangle$`；化学式 `$"Al"_2"O"_3$`。

现在开始翻译用户给出的正文段落。"""

CAP_SYSTEM = r"""你是材料科学领域的资深学术译者。请把用户给出的 Springer 图书图注（英文）完整、准确地译成简体中文。
要求：
1. 只输出中文图注正文，不要代码围栏、不要解释、不要重复英文原文。
2. 删去开头的 "Fig. X.Y" 编号；保留 (a)、(b)、(c) 等分图标记与编号。
3. 保留并翻译来源与版权许可句，如 "Reprinted from ... with permission from Elsevier" 译为“转载自……，经 Elsevier 许可”；期刊名、作者名、卷页、年份可保留原文。
4. 术语与正文一致：plaston 塑变子，dislocation 位错，grain boundary 晶界，twinning 孪晶，TEM 透射电子显微镜，EBSD 电子背散射衍射，etc.
5. 数学符号用 Typst 行内数学 `$...$`，如 `$d$`、`$gamma$`。"""

def mark_headings(text):
    paras = text.split('\n\n')
    out = []
    for p in paras:
        m = re.match(r'^(\d+\.\d+(?:\.\d+)?)\s+(.+)$', p.strip(), re.S)
        if m and len(p) < 240:
            num, title = m.group(1), re.sub(r'\s+', ' ', m.group(2)).strip()
            out.append(f"[HEAD {num}] {title}")
        else:
            out.append(p)
    return '\n\n'.join(out)

def api_call(system, user, model, max_retries=4, maxtok=2500, keyidx=0):
    last = None
    for attempt in range(max_retries):
        m = model if attempt < 2 else MODELS_PRIMARY[min(attempt, len(MODELS_PRIMARY)-1)]
        body = {"model": m, "reasoning_effort": "none", "temperature": 0.12, "max_tokens": maxtok,
                "messages": [{"role": "system", "content": system}, {"role": "user", "content": user}]}
        req = urllib.request.Request(API, data=json.dumps(body).encode("utf-8"),
            headers={"Content-Type": "application/json", "Authorization": "Bearer " + KEYS[keyidx % len(KEYS)]})
        try:
            with urllib.request.urlopen(req, timeout=100) as r:
                d = json.load(r)
            ch = d["choices"][0]
            c = (ch["message"].get("content") or "").strip()
            if c:
                return c, m, ch.get("finish_reason")
            last = f"empty finish={ch.get('finish_reason')}"
        except Exception as e:
            last = f"{type(e).__name__}: {str(e)[:90]}"
        time.sleep(1.5 + attempt * 2)
    raise RuntimeError(last)

def clean_trans(s):
    s = s.strip()
    if s.startswith('```'):
        s = re.sub(r'^```[a-zA-Z]*\n', '', s)
        s = re.sub(r'\n```\s*$', '', s)
    s = re.sub(r'(?m)^=== PAGE \d+ ===\s*$', '', s).strip()
    return s

def do_seg(job):
    ch, si, text, prev_tail, next_head, outdir = job
    fn = os.path.join(outdir, f"s{si:03d}.typ")
    if os.path.exists(fn) and os.path.getsize(fn) > 20:
        return f"ch{ch}s{si:03d}", "cached"
    user = ""
    if prev_tail:
        user += "【上文末尾，仅供衔接参考，无需输出】\n" + prev_tail.strip() + "\n\n"
    user += "【请完整翻译以下正文】\n" + mark_headings(text)
    if next_head:
        user += "\n\n【下文开头，仅供衔接参考，无需输出】\n" + next_head.strip()
    try:
        c, model, fin = api_call(SYSTEM, user, "sensenova-6.9-flash")
        c = clean_trans(c)
        if len(c) < (2 if len(text) < 120 else max(25, int(len(text) * 0.22))):
            return f"ch{ch}s{si:03d}", f"SHORT {len(c)}/{len(text)} model={model}"
        open(fn, "w", encoding="utf-8").write(c + "\n")
        open(fn[:-4] + ".json", "w", encoding="utf-8").write(json.dumps({"ch": ch, "seg": si, "model": model, "finish": fin, "len": len(c), "src_len": len(text)}, ensure_ascii=False))
        return f"ch{ch}s{si:03d}", f"ok {len(c)}"
    except Exception as e:
        return f"ch{ch}s{si:03d}", "ERR " + str(e)

def do_cap(job):
    num, cap_en, outdir = job
    fn = os.path.join(outdir, f"cap_{num.replace('.', '_')}.txt")
    if os.path.exists(fn) and os.path.getsize(fn) > 5:
        return "cap" + num, "cached"
    user = f"图号：{num}\n英文图注：\nFig. {num} {cap_en}\n\n请输出该图注的完整中文译文。"
    try:
        c, model, fin = api_call(CAP_SYSTEM, user, "sensenova-6.9-flash", maxtok=1800)
        c = clean_trans(c)
        # remove accidental leading "图 X.Y" or "Fig. X.Y"
        c = re.sub(r'^(?:图|Fig\.?)\s*' + re.escape(num) + r'\s*[：:.\-—]?\s*', '', c).strip()
        if len(c) < 2:
            return "cap" + num, "EMPTY"
        open(fn, "w", encoding="utf-8").write(c + "\n")
        open(fn[:-4] + ".json", "w", encoding="utf-8").write(json.dumps({"num": num, "model": model, "finish": fin, "len": len(c)}, ensure_ascii=False))
        return "cap" + num, f"ok {len(c)}"
    except Exception as e:
        return "cap" + num, "ERR " + str(e)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--mode", default="all", choices=["all", "segs", "caps"])
    ap.add_argument("--chapters", default="1,2,3,4,5,6,7,8,9,10,11,12")
    ap.add_argument("--workers", type=int, default=12)
    ap.add_argument("--limit", type=int, default=0)
    args = ap.parse_args()
    segs_all = json.load(open(os.path.join(RAW, "segments.json"), encoding="utf-8"))
    caps_all = json.load(open(os.path.join(RAW, "captions_en.json"), encoding="utf-8"))
    chs = [int(x) for x in args.chapters.split(",") if x.strip()]
    seg_jobs = []; cap_jobs = []
    if args.mode in ("all", "segs"):
        for ch in chs:
            segs = segs_all[str(ch)]
            outdir = os.path.join(OUT, f"ch{ch:02d}")
            os.makedirs(outdir, exist_ok=True)
            for si, text in enumerate(segs):
                prev_tail = segs[si-1][-350:] if si > 0 else ""
                next_head = segs[si+1][:220] if si + 1 < len(segs) else ""
                seg_jobs.append((ch, si, text, prev_tail, next_head, outdir))
    if args.mode in ("all", "caps"):
        capdir = os.path.join(OUT, "captions"); os.makedirs(capdir, exist_ok=True)
        for c in caps_all:
            cap_jobs.append((c["num"], c["caption_en"], capdir))
    if args.limit:
        seg_jobs = seg_jobs[:args.limit] if seg_jobs else []
        if args.mode == "all":
            pass
    print(f"seg jobs={len(seg_jobs)} cap jobs={len(cap_jobs)} workers={args.workers}", flush=True)
    bad = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(do_seg, j) for j in seg_jobs] + [ex.submit(do_cap, j) for j in cap_jobs]
        done = 0
        for f in concurrent.futures.as_completed(futs):
            name, status = f.result()
            done += 1
            if status.startswith("ERR") or status.startswith("SHORT") or status.startswith("EMPTY"):
                bad.append((name, status))
            if done % 10 == 0 or len(futs) < 30 or status.startswith("ERR"):
                print(f"[{done}/{len(futs)}] {name}: {status}", flush=True)
    print(f"FINISHED bad={len(bad)}", flush=True)
    for b in bad: print("BAD", b, flush=True)

if __name__ == "__main__":
    main()
