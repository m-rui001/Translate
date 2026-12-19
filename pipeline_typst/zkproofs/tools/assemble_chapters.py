"""Assemble translated chunks into pipeline_typst/zkproofs/chNN.typ."""
import os, re, json, glob

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
TR = os.path.join(ROOT, "work", "typst", "zkproofs", "translated")
OUT = os.path.join(ROOT, "pipeline_typst", "zkproofs")
FIG = os.path.join(OUT, "figures")
manifest = json.load(open(os.path.join(FIG, "manifest.json"), encoding="utf-8"))
FIGPAGE = {k[3:]: v["page"] for k, v in manifest.items()}
TABLES = {"4.1": 39, "4.2": 43, "4.3": 51, "4.4": 59, "4.5": 72,
          "9.1": 140, "9.2": 142, "16.1": 261, "17.1": 269, "17.2": 273}

TITLES = {
    1: ("引言", "Introduction"),
    2: ("随机性的力量：指纹识别与 Freivalds 算法", "The Power of Randomness: Fingerprinting and Freivalds' Algorithm"),
    3: ("定义与技术预备", "Definitions and Technical Preliminaries"),
    4: ("交互式证明", "Interactive Proofs"),
    5: ("通过 Fiat–Shamir 的公开可验证非交互式论证", "Publicly Verifiable, Non-interactive Arguments via Fiat-Shamir"),
    6: ("前端：把计算机程序转化为电路", "Front Ends: Turning Computer Programs Into Circuits"),
    7: ("从交互式证明出发的第一个电路可满足性简洁论证", "A First Succinct Argument for Circuit Satisfiability, from Interactive Proofs"),
    8: ("MIP 与简洁论证", "MIPs and Succinct Arguments"),
    9: ("PCP 与简洁论证", "PCPs and Succinct Arguments"),
    10: ("交互式预言机证明", "Interactive Oracle Proofs"),
    11: ("零知识证明与论证", "Zero-Knowledge Proofs and Arguments"),
    12: ("基于离散对数困难性的 Σ-协议与承诺", "Σ-Protocols and Commitments from Hardness of Discrete Logarithm"),
    13: ("通过承诺并证明与掩蔽多项式实现零知识", "Zero-Knowledge via Commit-And-Prove and Masking Polynomials"),
    14: ("基于离散对数困难性的多项式承诺", "Polynomial Commitments from Hardness of Discrete Logarithm"),
    15: ("基于配对的多项式承诺", "Polynomial Commitments from Pairings"),
    16: ("多项式承诺总结", "Wrap-Up of Polynomial Commitments"),
    17: ("线性 PCP 与简洁论证", "Linear PCPs and Succinct Arguments"),
    18: ("SNARK 组合与递归", "SNARK Composition and Recursion"),
    19: ("实用论证鸟瞰", "Bird's Eye View of Practical Arguments"),
}

def read_bracket(s, start):
    """s[start] == '['; return content inside matching brackets and end index."""
    depth = 0
    i = start
    while i < len(s):
        c = s[i]
        if c == '[':
            depth += 1
        elif c == ']':
            depth -= 1
            if depth == 0:
                return s[start + 1:i], i + 1
        i += 1
    return s[start + 1:], len(s)

def replace_figs(text, pages):
    out = []
    i = 0
    seen = set()
    pat = "#figure-placeholder["
    while True:
        j = text.find(pat, i)
        if j < 0:
            out.append(text[i:])
            break
        out.append(text[i:j])
        k = j + len(pat) - 1
        labelbody, e = read_bracket(text, k)
        m = re.search(r"(图|表)\s*([0-9]+\.[0-9]+)", labelbody)
        label = m.group(2) if m else ""
        typ = m.group(1) if m else ""
        # find following figcaption (skip whitespace/newlines only)
        rest = text[e:]
        cap = None
        cm = re.match(r"\s*#figcaption\[", rest)
        if cm:
            b0 = e + cm.end() - 1
            cap, e2 = read_bracket(text, b0)
            e = e2
        if typ == "图" and label in FIGPAGE:
            fp = FIGPAGE[label]
            if pages and not (pages[0] <= fp <= pages[1]):
                # spurious placeholder for a figure on another page
                i = e
                continue
            if label in seen:
                i = e
                continue
            seen.add(label)
            capt = cap.strip() if cap else f"图 {label}"
            if not re.match(rf"^图\s*{re.escape(label)}", capt):
                capt = f"图 {label}：" + capt
            width = "92%" if label in ("fig4.13", "fig3.3", "fig4.5", "fig8.1", "fig14.1", "fig7.1", "fig1.1") else "80%"
            out.append(f'#zfig("figures/fig{label}.png", [{capt}], width: {width})')
        elif typ == "表":
            if label in TABLES and pages and not (pages[0] <= TABLES[label] <= pages[1]):
                i = e
                continue
            capt = cap.strip() if cap else f"表 {label}"
            if not re.match(rf"^表\s*{re.escape(label)}", capt):
                capt = f"表 {label}：" + capt
            out.append(f"#ztabcap[{capt}]")
        else:
            if cap:
                out.append(f"#ztabcap[{cap.strip()}]")
            else:
                out.append(f"#figure-placeholder[{labelbody}]")
        i = e
    return "".join(out)

MATH_BUILTINS = set("""
alpha beta gamma delta epsilon varepsilon zeta eta theta vartheta iota kappa lambda mu nu xi pi varpi rho varrho sigma varsigma tau upsilon phi varphi chi psi omega
Gamma Delta Theta Lambda Xi Pi Sigma Upsilon Phi Psi Omega
sum product integral int lim max min sup inf log ln exp sin cos tan cot sec csc arcsin arccos arctan sinh cosh tanh
mod gcd lcm det dim ker rank tr span sol arg
in notin ni subset supset subseteq supseteq union sect emptyset forall exists exists.not
to arrow mapsto implies iff gt lt ge le ne neq approx equiv prop sim simeq cong
times dot plus minus div ast star circ bullet oplus otimes
dots ell cdots ldots vdots ddots
tilde widetilde hat widehat bar overline underline vec overbrace underbrace angle space circle square triangle
cal bb frak bbb bold italic upright text mathrm mathcal mathbf style
sqrt frac binom cases mat vec attach scripts limits op class display inline
over under numerator denominator
and or not if else for all exists
lt gt le ge
quad qquad thin med thick comma semi colon
""".split())

MATH_SPECIAL = {
    "feA": "tilde(f)_A", "feB": "tilde(f)_B", "feC": "tilde(f)_C",
    "xbar": "overline(x)", "arrowmap": "arrow.r",
    "mathcal": "cal", "mathrm": "upright", "lceil": "ceil", "rceil": "floor",
    "subseteq": "subset.eq", "supseteq": "supset.eq", "notin": "in.not",
    "neq": "!=", "le": "<=", "ge": ">=", "lt": "<", "gt": ">",
    "setminus": "without", "varnothing": "emptyset", "lVert": "||", "rVert": "||",
    "widetilde": "tilde", "widehat": "hat", "varphi": "phi.alt", "varepsilon": "epsilon.alt", "vartheta": "theta.alt",
    "varpi": "pi.alt", "varrho": "rho.alt", "varsigma": "sigma.alt",
}
MATH_UPRIGHT_ABBR = {"IP", "MIP", "PCP", "IOP", "SNARK", "SNARKs", "LDE", "PSPACE", "NEXP",
                     "R1CS", "GKR", "SAT", "VC", "NP", "NC", "OR", "AND", "NOT", "EQUAL",
                     "YES", "NO", "MLE", "RAM", "ZK", "AM", "coNP", "PCPs", "IOPs", "MIPs", "IPs"}
MATH_UPRIGHT_WORDS = {"poly", "polylog", "Pr", "View", "deg", "row", "col", "val", "out", "eval", "num", "den", "add", "mult", "Com", "Gen", "KeyGen", "Verify", "Commit", "Open", "Prove", "Eval", "Setup", "pk", "vk", "ck", "SRS", "CRS"}

def fix_math_segment(seg):
    # mask quoted strings and embedded typst code
    masks = []
    def mask(m):
        masks.append(m.group(0))
        return f"\uE000{len(masks)-1}\uE001"
    seg = re.sub(r'"[^"]*"', mask, seg)
    seg = re.sub(r'#\w*(?:\([^)]*\))?', mask, seg)
    seg = re.sub(r'\.[A-Za-z]+', mask, seg)
    seg = re.sub(r'[\u4e00-\u9fff]+', lambda m: ' "' + m.group(0) + '" ', seg)
    def repl(m):
        w = m.group(0)
        if w in MATH_SPECIAL:
            return MATH_SPECIAL[w]
        if w in MATH_BUILTINS:
            return w
        if w in MATH_UPRIGHT_WORDS or w in MATH_UPRIGHT_ABBR:
            return f'upright("{w}")'
        if len(w) == 1:
            return w
        return " ".join(w)
    seg = re.sub(r"[A-Za-z][A-Za-z0-9]*", repl, seg)
    for idx, val in enumerate(masks):
        seg = seg.replace(f"\uE000{idx}\uE001", val)
    return seg

def fix_math_with_fractions(seg):
    return fix_math_segment(seg)

def fix_all_math(text):
    parts = re.split(r"(?<!\\)\$", text)
    for i in range(1, len(parts), 2):
        parts[i] = fix_math_segment(parts[i])
    return "$".join(parts)


def escape_text_arrows(text):
    out_lines = []
    in_raw = False
    for ln in text.splitlines(keepends=True):
        if ln.strip().startswith("```"):
            in_raw = not in_raw
            out_lines.append(ln)
            continue
        if in_raw:
            out_lines.append(ln)
            continue
        parts = re.split(r'(?<!\\)\$', ln)
        for i in range(0, len(parts), 2):
            parts[i] = parts[i].replace("<-", "\\<-")
            parts[i] = re.sub(r'(?<![\\\w])<(?![A-Za-z=/])', r'\\<', parts[i])
        out_lines.append("$".join(parts))
    return "".join(out_lines)


def repair_fences(text):
    lines = text.splitlines()
    out = []
    in_raw = False
    for ln in lines:
        st = ln.strip()
        if st.startswith("```"):
            in_raw = not in_raw
            out.append(ln)
            continue
        if not in_raw and re.match(r"^(Protocol|Algorithm|协议|算法)\s+\d+", st) and not st.startswith("="):
            out.append("```text")
            out.append(ln)
            in_raw = True
            continue
        out.append(ln)
    if in_raw:
        out.append("```")
    return "\n".join(out)

def clean_chunk(text, ch, pages, first):
    # normalize line endings
    text = text.replace("\r\n", "\n")
    # convert markdown-style headings emitted by the model into Typst headings
    text = re.sub(r"(?m)^(#{1,4})\s+", lambda m: "=" * (len(m.group(1)) + 1) + " ", text)
    text = re.sub(rf"(?m)^\s*=+\s*第\s*{ch}\s*章(?:\s+[^\n]*)?$", "", text)
    text = re.sub(r"(?m)^\s*=+\s*PDF PAGE\s+\d+\s*=+\s*$", "", text)
    text = re.sub(r"(?m)^(=+)\s+(\d+(?:\.\d+)*)\s+(.*)$", lambda m: "=" * (m.group(2).count(".") + 1) + " " + m.group(2) + " " + m.group(3), text)
    if first:
        title = re.escape(TITLES[ch][0])
        lines = [ln for ln in text.splitlines()
                 if not re.fullmatch(rf"\s*=*\s*{title}\s*", ln)]
        text = "\n".join(lines)
        text = text.lstrip("\n")
    text = replace_figs(text, pages)
    text = text.replace("\\/", "/")
    text = text.replace("arrow.op", "arrow.r")
    text = text.replace("tilde.add", 'tilde("add")').replace("tilde.mult", 'tilde("mult")')
    text = text.replace("circle.small", "dot")
    text = text.replace("angle.l", "chevron.l").replace("angle.r", "chevron.r")
    text = text.replace("#space.nobreak.", ".")
    text = text.replace("dot.circle", "circle.stroked.small").replace("circle.times", "circle.stroked.small").replace("circle.op", "circle.stroked.small")
    text = escape_text_arrows(text)
    text = re.sub(r"\*\*([^*\n]+)\*\*", r"*\1*", text)
    # convert leftover LaTeX-style math commands to Typst
    text = re.sub(r'\\(cal|bb|frak|text|mathcal|mathrm)\{([^{}]*)\}', r'\1(\2)', text)
    text = re.sub(r'\\([A-Za-z]+)', r'\1', text)
    # Typst math text(...) requires string; convert multi-letter names to upright strings
    text = re.sub(r'\btext\(([A-Za-z][A-Za-z0-9]*)\)', r'upright("\1")', text)
    text = re.sub(r'#(SAT|P)\b', r'\\#\1', text)
    text = fix_all_math(text)
    text = repair_fences(text)
    # drop stray figure-text artifact
    text = re.sub(r"(?m)^\$#text\(\d+\).*\$[ \t]*\n?", "", text)
    # remove empty headings / stray page markers
    text = re.sub(r"\n{3,}", "\n\n", text)
    return text.strip() + "\n"

def assemble(ch, write=True):
    d = os.path.join(TR, f"ch{ch:02d}")
    files = sorted(glob.glob(os.path.join(d, "ch%02d_p*.typ" % ch)))
    if not files:
        return None
    zt, en = TITLES[ch]
    parts = [f'// 第 {ch} 章 {zt}\n#import "template.typ": *\n\n#pagebreak(weak: true)\n\n= 第 {ch} 章 {zt}\n']
    for n, f in enumerate(files):
        bn = os.path.basename(f)
        m = re.search(r"p(\d+)-(\d+)\.typ", bn)
        pages = (int(m.group(1)), int(m.group(2))) if m else None
        t = open(f, encoding="utf-8").read()
        parts.append(clean_chunk(t, ch, pages, n == 0))
    full = "\n".join(parts)
    if write:
        open(os.path.join(OUT, f"ch{ch:02d}.typ"), "w", encoding="utf-8").write(full)
    return full

if __name__ == "__main__":
    import sys
    chs = [int(x) for x in sys.argv[1:]] or list(range(1, 20))
    for ch in chs:
        r = assemble(ch)
        print(ch, len(r) if r else "MISSING")
