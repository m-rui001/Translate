# -*- coding: utf-8 -*-
"""Assemble Typst chapter files from extracted JSON + translations."""
import os, re, json, glob
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EX = os.path.join(ROOT, "work", "typst", "batterytech", "extracted")
TR = os.path.join(ROOT, "work", "typst", "batterytech", "translated")
PIPE = os.path.join(ROOT, "pipeline_typst", "batterytech")
CHDIR = os.path.join(PIPE, "chapters")
FIGDIR = os.path.join(PIPE, "figures")
os.makedirs(CHDIR, exist_ok=True)

ESC = {"\\": "\\\\", "#": "\\#", "$": "\\$", "<": "\\<", ">": "\\>", "@": "\\@", "~": "\\~", "_": "\\_", "*": "\\*", "[": "\\[", "]": "\\]"}
SUB_MAP = str.maketrans("0123456789+-−=()aehijklmnoprstuvx", "₀₁₂₃₄₅₆₇₈₉₊₋₋₌₍₎ₐₑₕᵢⱼₖₗₘₙₒₚᵣₛₜᵤᵥₓ")
SUP_MAP = str.maketrans("0123456789+-−=()inlrstx", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁻⁼⁽⁾ⁱⁿˡʳˢᵗˣ")
SUB_CHARS = set("0123456789+-−=()aehijklmnoprstuvx")
SUP_CHARS = set("0123456789+-−=()inlrstx")

def esc(s):
    out = []
    for ch in s:
        out.append(ESC.get(ch, ch))
    return "".join(out)

def typlist_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

def get_tr(trans, key, orig):
    z = trans.get(key)
    if not z or not z.strip():
        return orig
    if sorted(re.findall(r"⟦t\d+⟧", z)) != sorted(re.findall(r"⟦t\d+⟧", orig or "")):
        return orig
    return z

EQ_TYPST = {
    (10, 0): '"solvent" + "Li" -> "solvent"^(bullet -) + "Li"^+ ("solv")',
    (10, 1): '"solvent"^(bullet -) + "solvent" -> ("solvent–solvent")^(bullet -)',
    (10, 2): '"solvent"^(bullet -) + "LiPF"_6 ("solv") -> "LiF" ("solid") + ("PF"_5 "–solvent")^(bullet -)',
    (15, 0): 'P = N dot P_"cell" = U_"cell" dot i dot A_"cell"',
    (15, 1): 'U_"cell" = U_0 - R_"cell" dot i',
    (15, 2): 'P = N dot (U_0 - R_"cell" dot i) dot i dot A_"cell"',
    (15, 3): 'E = P dot t',
    (15, 4): 'dot(n)_"R" = P / (U_"cell" dot e dot z dot N_A)',
    (15, 5): 'V_"PE" = V_"NE" = (dot(n)_"R" dot t) / (c_"R" dot "DOD")',
    (15, 6): 'P_"pump" = dot(V) dot Delta p = f dot (dot(n)_"R") / c_"R" dot Delta p',
    (15, 7): 'eta_"E" = (P_"discharge" - P_"pump") / (-P_"charge") = eta_"C" dot eta_"V"',
    (15, 8): 'C = P dot c_(P,"sub") + E dot c_(E,"sub")',
    (15, 9): 'C = P dot c_(P,"sub") + E dot c_(E,"sub") + C_"fix"',
    (15, 10): 'C_"VFB" = P dot 1000 " EUR/kW" + E dot 300 " EUR/kWh"',
    (15, 11): '"LCOS" = ("CAPEX" + "OPEX") / (E dot N_"cycle")',
    (15, 12): '"LCOS" = sum_(t=0)^n (("CAPEX"_t - R_t + "OPEX"_t + c_("el",t) dot E_t / eta) / ((1 + i)^t dot E_t))',
    (18, 0): 'R_j = sum w_i dot N_i (C_i) quad "for" i',
    (18, 1): 'P_i = S_i^((-)) / (S_i^((+)) + S_i^((-)))',
}

CETZ_FIGS = {"1.1": "fig11-drivers", "11.1": "fig111-open", "15.1": "fig151-levels", "16.2": "fig162-acceptance"}

def img_width_cm(fpath, max_w=16.2, max_h=11.8):
    try:
        w, h = Image.open(fpath).size
        return round(min(max_w, max_h * w / h), 2)
    except Exception:
        return 14.0

# ---------- translations ----------
def load_translations():
    t = {}
    for f in sorted(glob.glob(os.path.join(TR, "chunks", "chunk_*.json"))):
        try:
            rec = json.load(open(f, encoding="utf-8"))
            t.update(rec.get("translations", {}))
        except Exception:
            pass
    for f in sorted(glob.glob(os.path.join(TR, "bee", "batch_*.json"))):
        try:
            t.update(json.load(open(f, encoding="utf-8")))
        except Exception:
            pass
    for f in sorted(glob.glob(os.path.join(TR, "manual_part*.txt"))):
        try:
            for blk in re.finditer(r"<<<\s*([^>\n]+?)\s*>>>\s*(.*?)(?=<<<|\Z)", open(f, encoding="utf-8").read(), re.S):
                z = re.sub(r"\s+", " ", blk.group(2)).strip()
                if z:
                    t[blk.group(1).strip()] = z
        except Exception:
            pass
    fn = os.path.join(TR, "translations.json")
    if os.path.exists(fn):
        try:
            t.update(json.load(open(fn, encoding="utf-8")))
        except Exception:
            pass
    return t

# ---------- inline rendering ----------
def render_token(tid, tokens, trans, cpref, fn_orig):
    tok = tokens.get(tid)
    if not tok:
        return ""
    kind = tok.get("kind")
    content = tok.get("content", "")
    if kind == "sub":
        raw = str(content)
        compact = raw.replace(" ", "")
        if compact and all(ch in SUB_CHARS for ch in compact):
            return compact.translate(SUB_MAP)
        return "#sub[" + esc(raw) + "]"
    if kind == "sup":
        raw = str(content)
        compact = raw.replace(" ", "")
        if compact and all(ch in SUP_CHARS for ch in compact):
            return compact.translate(SUP_MAP)
        return "#super[" + esc(raw) + "]"
    if kind == "fn":
        num = str(content).strip()
        key = f"{cpref}.fn{num}"
        orig_fn = fn_orig.get(num, "")
        zfn = get_tr(trans, key, orig_fn)
        body = render_inline(zfn, tokens, trans, cpref, fn_orig)
        return "#footnote[" + body + "]"
    if kind == "img":
        return '#image("/figures/' + str(content) + '", width: 100%)'
    if kind == "math":
        c = str(content)
        if "dot{n}" in c:
            return '$dot(n)_"R"$'
        if "dot{V}" in c:
            return '$dot(V)$'
        if "Delta" in c:
            return '$Delta$'
        return '$' + c + '$'
    return esc(str(content))

def render_inline(text, tokens, trans, cpref, fn_orig):
    if not text:
        return ""
    sent = []
    def repl(m):
        tid = m.group(1)
        sent.append(render_token(tid, tokens, trans, cpref, fn_orig))
        return "\uE000" + str(len(sent) - 1) + "\uE001"
    s = re.sub(r"⟦(t\d+)⟧", repl, text)
    # bold then italic markers from extraction/model
    s = re.sub(r"\*\*(.+?)\*\*", lambda m: "\uE010" + m.group(1) + "\uE011", s)
    s = re.sub(r"(?<![A-Za-z0-9])_([^_\n]{1,200}?)_(?![A-Za-z0-9])", lambda m: "\uE012" + m.group(1) + "\uE013", s)
    s = esc(s)
    s = s.replace("\uE010", "#strong[").replace("\uE011", "]").replace("\uE012", "#emph[").replace("\uE013", "]")
    while True:
        m = re.search("\uE000(\\d+)\uE001", s)
        if not m:
            break
        s = s[:m.start()] + sent[int(m.group(1))] + s[m.end():]
    # 防止 #sub[...] 等函数调用后紧跟 ( 或 [ 被解析为额外参数
    s = re.sub(r'(#(?:sub|super|emph|strong|footnote)\[[^\]]*\])(\()', r'\1#("(")', s)
    s = re.sub(r'(#(?:sub|super|emph|strong|footnote)\[[^\]]*\])(\[)', r'\1#("[")', s)
    return s

def esc_ref(s):
    out = []
    for ch in s:
        out.append(ESC.get(ch, ch))
    return "".join(out)

# ---------- table rendering ----------
def render_table(num, tab, tokens, trans, cpref):
    lines = []
    cap_key = f"{cpref}.tab{num}.cap"
    cap = get_tr(trans, cap_key, tab.get("caption", ""))
    capr = render_inline(cap, tokens, trans, cpref, {})
    lines.append(f'#tabcap("{num}")[{capr}]')
    if tab.get("kind") == "image":
        fn = tab.get("image")
        w = img_width_cm(os.path.join(FIGDIR, fn), max_w=16.2, max_h=17.0)
        lines.append(f'#block(width: 100%, breakable: false, above: 0.15em, below: 0.9em)[\n  #align(center, image("/figures/{fn}", width: {w}cm))\n]')
        return "\n".join(lines)
    rows = tab.get("rows", [])
    ncols = tab.get("ncols", 0)
    if not rows or ncols == 0:
        lines.append(f'#block(width: 100%)[（表 {num} 数据缺失）]')
        return "\n".join(lines)
    nrows = len(rows)
    # header rows
    header_rows = 0
    for ri, row in enumerate(rows[:4]):
        nonempty = [c for c in row if c["text"].strip()]
        full_span = len(row) == 1 and row[0].get("colspan", 1) >= ncols
        if ri > 0 and full_span:
            break
        if nonempty and all(c.get("header") for c in nonempty):
            header_rows += 1
        else:
            break
    # occupancy & column lengths (based on translated text where available)
    occ = [[False] * ncols for _ in range(nrows)]
    sumlen = [4.0] * ncols
    cnt = [1] * ncols
    maxlen = [4] * ncols
    maxword = [3] * ncols
    for ri, row in enumerate(rows):
        ci = 0
        for cj, cell in enumerate(row):
            while ci < ncols and occ[ri][ci]:
                ci += 1
            if ci >= ncols:
                break
            cs = max(1, cell.get("colspan", 1))
            rs = max(1, cell.get("rowspan", 1))
            cs = min(cs, ncols - ci)
            for dr in range(rs):
                for dc in range(cs):
                    if ri + dr < nrows and ci + dc < ncols:
                        occ[ri + dr][ci + dc] = True
            key = f"{cpref}.tab{num}.r{ri}.c{cj}"
            tt = get_tr(trans, key, cell["text"])
            pure = re.sub(r"⟦t\d+⟧", "", tt)
            tl = len(pure)
            if "⟦t" in tt:
                tl += 3
            lw = max((len(w) for w in re.findall(r"[A-Za-z0-9À-ÿ]+", pure)), default=2)
            for dc in range(cs):
                sumlen[ci + dc] += tl / cs
                cnt[ci + dc] += 1
                maxlen[ci + dc] = max(maxlen[ci + dc], int(tl / cs))
                maxword[ci + dc] = max(maxword[ci + dc], lw)
            ci += cs
    weights = []
    for c in range(ncols):
        avg = sumlen[c] / cnt[c]
        base = (0.6 * avg + 0.4 * maxlen[c]) ** 0.8 + 1.8
        wgt = max(3.2, min(24.0, base), maxword[c] * 1.0 + 2.0)
        wgt = min(wgt, 28.0)
        weights.append(round(wgt, 2))
    cols_spec = "(" + ", ".join(f"{w}fr" for w in weights) + ")"
    ncols_eff = ncols
    if ncols_eff >= 9:
        fsize = 6.9
        inset = 2.2
    elif ncols_eff == 8:
        fsize = 7.2
        inset = 2.4
    elif ncols_eff == 7:
        fsize = 7.6
        inset = 2.7
    elif ncols_eff == 6:
        fsize = 8.0
        inset = 3.0
    else:
        fsize = 8.4
        inset = 3.4

    def cell_code(ri, cell):
        uid = f"{cpref}.tab{num}.r{ri}.c{cell['_ci']}"
        pass

    # build cells with unique index: easier redo using enumerate on original row
    cells_by_row = {}
    occ = [[False] * ncols for _ in range(nrows)]
    for ri, row in enumerate(rows):
        ci = 0
        outrow = []
        for cj, cell in enumerate(row):
            while ci < ncols and occ[ri][ci]:
                ci += 1
            if ci >= ncols:
                break
            cs = max(1, cell.get("colspan", 1))
            rs = max(1, cell.get("rowspan", 1))
            cs = min(cs, ncols - ci)
            for dr in range(rs):
                for dc in range(cs):
                    if ri + dr < nrows and ci + dc < ncols:
                        occ[ri + dr][ci + dc] = True
            key = f"{cpref}.tab{num}.r{ri}.c{cj}"
            txt = get_tr(trans, key, cell["text"])
            content = render_inline(txt, tokens, trans, cpref, {})
            is_header = cell.get("header")
            if is_header and content.strip():
                content = "#align(center)[#strong[" + content + "]]"
            attrs = []
            if cs > 1:
                attrs.append(f"colspan: {cs}")
            if rs > 1:
                attrs.append(f"rowspan: {rs}")
            if is_header:
                attrs.append("fill: luma(236)")
            if attrs:
                code = "table.cell(" + ", ".join(attrs) + ")[" + content + "]"
            else:
                code = "[" + content + "]"
            outrow.append(code)
            ci += cs
        cells_by_row[ri] = outrow

    table_cells = []
    if header_rows > 0:
        hcells = []
        for ri in range(header_rows):
            hcells.extend(cells_by_row.get(ri, []))
        table_cells.append("table.header(" + ", ".join(hcells) + ")")
        for ri in range(header_rows, nrows):
            table_cells.extend(cells_by_row.get(ri, []))
    else:
        for ri in range(nrows):
            table_cells.extend(cells_by_row.get(ri, []))
    table_src = (
        f"#table(\n  columns: {cols_spec},\n  stroke: 0.45pt + luma(170),\n"
        f"  inset: (x: {inset}pt, y: {round(inset*0.78,1)}pt),\n  align: left + top,\n  "
        + ",\n  ".join(table_cells) + "\n)"
    )
    lines.append("#block(width: 100%, breakable: true, above: 0.15em, below: 0.35em)[")
    lines.append(f"  #set text(size: {fsize}pt)")
    lines.append("  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)")
    lines.append(table_src)
    lines.append("]")
    for ni, note in enumerate(tab.get("notes", [])):
        nkey = f"{cpref}.tab{num}.n{ni}"
        nt = get_tr(trans, nkey, note)
        nr = render_inline(nt, tokens, trans, cpref, {})
        if nr.strip():
            lines.append(f"#tabnote[{nr}]")
    return "\n".join(lines)

# ---------- chapter rendering ----------
def render_chapter(i, d, trans, aff_map, fn_trans_unused=None):
    c = f"c{i:02d}"
    tokens = d["tokens"]
    fn_orig = {str(x["n"]): x["text"] for x in d.get("footnotes", [])}
    title_zh = get_tr(trans, f"{c}.title", d["title"])
    out = []
    out.append('#import "../template.typ": *')
    out.append("")
    out.append(f"= 第 {i} 章　{title_zh}")
    authors = ", ".join(d.get("authors", []))
    affs = []
    for a in d.get("affiliations", []):
        uid = aff_map.get(a)
        affs.append(trans.get(uid, a) if uid else a)
    kws = [get_tr(trans, f"{c}.kw.{k}", kw) for k, kw in enumerate(d.get("keywords", []))]
    # escape content for chapmeta: authors/affs/kws may have typst special chars
    def meta(s):
        return esc(s)
    out.append("#chapmeta([" + meta(authors) + "], [" + "；".join(meta(x) for x in affs) + "], [" + "；".join(meta(x) for x in kws) + "])")
    out.append("")
    eq_idx = 0
    for b in d["blocks"]:
        typ = b["type"]
        bid = b["id"]
        if typ == "heading":
            lvl = b["level"]
            key = f"{c}.{bid}.h"
            zh = get_tr(trans, key, b["text"])
            hashes = {2: "==", 3: "===", 4: "===="}.get(lvl, "==")
            num = b.get("num", "")
            txt = (num + " " if num else "") + zh
            out.append("")
            out.append(f"{hashes} {txt}")
        elif typ == "para":
            key = f"{c}.{bid}"
            zh = get_tr(trans, key, b["text"])
            out.append("")
            out.append(render_inline(zh, tokens, trans, c, fn_orig))
        elif typ == "list":
            marker = "+" if b.get("ordered") else "-"
            out.append("")
            for ii, item in enumerate(b["items"]):
                parts = []
                for pi, ptxt in enumerate(item):
                    key = f"{c}.{bid}.i{ii}.p{pi}"
                    zh = get_tr(trans, key, ptxt)
                    parts.append(render_inline(zh, tokens, trans, c, fn_orig))
                out.append(f"{marker} " + " \\ ".join(parts))
        elif typ == "figure":
            key = f"{c}.{bid}.cap"
            cap = render_inline(get_tr(trans, key, b["caption"]), tokens, trans, c, fn_orig)
            num = b["num"]
            out.append("")
            if num in CETZ_FIGS and b["images"]:
                out.append(f'#figcetz("{num}", [{cap}], {CETZ_FIGS[num]}())')
            else:
                fn = b["images"][0] if b.get("images") else None
                if fn:
                    w = img_width_cm(os.path.join(FIGDIR, fn), max_w=16.2, max_h=11.5)
                    out.append(f'#figimg("{num}", [{cap}], "/figures/{fn}", width: {w}cm)')
        elif typ == "equation":
            num = b.get("num", "")
            out.append("")
            if num == "11.1":
                out.append('#eqn("11.1")[#eq111-quinone()]')
                eq_idx += 1
            elif num == "11.2":
                out.append('#eqn("11.2")[#eq112-viologen()]')
                eq_idx += 1
            else:
                code = EQ_TYPST.get((i, eq_idx))
                if code is None:
                    # fallback from latex simple
                    code = '"' + (b.get("latex") or "").replace('"', "") + '"'
                if num:
                    out.append(f'#eqn("{num}")[$ {code} $]')
                else:
                    out.append(f'#diseq[$ {code} $]')
                eq_idx += 1
        elif typ == "table":
            num = b["num"]
            tab = d["tables"].get(num)
            if tab:
                out.append("")
                out.append(render_table(num, tab, tokens, trans, c))
            if b.get("caption"):
                pass
        elif typ == "inlinefigure":
            fn = b.get("image")
            if fn:
                w = img_width_cm(os.path.join(FIGDIR, fn), max_w=14.0, max_h=10.0)
                out.append(f'#align(center, image("/figures/{fn}", width: {w}cm))')
    # references
    refs = d.get("references", [])
    if refs:
        out.append("")
        out.append("== 参考文献")
        out.append("")
        for r in refs:
            txt = esc_ref(r["text"])
            out.append(f'#refitem({r["n"]}, [{txt}])')
    out.append("")
    return "\n".join(out)

# ---------- front matter ----------
def render_front(front, trans, aff_map):
    tokens = front.get("tokens", {})
    fn_orig = {"1": "https://www.storiesproject.eu/", "2": "https://www.eera-energystorage.eu/"}
    out = ['#import "../template.typ": *', ""]
    # foreword
    out.append("= " + esc(get_tr(trans, "f.foreword.title", front["foreword"]["title"])))
    for k, p in enumerate(front["foreword"]["paras"]):
        zh = get_tr(trans, f"f.foreword.p{k}", p)
        out.append("")
        out.append(render_inline(zh, tokens, trans, "f", fn_orig))
    out.append("")
    out.append("#align(right)[")
    for s in front["foreword"]["signers"]:
        out.append("  " + esc(s) + " \\")
    out.append("]")
    # overview
    out.append("")
    out.append("= " + esc(get_tr(trans, "f.overview.title", front["overview"]["title"])))
    for k, p in enumerate(front["overview"]["paras"]):
        zh = get_tr(trans, f"f.overview.p{k}", p)
        out.append("")
        out.append(render_inline(zh, tokens, trans, "f", fn_orig))
    # acknowledgments
    out.append("")
    out.append("= " + esc(get_tr(trans, "f.ack.title", front["acknowledgments"]["title"])))
    for k, p in enumerate(front["acknowledgments"]["paras"]):
        if p.strip().startswith("http"):
            continue
        zh = get_tr(trans, f"f.ack.p{k}", p)
        out.append("")
        out.append(render_inline(zh, tokens, trans, "f", fn_orig))
    # contributors
    out.append("")
    out.append("= 撰稿人")
    out.append("")
    for c in front["contributors"]:
        affs = []
        for a in c.get("affiliations", []):
            uid = aff_map.get(a)
            affs.append(trans.get(uid, a) if uid else a)
        out.append(f'#contribitem([{esc(c["name"])}], [{"; ".join(esc(x) for x in affs)}])')
    out.append("")
    return "\n".join(out)

def render_part(part, trans):
    tokens = {}
    idx = part["idx"]
    out = ['#import "../template.typ": *', ""]
    label = {"1": "第 I 部分", "2": "第 II 部分", "3": "第 III 部分", "4": "第 IV 部分", "5": "第 V 部分", "6": "第 VI 部分"}.get(str(idx), part["label"])
    title = get_tr(trans, f"f.part{idx}.title", part["title"])
    out.append(f"= {label}　{title}")
    out.append("")
    out.append("== 前言")
    for k, p in enumerate(part["paras"]):
        zh = get_tr(trans, f"f.part{idx}.p{k}", p)
        out.append("")
        out.append(render_inline(zh, {}, trans, "f", {}))
    out.append("")
    return "\n".join(out)

def render_index(front, trans):
    out = ['#import "../template.typ": *', ""]
    out.append("= 索引（原书页码）")
    out.append("")
    out.append('#block(width: 100%)[\n  #set par(first-line-indent: 0em, justify: false, leading: 0.62em)\n  #text(size: 8.8pt, fill: luma(70))[说明：本索引条目按原书字母顺序排列；括号内为原书英文术语，其后页码为英文原书页码。]\n]')
    out.append("")
    for li, letter in enumerate(front["index"]):
        out.append(f'#idxletter("{letter["letter"]}")')
        for ei, e in enumerate(letter["entries"]):
            zh = get_tr(trans, f"f.index.{li}.{ei}", e["term"])
            out.append(f'#idxentry({typlist_str(zh)}, {typlist_str(e["term"])}, {typlist_str(e["pages"])})')
        out.append("")
    return "\n".join(out)

def main():
    trans = load_translations()
    units = json.load(open(os.path.join(EX, "units.json"), encoding="utf-8"))
    aff_map = units.get("aff_map", {})
    front = json.load(open(os.path.join(EX, "front.json"), encoding="utf-8"))
    open(os.path.join(CHDIR, "front.typ"), "w", encoding="utf-8").write(render_front(front, trans, aff_map))
    for part in front["parts"]:
        open(os.path.join(CHDIR, f"part{part['idx']}.typ"), "w", encoding="utf-8").write(render_part(part, trans))
    for i in range(1, 19):
        d = json.load(open(os.path.join(EX, f"ch{i:02d}.json"), encoding="utf-8"))
        src = render_chapter(i, d, trans, aff_map)
        open(os.path.join(CHDIR, f"ch{i:02d}.typ"), "w", encoding="utf-8").write(src)
    open(os.path.join(CHDIR, "index.typ"), "w", encoding="utf-8").write(render_index(front, trans))
    # report
    missing = sum(1 for u in units["units"] if re.search(r"[A-Za-z]", re.sub(r"⟦t\d+⟧", "", u["text"])) and u["id"] not in trans)
    print(f"rendered chapters; translations={len(trans)} units; missing(non-trivial)≈{missing}")

if __name__ == "__main__":
    main()
