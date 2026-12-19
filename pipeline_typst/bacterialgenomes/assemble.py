# -*- coding: utf-8 -*-
"""Assemble translated chunks into Typst chapter files for Bacterial Genomes."""
import glob, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
WORK = os.path.join(ROOT, "work", "typst", "bacterialgenomes")
EX = os.path.join(WORK, "extracted")
TRANS = os.path.join(WORK, "translated")
CH = os.path.join(HERE, "chapters")
FIG = os.path.join(HERE, "figures")
os.makedirs(CH, exist_ok=True)

body = json.load(open(os.path.join(EX, "body.json"), encoding="utf-8"))
body_by_id = {c["id"]: c for c in body}
en_caps = json.load(open(os.path.join(EX, "captions.json"), encoding="utf-8"))
notes_en = json.load(open(os.path.join(EX, "footnotes.json"), encoding="utf-8"))
structured = json.load(open(os.path.join(EX, "structured.json"), encoding="utf-8"))

CH_TITLES = {
    "preface": ("前言", "Preface"),
    "ch1": ("第1章　一切大小生灵", "All creatures great and small"),
    "ch2": ("第2章　细菌的分子与生命的分子", "The molecules of bacteria and of life"),
    "ch3": ("第3章　基因组：多少 DNA？", "The genome: how much DNA?"),
    "ch4": ("第4章　细菌基因组的潮起潮落", "The ebb and flow of bacterial genomes"),
    "ch5": ("第5章　基因组的读取与组织", "Reading and organising the genome"),
    "afterword": ("后记", "Afterword"),
}
SEC = {
    "1.1": "1.1　细菌：数量众多，种类繁多",
    "1.2": "1.2　微小动物",
    "1.3": "1.3　微生物学的黄金时代：化学、生物学与生态学",
    "1.4": "1.4　抗生素：微生物竞争与代谢可塑性",
    "2.1": "2.1　分子生物学入门",
    "2.2": "2.2　捕食细菌的病毒",
    "2.3": "2.3　遗传物质（一）：细菌与“转化因子”",
    "2.4": "2.4　遗传物质（二）：噬菌体的生活周期",
    "2.5": "2.5　分子遗传学的奇迹之年（annus mirabilis）",
    "2.6": "2.6　生命之树与细菌在其中的位置",
    "3.1": "3.1　最早的基因组序列",
    "3.2": "3.2　最早的细菌基因组：细胞生命的最小基因组",
    "3.3": "3.3　最小基因组的实例",
    "3.4": "3.4　基因组大小与信息含量",
    "3.5": "3.5　一段 DNA 序列的命运",
    "3.6": "3.6　一段 DNA 序列的成本",
    "4.1": "4.1　失去 DNA",
    "4.2": "4.2　获得 DNA",
    "4.3": "4.3　改变 DNA",
    "4.4": "4.4　事件之间的平衡：获得、丢失与突变",
    "4.5": "4.5　力量之间的平衡：选择与漂变",
    "5.1": "5.1　基因组表达与决策",
    "5.2": "5.2　大肠杆菌的转录调控网络",
    "5.3": "5.3　驱动应激反应：$sigma^S$ 与 $sigma^D$ 的竞争",
    "5.4": "5.4　管理水平获得 DNA 的代价：“基因组哨兵”",
    "5.5": "5.5　调控的演化",
    "5.6": "5.6　为读取而构建，为构建而读取",
}
REDRAWN = {
    "2.1": "cetz-tree-of-life",
    "3.6": "cetz-ne-s-heatmap",
    "5.1": "cetz-transcription-init",
    "5.3": "cetz-activation-repression",
    "5.13": "cetz-transcription-supercoiling",
}
TABLE_ROWS = [
    ("复制", "13", "dnaB, dnaE, dnaG, dnaN, dnaQ, dnaX, gyrA, gyrB, holA"),
    ("转录", "8", "deaD, greA, nusA, nusG, rpoA, rpoB, rpoC, rpoD"),
    ("翻译", "96", "alaS, valS, serS, pth, rnpA, rplA, rplB, rpsS, rpsT, obg, tsf, infA"),
    ("DNA 修复、限制与修饰", "3", "nth, polA, ung"),
    ("蛋白质加工", "15", "map, pepA, dnaJ, grpE, ffh, ftsY, secE, secY, gcp"),
    ("细胞过程", "5", "ftsZ, pitA, ptsG, ptsI, ptsH"),
    ("能量与中间代谢", "56", "eno, gapA, ldh, pgi, pgk, tpiA, atpA, atpB, atpC, rpe, cdsA, pssA, adk, upp, coaA, ribF"),
]


def load_json_dir(sub):
    out = {}
    for fn in sorted(glob.glob(os.path.join(TRANS, sub, "*.json"))):
        key = os.path.basename(fn)[:-5]
        out[key] = json.load(open(fn, encoding="utf-8"))
    return out


def escape_text(s, keep_math=True):
    """Make plain text safe for Typst markup; keep $...$ math spans."""
    if keep_math and "$" in s:
        parts = s.split("$")
        if len(parts) % 2 == 1:
            res = []
            for i, p in enumerate(parts):
                res.append(escape_text(p, keep_math=False) if i % 2 == 0 else p)
            return "$".join(res)
    s = s.replace("\\", "\\\\")
    for ch in ("#", "_", "*", "@", "~", "`"):
        s = s.replace(ch, "\\" + ch)
    return s


LATEX_MAP = {
    "times": "times", "cdot": "dot", "approx": "approx", "sim": "tilde", "simeq": "approx.eq",
    "leq": "<=", "le": "<=", "geq": ">=", "ge": ">=", "neq": "!=", "ne": "!=",
    "pm": "plus.minus", "mp": "minus.plus", "infty": "infinity", "to": "arrow.r", "rightarrow": "arrow.r",
    "leftarrow": "arrow.l", "leftrightarrow": "arrow.l.r", "Rightarrow": "arrow.r.double",
    "mu": "mu", "delta": "delta", "Delta": "Delta", "sigma": "sigma", "Sigma": "Sigma",
    "alpha": "alpha", "beta": "beta", "gamma": "gamma", "lambda": "lambda", "rho": "rho",
    "pi": "pi", "tau": "tau", "theta": "theta", "phi": "phi", "chi": "chi", "omega": "omega",
    "sum": "sum", "prod": "product", "int": "integral", "partial": "partial", "nabla": "nabla",
    "circ": "degree", "degree": "degree", "ldots": "dots", "cdots": "dots.c", "dots": "dots", "quad": "quad", "qquad": "wide",
    "text": "upright", "mathrm": "upright", "mathbf": "bold", "mathit": "italic",
    "log": "log", "ln": "ln", "exp": "exp", "sin": "sin", "cos": "cos", "tan": "tan", "max": "max", "min": "min",
    "binom": "binom", "frac": "frac",
}


def fix_latex_math(s):
    parts = s.split("$")
    if len(parts) % 2 == 1:
        for i in range(1, len(parts), 2):
            m = parts[i]
            # \frac{a}{b} -> (a)/(b)
            for _ in range(3):
                m = re.sub(r"\\frac\{([^{}]+)\}\{([^{}]+)\}", r"(\1)/(\2)", m)
            def rc(mm):
                name = mm.group(1)
                return LATEX_MAP.get(name, name)
            m = re.sub(r"\\([A-Za-z]+)", rc, m)
            m = m.replace("\\,", " ").replace("\\;", " ").replace("\\ ", " ")
            for _ in range(2):
                m = re.sub(r"\^\{([^{}]*)\}", r"^(\1)", m)
                m = re.sub(r"_\{([^{}]*)\}", r"_(\1)", m)
            parts[i] = m
        return "$".join(parts)
    return s


GREEK = {"σ": "sigma", "δ": "delta", "μ": "mu", "λ": "lambda", "ρ": "rho", "α": "alpha",
         "β": "beta", "γ": "gamma", "θ": "theta", "ω": "omega", "Δ": "Delta", "Σ": "Sigma",
         "Φ": "Phi", "φ": "phi", "τ": "tau", "π": "pi"}


def normalize_notation(s):
    """Convert leftover σ^(S), N_(e), 10^(9) style notation outside math into Typst math."""
    parts = s.split("$")
    if len(parts) % 2 == 1:
        for i in range(0, len(parts), 2):
            seg = parts[i]
            def rg_sup(m):
                ch = m.group(1)
                return "$" + GREEK.get(ch, ch) + "^(" + m.group(2) + ")$"
            def rg_sub(m):
                ch = m.group(1)
                return "$" + GREEK.get(ch, ch) + "_(" + m.group(2) + ")$"
            seg = re.sub(r"([σδμλαβγθωΔΣΦφτπ])\^\(([^)]+)\)", rg_sup, seg)
            seg = re.sub(r"([σδμλαβγθωΔΣΦφτπ])_\(([^)]+)\)", rg_sub, seg)
            seg = re.sub(r"(?<![A-Za-z])([A-Za-z])\^\(([^)]+)\)", lambda m: "$" + m.group(1) + "^(" + m.group(2) + ")$", seg)
            seg = re.sub(r"(?<![A-Za-z])([A-Za-z])_\(([^)]+)\)", lambda m: "$" + m.group(1) + "_(" + m.group(2) + ")$", seg)
            seg = re.sub(r"(\d+)\^\(([^)]+)\)", lambda m: "$" + m.group(1) + "^(" + m.group(2) + ")$", seg)
            parts[i] = seg
        return "$".join(parts)
    return s


TEXT_FIXES = [
    ("“care[d] to defend”{{113}}自己的方案", "“费心为自己方案辩护”{{113}}"),
    ("“solid, pragmatic basis for the belief that a scientific definition of the bacteria constitutes an attainable goal.”", "“一个坚实的、务实的信念基础：对细菌的科学定义是可以达成的目标。”"),
]


def sanitize_body_text(s):
    """Light cleanup of model Typst output; escape stray unsafe chars outside math."""
    s = s.strip()
    s = re.sub(r"\n{2,}", "\n", s)
    for a, b in TEXT_FIXES:
        s = s.replace(a, b)
    s = s.replace("$^o$C", "$degree$C").replace("$^0$C", "$degree$C").replace("$^o$ C", "$degree$C")
    s = re.sub(r"\$\^\s*(?:\\circ|circ|o|0)\s*\$\s*C", "$degree$C", s)
    s = re.sub(r"\$\^\s*(?:\\circ|circ|o|0)\s*C\$", "$degree C$", s)
    s = fix_latex_math(s)
    s = normalize_notation(s)
    return s


class Loader:
    def __init__(self):
        self.body_on = load_json_dir("body")
        mb = os.path.join(EX, "manual_body.json")
        if os.path.exists(mb):
            self.body_on.update(json.load(open(mb, encoding="utf-8")))
        self.notes_on = load_json_dir("notes")
        self.caps_on = load_json_dir("captions")
        mc = os.path.join(EX, "manual_captions.json")
        if os.path.exists(mc):
            self.caps_on["manual"] = json.load(open(mc, encoding="utf-8"))
        self.notes = {}
        for k, d in self.notes_on.items():
            for num, txt in d.items():
                self.notes.setdefault(k.split("_")[0], {})[str(num)] = txt
        self.caps = {}
        for k, d in self.caps_on.items():
            self.caps.update(d)

    def chapter_paras(self, chid):
        """Return list of translated paragraph texts for chapter, indexed like body.json."""
        ch = body_by_id[chid]
        nparas = sum(1 for it in ch["items"] if it["kind"] == "para")
        out = [None] * nparas
        for key, arr in self.body_on.items():
            if key == "front_author_00":
                continue
            chid_k = key.split("_")[0]
            if chid_k != chid:
                continue
            # read chunk metadata for start index
            meta = json.load(open(os.path.join(WORK, "chunks", "body", key + ".json"), encoding="utf-8"))
            for i, txt in enumerate(arr):
                idx = meta["start"] + i
                if idx < len(out):
                    out[idx] = txt
        return out

    def notes_for(self, chid):
        # merge all note chunk files belonging to chapter
        res = {}
        for key, d in self.notes_on.items():
            if key.split("_")[0] == chid:
                for num, txt in d.items():
                    res[str(num)] = txt
        return res

    def caption(self, num):
        return self.caps.get(num)


def typst_image_width(num):
    try:
        from PIL import Image
        p = os.path.join(FIG, f"fig{num}.png")
        w, h = Image.open(p).size
        aspect = w / h
        if aspect > 2.2:
            return "96%"
        if aspect > 1.55:
            return "92%"
        if aspect < 0.85:
            return "76%"
        return "88%"
    except Exception:
        return "88%"


def render_table_31(cap):
    rows = []
    for fn, num, genes in TABLE_ROWS:
        rows.append(f"[{escape_text(fn)}], [{num}], [\\#text(font: \"DejaVu Sans Mono\", size: 8pt)[{escape_text(genes)}]]")
    body = "#table(\n    columns: (auto, auto, 1fr),\n    align: (left, center, left),\n    stroke: 0.35pt + luma(150),\n    inset: (x: 5pt, y: 4pt),\n    table.header([*基因功能*], [*基因数*], [*示例基因*]),\n    " + ",\n    ".join(rows) + ",\n  )"
    return f"#table-block(\"3.1\", \"{escape_text(cap)}\")[\n  {body}\n]"


def sub_footnotes(text, notes, where, fallback=None):
    missing = []
    fallback = fallback or {}

    def repl(m):
        n = m.group(1)
        if n in notes:
            body = normalize_notation(fix_latex_math(notes[n]))
        elif n in fallback:
            body = fallback[n]
        else:
            missing.append(n)
            return f"[脚注{n}缺失]"
        return "#footnote[" + escape_text(body) + "]"

    out = re.sub(r"\{\{(\d+)\}\}", repl, text)
    if missing:
        print(f"WARN {where}: missing notes {sorted(set(missing))}")
    return out


def assemble_chapter(chid, L, author_mode=False):
    ch = body_by_id[chid]
    paras = L.chapter_paras(chid)
    notes = L.notes_for(chid)
    fallback_notes = notes_en.get(chid, {})
    title_zh, title_en = CH_TITLES[chid]
    lines = ['#import "../template.typ": *', '#import "../cetzfigs.typ": *', ""]
    lines.append(f"= {title_zh}")
    lines.append(f"#align(center)[#text(size: 9.5pt, fill: luma(105))[{title_en}]]")
    lines.append("#v(0.5em)")
    lines.append("")
    pidx = 0
    pending_fn = ""
    for it in ch["items"]:
        k = it["kind"]
        if k == "sec":
            hkey = it["key"]
            htxt = SEC.get(hkey, it["en"])
            # heading footnote (5.4 -> 61): attach to following paragraph to keep TOC clean
            fns = it.get("fn", [])
            fn_suffix = ""
            for fn in fns:
                if str(fn) in notes:
                    fn_suffix += "#footnote[" + escape_text(normalize_notation(fix_latex_math(notes[str(fn)]))) + "]"
                elif str(fn) in fallback_notes:
                    fn_suffix += "#footnote[" + escape_text(fallback_notes[str(fn)]) + "]"
            pending_fn = fn_suffix
            lines.append(f"== {htxt}")
            lines.append("")
        elif k == "para":
            if pidx >= len(paras) or paras[pidx] is None:
                print(f"WARN {chid}: paragraph {pidx} missing translation")
                txt = "[待译]"
            else:
                txt = sanitize_body_text(paras[pidx])
            txt = txt.replace("$10^78$ 个合子", "$10^78${{78}} 个合子")
            txt = sub_footnotes(txt, notes, f"{chid} para{pidx}", fallback_notes)
            if pending_fn:
                txt = pending_fn + txt
                pending_fn = ""
            mnum = re.match(r"^(\d+)\.\s+(.*)$", txt, re.S)
            if mnum and "\n" not in txt.strip():
                lines.append(f"#grid(columns: (auto, 1fr), column-gutter: 0.5em, [#text(weight: \"bold\")[{mnum.group(1)}.]], [#par(first-line-indent: 0pt)[{mnum.group(2)}]])")
            else:
                mb = re.match(r"^[-•]\s+(.*)$", txt, re.S)
                if mb and "\n" not in txt.strip():
                    lines.append(f"#grid(columns: (auto, 1fr), column-gutter: 0.5em, [#text(weight: \"bold\")[•]], [#par(first-line-indent: 0pt)[{mb.group(1)}]])")
                else:
                    lines.append(txt)
            lines.append("")
            pidx += 1
        elif k == "fig":
            num = it["num"]
            cap = normalize_notation(fix_latex_math(L.caption(num) or ""))
            if not cap:
                print(f"WARN {chid}: missing caption {num}")
                cap = en_caps.get(num, "")
            if num in REDRAWN:
                lines.append(f"#fig-cetz(\"{num}\", {REDRAWN[num]}(), [{escape_text(cap)}])")
            else:
                w = typst_image_width(num)
                lines.append(f"#fig-block(\"{num}\", \"figures/fig{num}.png\", [{escape_text(cap)}], width: {w})")
            lines.append("")
        elif k == "table":
            num = it["num"]
            cap = fix_latex_math(L.caption(num) or en_caps.get(num, ""))
            if num == "3.1":
                lines.append(render_table_31(cap))
            else:
                lines.append(f"// table {num} not implemented")
            lines.append("")
    return "\n".join(lines).rstrip() + "\n"


def parse_bib():
    sections = {i: [] for i in range(1, 6)}
    cur = None
    for pg in range(238, 242):
        for it in structured[str(pg)]["items"]:
            typ = it["type"]
            txt = it.get("text", "").strip()
            if typ == "heading":
                m = re.search(r"Chapter\s+(\d+)", txt)
                if m:
                    cur = int(m.group(1))
            elif typ == "para" and cur is not None and txt:
                sections[cur].append(txt)
    out = {}
    for k, items in sections.items():
        # join lines, dehyphenate
        s = ""
        for t in items:
            if not s:
                s = t
            elif s.endswith("-") and t[:1].islower():
                s = s[:-1] + t
            else:
                s += " " + t
        s = re.sub(r"\s+", " ", s).strip()
        # split references: author surname, initial(s),
        pat = r"(?=(?:van |de |von |del )?[A-ZÀ-Ý][A-Za-zÀ-ÿ’'\-]+,\s+(?:[A-Z]\.|[A-Z][a-z]+,))"
        parts = [x.strip() for x in re.split(pat, s) if x.strip()]
        # filter pieces without year/doi/url likely continuation if split fails
        merged = []
        for p in parts:
            if merged and not re.search(r"(19|20)\d\d|https?://|doi\.org|Press|University|arXiv", p[:120]) and len(p) < 90:
                merged[-1] += " " + p
            else:
                merged.append(p)
        out[k] = merged
    return out


def assemble_bibliography(L):
    bib = parse_bib()
    lines = ['#import "../template.typ": *', "", "= 参考文献选目", "#align(center)[#text(size: 9.5pt, fill: luma(105))[Selected bibliography]]", "#v(0.5em)", ""]
    for k in range(1, 6):
        lines.append(f"== 第 {k} 章")
        lines.append("")
        lines.append("#refs-wrap[")
        for i, ref in enumerate(bib[k], 1):
            lines.append(f"  #grid(columns: (auto, 1fr), column-gutter: 0.45em)[#text(weight: \"bold\")[{i}.], [#par(first-line-indent: 0pt)[{escape_text(ref)}]]]")
        lines.append("]")
        lines.append("")
    return "\n".join(lines).rstrip() + "\n", bib



def assemble_index():
    """Build bilingual note + original English index in two columns (page refs are original book pages)."""
    fn = os.path.join(EX, "index_entries.json")
    entries = json.load(open(fn, encoding="utf-8")) if os.path.exists(fn) else []
    lines = ['#import "../template.typ": *', "", "= 索引", "#align(center)[#text(size: 9.5pt, fill: luma(105))[Index]]", "#v(0.4em)",
             "#par(first-line-indent: 0pt, justify: true, leading: 0.75em)[#text(size: 8.6pt, fill: luma(85))[说明：以下索引保留原书英文词条与页码（页码指原书页码），按原书字母顺序排列；双栏排印。]]",
             "#v(0.6em)"]
    lines.append("#set text(size: 8.4pt)")
    lines.append("#columns(2, gutter: 14pt)[")
    for term, pages in entries:
        lines.append(f"  #par(first-line-indent: 0pt, leading: 0.65em, spacing: 0.18em, justify: false)[{escape_text(term)} #text(fill: luma(95))[{escape_text(pages)}]]")
    lines.append("]")
    return "\n".join(lines).rstrip() + "\n"


def main():
    L = Loader()
    print("translated body chunks:", len(L.body_on), "note chunks:", len(L.notes_on), "caption chunks:", len(L.caps_on))
    # chapters
    for chid in ["preface", "ch1", "ch2", "ch3", "ch4", "ch5", "afterword"]:
        txt = assemble_chapter(chid, L)
        fname = {"preface": "ch00_preface.typ", "afterword": "ch06_afterword.typ"}.get(chid)
        if not fname:
            fname = "ch0" + chid[-1] + ".typ"
        fn = os.path.join(CH, fname)
        open(fn, "w", encoding="utf-8", newline="\n").write(txt)
        print("wrote", os.path.basename(fn), len(txt), "chars")
    # about author (special single paragraph, no chapter notes)
    fa = L.body_on.get("front_author_00")
    if fa:
        lines = ['#import "../template.typ": *', "", "= 作者简介", "#align(center)[#text(size: 9.5pt, fill: luma(105))[About the author]]", "#v(0.5em)", ""]
        for p in fa:
            lines.append(p.strip())
            lines.append("")
        open(os.path.join(CH, "ch00_author.typ"), "w", encoding="utf-8", newline="\n").write("\n".join(lines).rstrip() + "\n")
        print("wrote ch00_author.typ")
    else:
        print("WARN no front_author translation yet")
    # bibliography
    bib_txt, bib = assemble_bibliography(L)
    open(os.path.join(CH, "ch07_bibliography.typ"), "w", encoding="utf-8", newline="\n").write(bib_txt)
    print("bib counts:", {k: len(v) for k, v in bib.items()})
    # index
    idx_fn = os.path.join(CH, "ch08_index.typ")
    open(idx_fn, "w", encoding="utf-8", newline="\n").write(assemble_index())
    print("wrote ch08_index.typ")
    # main
    main_typ = '''#import "template.typ": *
#show: book

#cover-page()
#title-page()

#set page(numbering: "i", header: none)
#counter(page).update(1)
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[目　录]
]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#include "chapters/ch00_author.typ"

#pagebreak()
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 18pt, weight: "bold", fill: accent)[插图与表格目录]
]
#v(0.5em)
#outline(title: none, target: figure.where(kind: image), depth: 1, indent: 0pt)
#v(1.0em)
#outline(title: [*表格*], target: figure.where(kind: table), depth: 1, indent: 0pt)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch00_preface.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06_afterword.typ"
#include "chapters/ch07_bibliography.typ"
#include "chapters/ch08_index.typ"
'''
    open(os.path.join(HERE, "main.typ"), "w", encoding="utf-8", newline="\n").write(main_typ)
    print("wrote main.typ")


if __name__ == "__main__":
    main()
