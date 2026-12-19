# -*- coding: utf-8 -*-
"""Assemble translated segments into chapter Typst files, inserting figures/tables/references."""
import os, re, json

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "plastonconcept", "raw")
TR = os.path.join(ROOT, "work", "typst", "plastonconcept", "translated")
PROJ = os.path.join(ROOT, "pipeline_typst", "plastonconcept")
CHDIR = os.path.join(PROJ, "chapters")
os.makedirs(CHDIR, exist_ok=True)

pages_clean = json.load(open(os.path.join(RAW, "pages_clean.json"), encoding="utf-8"))
segs_all = json.load(open(os.path.join(RAW, "segments.json"), encoding="utf-8"))
meta_all = json.load(open(os.path.join(RAW, "segments_meta.json"), encoding="utf-8"))
figs_meta = json.load(open(os.path.join(RAW, "figures.json"), encoding="utf-8"))
refs_all = json.load(open(os.path.join(RAW, "refs.json"), encoding="utf-8"))
caps_zh = {}
capdir = os.path.join(TR, "captions")
for fn in os.listdir(capdir):
    if fn.endswith(".txt"):
        num = fn[4:-4].replace("_", ".")
        caps_zh[num] = open(os.path.join(capdir, fn), encoding="utf-8").read().strip()

fig_by_num = {f["num"]: f for f in figs_meta}

CETZ = {"1.1": "fig11-banana", "1.6": "fig16-instability", "6.5": "fig65-plaston", "6.6": "fig66-plastons"}

def fix_latex(s):
    s = s.replace("\\/", "/")
    # common LaTeX commands -> Typst math
    greek = ["alpha","beta","gamma","delta","epsilon","varepsilon","zeta","eta","theta","vartheta","kappa","lambda","mu","nu","xi","pi","rho","sigma","tau","phi","varphi","chi","psi","omega","Gamma","Delta","Theta","Lambda","Xi","Pi","Sigma","Phi","Psi","Omega"]
    for g in greek:
        s = re.sub(r'\\' + g + r'(?![A-Za-z])', g, s)
    syms = {
        "times":"times","cdot":"dot","pm":"plus.minus","mp":"minus.plus","approx":"approx","sim":"tilde",
        "leq":"<=","le":"<=","geq":">=","ge":">=","neq":"!=","ne":"!=","to":"->","rightarrow":"->",
        "leftarrow":"<-","infty":"infinity","partial":"partial","nabla":"nabla","sum":"sum","prod":"product",
        "int":"integral","sqrt":"sqrt","circ":"degree","deg":"degree","prime":"prime","angle":"angle",
        "langle":"chevron.l","rangle":"chevron.r","lvert":"|","rvert":"|","mid":"|","cdotp":"dot",
    }
    for k, v in sorted(syms.items(), key=lambda z: -len(z[0])):
        s = re.sub(r'\\' + k + r'(?![A-Za-z])', v, s)
    # \frac{a}{b} -> (a)/(b) (simple one-level, repeat)
    for _ in range(3):
        s = re.sub(r'\\frac\{([^{}]+)\}\{([^{}]+)\}', r'(\1)/(\2)', s)
    s = re.sub(r'\\text\{([^{}]*)\}', r'"\1"', s)
    s = re.sub(r'\\mathrm\{([^{}]*)\}', r'"\1"', s)
    s = re.sub(r'\\mathbf\{([^{}]*)\}', r'bold(\1)', s)
    s = s.replace('\\left', '').replace('\\right', '')
    s = re.sub(r'\\[,;:!]', ' ', s)
    s = s.replace('\\%', '%')
    s = s.replace('times.s', 'times.o').replace('dot.s', 'dot.o')
    s = s.replace('E* = 200 GPa、Ri = 230 nm', '$E^* = 200 "GPa"$、$R_i = 230 "nm"$')
    s = s.replace('angle.l', 'chevron.l').replace('angle.r', 'chevron.r').replace('lvert', '|').replace('rvert', '|')
    # remaining \xxx -> drop backslash
    s = re.sub(r'\\([A-Za-z]+)', r'\1', s)
    # unit outside math followed by ^... math, e.g. m$^-2$ -> $"m"^(-2)$
    s = re.sub(r'(?<![A-Za-z])(m|cm|mm|nm|µm|s|K|GPa|MPa|eV|Å)\$\^([^$]+)\$', lambda m: f'$"{m.group(1)}"^{m.group(2)}$', s)
    s = re.sub(r'(#eqn\("[^"]+"\)\[\$[^$]*\$\])\[\$[^$]*\$\]', r'\1', s)
    # equation written before its #eqn call
    s = re.sub(r'\$([^$\n]+)\$\s*[。.;]?\s*#eqn\("([^"]+)"\)(?:\[\$[^$]*\$\])?', lambda m: '#eqn("' + m.group(2) + '")[$' + m.group(1) + '$]', s)
    # math: crystallographic angle brackets written as 'angle ... angle/rangle'
    segs = s.split('$')
    for k in range(1, len(segs), 2):
        seg = segs[k]
        seg = re.sub(r'\b(Sigma|Gamma|Delta|Omega|Theta|Lambda|Pi|Phi|Psi)(\d+)', r'\1 \2', seg)
        seg = seg.replace('*/', '* /')
        seg = re.sub(r'(?<![A-Za-z])dots(?![A-Za-z])', '...', seg)
        seg = seg.replace('varepsilon', 'epsilon.alt').replace('varphi', 'phi.alt').replace('vartheta', 'theta.alt').replace('varrho', 'rho.alt').replace('varsigma', 'sigma.alt')
        seg = re.sub(r'([A-Z][a-z]*)bar\{(\d)\}', lambda m: '"' + m.group(1) + '"bar(' + m.group(2) + ')', seg)
        known = set('gamma alpha beta delta epsilon varepsilon zeta eta theta kappa lambda mu nu xi pi rho sigma tau phi varphi chi psi omega Gamma Delta Theta Lambda Xi Pi Sigma Phi Psi Omega infinity max min bold cal frak upright sans serif mono'.split())
        seg = re.sub(r'_\{([^{}]*)\}', lambda m: '_' + (m.group(1) if len(m.group(1)) == 1 else '(' + m.group(1) + ')'), seg)
        seg = re.sub(r'\^\{([^{}]*)\}', lambda m: '^' + (m.group(1) if len(m.group(1)) == 1 else '(' + m.group(1) + ')'), seg)
        seg = re.sub(r'_([A-Za-z]{2,})', lambda m: '_' + m.group(1) if m.group(1) in known else '_"' + m.group(1) + '"', seg)
        seg = re.sub(r'_\(([A-Za-z]{2,})\)', lambda m: '_' + m.group(1) if m.group(1) in known else '_("' + m.group(1) + '")', seg)
        seg = re.sub(r'(?<![A-Za-z])angle\s+(.*?)\s+(?:angle|rangle)(?![A-Za-z])', r'chevron.l \1 chevron.r', seg)
        seg = re.sub(r'(?<![A-Za-z])rangle(?![A-Za-z])', 'chevron.r', seg)
        seg = re.sub(r'(?<![A-Za-z])langle(?![A-Za-z])', 'chevron.l', seg)
        # quote unknown multi-letter ASCII identifiers in math (chemical symbols, space groups, etc.)
        known_math = set('''bar hat tilde dot arrow arrow.b arrow.t vec accent underline overline abs norm sqrt binom mat cases lr stretch mid bold upright italic sans serif mono cal frak script wide space quad thin med thick none degree prime alpha beta gamma delta epsilon varepsilon zeta eta theta vartheta kappa lambda mu nu xi pi rho sigma tau phi varphi chi psi omega Gamma Delta Theta Lambda Xi Pi Sigma Phi Psi Omega infinity infty partial nabla sum product integral times dot plus minus eq approx equiv tilde arrow sqrt abs norm floor ceil round min max lim sup inf ln log exp sin cos tan cot sec csc sinh cosh tanh arcsin arccos arctan det dim ker deg gcd lcm mod and or not in subset supset union sect union.big sect.big plus.minus minus.plus lt gt le ge neq approx.eq prop tilde.eq tilde.neq prec succ preceq succeq ll gg subset.eq supset.eq parallel perp bot top without compose convolve star asterisk circle square triangle diamond otimes times.o dot.o dot.c dot.b times.b arrow.r arrow.l arrow.r.l arrow.r.double arrow.l.double harpoon.rt harpoon.lt mapsto to impliedby models therefore because forall exists exists.not neg and.not xor quad wide space thin med thick none'''.split())
        def quote_tok(m):
            tok = m.group(0)
            if '.' in tok: return tok
            if tok in known_math: return tok
            return '"' + tok + '"'
        # process only outside existing double-quoted strings
        parts_q = seg.split('"')
        for qi in range(0, len(parts_q), 2):
            parts_q[qi] = re.sub(r'(?<![A-Za-z])[A-Za-z][A-Za-z0-9.]*(?![A-Za-z])', quote_tok, parts_q[qi])
        seg = '"'.join(parts_q)
        segs[k] = seg
    # prose angle brackets outside math -> unicode angle brackets (avoid Typst label syntax)
    for k in range(0, len(segs), 2):
        segs[k] = re.sub(r'<([^<>\n]{1,42})>', lambda m: '⟨' + m.group(1) + '⟩', segs[k])
    s = '$'.join(segs)
    # markdown headings -> typst headings
    s = re.sub(r'(?m)^##\s+', '== ', s)
    s = re.sub(r'(?m)^###\s+', '=== ', s)
    s = re.sub(r'(?m)^#\s+', '== ', s)
    return s

def escape_typst(s):
    s = s.replace('\\', '\\\\')
    for ch in ['#', '$', '@', '*', '_', '<', '>', '[', ']', '~']:
        s = s.replace(ch, '\\' + ch)
    return s

def width_for(num):
    f = fig_by_num.get(num, {})
    w = f.get("w_pt", 280)
    pct = w / 331.0 * 95.0
    pct = max(32.0, min(96.0, pct))
    return f"{pct:.0f}%"

def fig_block(num):
    cap = fix_latex(caps_zh.get(num, ""))
    ff = fig_by_num.get(num, {})
    fn = ff.get("file", f"fig_{num.replace('.', '_')}.png")
    if num in CETZ:
        return f'#figcetz("{num}", [{cap}])[#{CETZ[num]}()]'
    return f'#figimg("{num}", [{cap}], "/figures/{fn}", width: {width_for(num)})'

def join_segments(ch):
    chs = f"ch{ch:02d}"
    segs = segs_all[str(ch)]
    metas = meta_all[str(ch)]
    parts = []
    for i in range(len(segs)):
        fn = os.path.join(TR, chs, f"s{i:03d}.typ")
        if not os.path.exists(fn):
            print(f"WARN missing segment {fn}")
            continue
        t = fix_latex(open(fn, encoding="utf-8").read().strip())
        t = re.sub(r'(?m)^=== PAGE \d+ ===\s*$', '', t).strip()
        if not t:
            continue
        if i == 0 or metas[i].get("new_para", True):
            parts.append("\n\n" + t if parts else t)
        else:
            # continuation of same paragraph
            if parts and t.startswith(("== ", "===")):
                parts.append("\n\n" + t)
            else:
                parts.append(t)
    body = "".join(parts)
    # normalize excessive blank lines
    body = re.sub(r'\n{3,}', '\n\n', body)
    return body

def insert_figures(ch, body):
    figs = [f for f in figs_meta if f["num"].startswith(f"{ch}.")]
    figs.sort(key=lambda f: tuple(int(x) for x in f["num"].split(".")))
    paras = body.split("\n\n")
    after = {}   # idx -> list of fig nums
    placed = set()
    for f in figs:
        num = f["num"]
        pat = re.compile(r'图\s*' + re.escape(num) + r'(?!\d)')
        found = -1
        for i, p in enumerate(paras):
            if pat.search(p):
                found = i
                break
        if found >= 0:
            after.setdefault(found, []).append(num)
            placed.add(num)
    # unplaced: insert before 参考文献 or at end
    out = []
    for i, p in enumerate(paras):
        out.append(p)
        if i in after:
            for num in after[i]:
                out.append(fig_block(num))
    body2 = "\n\n".join(out)
    unplaced = [f["num"] for f in figs if f["num"] not in placed]
    if unplaced:
        print(f"ch{ch}: {len(unplaced)} figures unplaced (appended at end): {unplaced}")
        blocks = "\n\n".join(fig_block(n) for n in unplaced)
        m = re.search(r'(?m)^== 参考文献', body2)
        if m:
            body2 = body2[:m.start()] + blocks + "\n\n" + body2[m.start():]
        else:
            body2 += "\n\n" + blocks
    return body2

# Manual tables: map ch -> list of (table_num, caption_zh, typst_table)
TABLES = json.load(open(os.path.join(PROJ, "tables.json"), encoding="utf-8")) if os.path.exists(os.path.join(PROJ, "tables.json")) else {}

def insert_tables(ch, body):
    tabs = TABLES.get(str(ch), [])
    for tab in tabs:
        num = tab["num"]; block = tab["block"].replace("\\/", "/")
        pat = re.compile(r'表\s*' + re.escape(num) + r'(?!\d)')
        paras = body.split("\n\n")
        idx = -1
        for i, p in enumerate(paras):
            if pat.search(p):
                idx = i; break
        if idx >= 0:
            paras.insert(idx + 1, block)
            body = "\n\n".join(paras)
        else:
            print(f"ch{ch}: table {num} anchor not found, appended before refs/end")
            m = re.search(r'(?m)^== 参考文献', body)
            if m:
                body = body[:m.start()] + block + "\n\n" + body[m.start():]
            else:
                body += "\n\n" + block
    return body

def refs_block(ch):
    arr = refs_all.get(str(ch), [])
    lines = ["== 参考文献", ""]
    for i, e in enumerate(arr, 1):
        lines.append(f"#refitem([{i}], [{escape_typst(e)}])")
        lines.append("")
    return "\n".join(lines).strip()

def assemble_ch(ch):
    cfg = pages_clean[str(ch)]["cfg"]
    body = join_segments(ch)
    body = insert_figures(ch, body)
    body = insert_tables(ch, body)
    refs = refs_block(ch)
    head = (f'#import "../template.typ": *\n'
            f'#import "../cetz_figs.typ": *\n\n'
            f'#pagebreak(weak: true)\n\n'
            f'#heading(level: 1, numbering: none)[第 {ch} 章　{cfg["title_zh"]}]\n\n'
            f'#align(center)[#text(size: 9.8pt, fill: luma(70))[{cfg["authors"]}]]\n\n'
            f'#v(0.45cm)\n\n')
    # refs heading level 2: keep
    content = head + body + "\n\n" + refs + "\n"
    out = os.path.join(CHDIR, f"ch{ch:02d}.typ")
    open(out, "w", encoding="utf-8").write(content)
    print(f"ch{ch}: wrote {out} ({len(content)} chars, refs={len(refs_all.get(str(ch), []))})")

if __name__ == "__main__":
    import sys
    chs = [int(x) for x in sys.argv[1].split(",")] if len(sys.argv) > 1 else list(range(1, 13))
    for ch in chs:
        assemble_ch(ch)
