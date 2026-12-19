# -*- coding: utf-8 -*-
"""Extract arXiv LaTeXML HTML into per-chapter structured markdown (with Typst math)."""
import re, json, subprocess, tempfile, os
from pathlib import Path
from bs4 import BeautifulSoup, NavigableString, Comment

ROOT = Path(__file__).resolve().parents[3]
RAW = ROOT / 'work/typst/mechinterp/raw'
OUT = ROOT / 'work/typst/mechinterp/extracted'
OUT.mkdir(parents=True, exist_ok=True)

soup = BeautifulSoup((RAW/'index.html').read_text(encoding='utf-8'), 'html.parser')

# ---------- collect all math alttexts ----------
math_nodes = soup.find_all('math')
math_latex = []
seen = {}
for m in math_nodes:
    alt = (m.get('alttext') or '').strip()
    if not alt:
        ann = m.find('annotation')
        alt = ann.get_text() if ann else ''
    alt = alt.strip()
    if alt and alt not in seen:
        seen[alt] = None
        math_latex.append(alt)

def clean_latex(tex):
    tex = tex.replace('\\displaystyle', '').strip()
    tex = tex.replace('\\mathbbm{1}', '\\mathbf{1}')
    tex = tex.replace('\\mathbbm', '\\mathbb')
    tex = tex.replace('\\lx@text@underline{', '\\underline{')
    tex = re.sub(r'\\texttt\{([^{}]*?)\\underline\{([^{}]*?)\}\}', r'\\texttt{\1\2}', tex)
    # subarray -> substack is not supported by pandoc? use smallmatrix-free simple form
    def fix_subarray(m):
        inner = m.group(1).replace('\\\\', '; ')
        return '\\substack{' + inner + '}'
    tex = re.sub(r'\\begin\{subarray\}\{[clr]\}(.*?)\\end\{subarray\}', fix_subarray, tex, flags=re.S)
    return tex.strip()

def clean_typst_math(s):
    # tidy pandoc artifacts
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[\(\]', '(', s)
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[\)\]', ')', s)
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[\[\]', '[', s)
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[\]\]', ']', s)
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[\\\|\]', '||', s)
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[\|\]', '|', s)
    s = re.sub(r'#scale\(x: \d+%, y: \d+%\)\[(.*?)\]', r'\1', s)
    s = re.sub(r'#h\(-?\d+(?:\.\d+)?em\)\s?', '', s)
    s = re.sub(r'#h\(2em\)', 'quad ', s)
    s = re.sub(r'\s+', ' ', s).strip()
    return s

# ---------- batch convert LaTeX -> Typst via pandoc ----------
def convert_batch(items):
    if not items: return {}
    with tempfile.TemporaryDirectory() as td:
        md = []
        for i, tex in enumerate(items):
            md.append(f'ZZMARK{i}ZZ\n')
            md.append('$$' + clean_latex(tex) + '$$\n')
        p = Path(td)/'in.md'
        p.write_text('\n'.join(md), encoding='utf-8')
        out = subprocess.run(['pandoc', str(p), '-f', 'markdown', '-t', 'typst'],
                             capture_output=True, text=True, encoding='utf-8')
        txt = out.stdout
        res = {}
        # split on markers; pandoc escapes underscores in markers as ZZMARK\_0ZZ
        parts = re.split(r'ZZMARK(?:\\_)?(\d+)ZZ', txt)
        # parts[0] preamble, then idx, math, idx, math...
        for j in range(1, len(parts)-1, 2):
            idx = int(parts[j])
            seg = parts[j+1].strip()
            # extract first $...$
            m = re.search(r'\$(.*?)\$', seg, re.S)
            if m:
                s = m.group(1).strip()
                s = s.replace('\\(', '(').replace('\\)', ')')
                s = s.replace('\\[', '[').replace('\\]', ']')
                s = clean_typst_math(s)
                res[clean_latex(items[idx])] = s
        return res

print('unique formulas', len(math_latex))
MATH = convert_batch(math_latex)
missing = [t for t in math_latex if t not in MATH]
print('converted', len(MATH), 'missing', len(missing))
if missing: print('missing sample:', missing[:5])

def tmath(tex):
    tex = clean_latex(tex or '')
    return MATH.get(tex, tex)

# ---------- inline renderer ----------
# Build id -> number maps
sec_num = {}
for h in soup.find_all(['h2','h3','h4','h5','h6']):
    pass
def anchor_token(href, text):
    if not href or not href.startswith('#'):
        return text
    a = href[1:]
    if a.startswith('bib'):
        return text
    if a.startswith('S') or a.startswith('A'):
        # figure
        m = re.match(r'^[SA]\d+\.F(\d+)(?:\.sf(\d+))?$', a)
        if m:
            n = m.group(1)
            return f'图{n}({chr(96+int(m.group(2)))})' if m.group(2) else f'图{n}'
        m = re.match(r'^S\d+\.T(\d+)$', a)
        if m:
            return f'表{m.group(1)}'
        m = re.match(r'^S\d+\.E(\d+)$', a)
        if m:
            return f'式({m.group(1)})'
        m = re.match(r'^[SA]\d+(?:\.SS(\d+))?(?:\.SSS(\d+))?', a)
        if m:
            if a.startswith('A'):
                base = a[1]
                parts = [base]
                if m.group(1): parts.append(m.group(1))
                return '附录' + '.'.join(parts)
            base = re.match(r'^S(\d+)', a).group(1)
            if m.group(1):
                return f'第{base}.{m.group(1)}节'
            return f'第{base}节'
    return text

def get_math_alt(m):
    alt = (m.get('alttext') or '').strip()
    if not alt:
        ann = m.find('annotation')
        alt = ann.get_text() if ann else ''
    return alt.strip()

SKIP = {'annotation','semantics'}

def render_inline(node, out):
    if isinstance(node, NavigableString):
        if isinstance(node, Comment): return
        s = str(node).replace('\xa0', ' ')
        out.append(s)
        return
    if not getattr(node, 'name', None):
        return
    name = node.name
    if name == 'math':
        alt = get_math_alt(node)
        out.append('$' + tmath(alt) + '$')
        return
    if name in SKIP:
        return
    if name == 'svg':
        fos = node.find_all('foreignobject')
        for fo in fos:
            render_children(fo, out)
        return
    if name == 'br':
        out.append(' ')
        return
    cls = node.get('class') or []
    if 'ltx_ERROR' in cls:
        # keep only if visible short token
        return
    if name == 'a':
        href = node.get('href') or ''
        inner = render_inline_str(node)
        if 'ltx_ref' in cls and href.startswith('#'):
            out.append(anchor_token(href, inner.strip()))
        else:
            out.append(inner)
        return
    if 'ltx_font_bold' in cls:
        inner = render_inline_str(node)
        if inner.strip():
            out.append('**' + inner.strip() + '**')
        return
    if 'ltx_font_italic' in cls:
        inner = render_inline_str(node)
        if inner.strip():
            out.append('*' + inner.strip() + '*')
        return
    if 'ltx_font_typewriter' in cls:
        inner = render_inline_str(node)
        if inner.strip():
            out.append('`' + inner.strip() + '`')
        return
    render_children(node, out)

def render_children(node, out):
    for c in list(node.children):
        render_inline(c, out)

def render_inline_str(node):
    out = []
    render_children(node, out)
    return ''.join(out)

def norm_ws(s):
    s = re.sub(r'[ \t\r\n]+', ' ', s)
    s = re.sub(r'\s+([.,;:!?，。；：！？])', r'\1', s)
    s = re.sub(r'\(\s+', '(', s)
    s = re.sub(r'\s+\)', ')', s)
    return s.strip()

def render_inline_clean(node):
    return norm_ws(render_inline_str(node))

# box color detection
def box_color(elem):
    svg = elem.find('svg')
    if not svg: return None
    if not (svg.find('foreignObject') or svg.find('foreignobject')):
        return None
    fills = [g.get('fill') for g in svg.find_all('g') if g.get('fill')]
    for f in fills:
        if f.upper() in ('#335C84','#4D9470','#B84D4D','#4D9494','#AE8433'):
            return f.upper()
    return None

BOX_NAMES = {'#335C84':'blue','#4D9470':'green','#B84D4D':'red','#4D9494':'teal','#AE8433':'orange'}

# ---------- table extraction ----------
def extract_table(tbl):
    rows = []
    for tr in tbl.find_all('tr'):
        cells = []
        for cell in tr.find_all(['th','td'], recursive=False):
            txt = norm_ws(render_inline_str(cell)).replace('|','\\|')
            cells.append(txt)
            cs = int(cell.get('colspan') or 1)
            for _ in range(cs-1):
                cells.append('')
        rows.append(cells)
    return rows

# ---------- section traversal ----------
def is_box(elem):
    svg = elem.find('svg')
    if not svg: return False
    if not svg.find('foreignobject'): return False
    fills = [g.get('fill') for g in svg.find_all('g') if g.get('fill')]
    return any(f.upper() in BOX_NAMES for f in fills)

def handle_box(d, lines):
    svg = d.find('svg')
    fos = svg.find_all('foreignobject')
    color = box_color(d) or '#335C84'
    if not fos:
        return
    title = render_inline_clean(fos[0])
    lines.append(f'\n[BOX-OPEN {BOX_NAMES.get(color,color)}] {title}')
    if len(fos) > 1:
        # structure lives in the second foreignobject
        cont = fos[1].find('span', class_='ltx_foreignobject_content') or fos[1]
        walk_any(cont, lines)
    else:
        # no separate content: title only
        pass
    lines.append('[/BOX]')

def handle_para(p, lines):
    # If this paragraph element actually wraps a box, handle box
    if is_box(p):
        handle_box(p, lines)
        return
    eqs = p.find_all(class_='ltx_equation')
    # If paragraph consists only of equations (nested), emit equations
    txt = render_inline_clean(p)
    if not txt:
        for e in eqs: handle_equation(e, lines)
        return
    # split paragraph around nested display equations if any and text is only equation wrappers?
    if eqs:
        # Check if outside-equation text is empty
        # simply emit equation blocks then paragraph without equation math? but avoid duplicates
        for e in eqs:
            handle_equation(e, lines)
        # remove equation subtrees before rendering text
        for e in eqs:
            if e.parent: pass
        # try render text without equation texts by temporary decompose is risky; just dedupe: only emit p if text-length beyond eqs
        return
    lines.append('[P] ' + txt)

def handle_equation(elem, lines):
    maths = elem.find_all('math')
    alts = []
    for m in maths:
        alt = clean_latex(get_math_alt(m))
        if alt and alt not in alts:
            alts.append(alt)
    if not alts:
        return
    cls = elem.get('class') or []
    converted = [tmath(a) for a in alts]
    converted = [c for c in converted if c and c.strip() not in ('', '\\')]
    if not converted:
        return
    if 'ltx_equationgroup' in cls or len(converted) > 1:
        ts = ' \\ '.join(converted)
    else:
        ts = converted[0]
    tag = elem.find(class_='ltx_tag_equation')
    tagn = tag.get_text(strip=True) if tag else ''
    lines.append(f'[EQ] {ts}' + (f'  % {tagn}' if tagn else ''))

def handle_figure(fig, lines):
    fid = fig.get('id') or ''
    cap = fig.find('figcaption')
    imgs = []
    for tag in fig.find_all(['img','object']):
        src = tag.get('data') or tag.get('src') or ''
        if 'static.arxiv' in src: continue
        if src.startswith('2611.08438v2/'):
            src = src.split('/',1)[1]
        if src not in imgs:
            imgs.append(src)
    subcaps = []
    for sf in fig.find_all('figure', recursive=True):
        if sf is fig: continue
        c = sf.find('figcaption')
        if c: subcaps.append(norm_ws(c.get_text(' ', strip=True)))
    cap_txt = render_inline_clean(cap) if cap else ''
    lines.append(f'\n[FIG {fid}] images={imgs} sub={subcaps}')
    lines.append(f'[CAP] {cap_txt}')

def handle_list(lst, lines):
    lines.append('[LIST-START]')
    for li in lst.find_all('li', recursive=False):
        txt = render_inline_clean(li)
        lines.append('[LI] ' + txt)
    lines.append('[LIST-END]')

def handle_table_figure(fig, lines):
    cap = fig.find('figcaption')
    cap_txt = render_inline_clean(cap) if cap else ''
    tbl = fig.find('table')
    rows = extract_table(tbl) if tbl else []
    lines.append(f'\n[TAB {fig.get("id")}]')
    lines.append(f'[CAP] {cap_txt}')
    for r in rows:
        lines.append('|| ' + ' || '.join(r) + ' ||')
    lines.append('[/TAB]')

def emit_heading(ch, lines):
    lvl = int(ch.name[1])
    cls = ch.get('class') or []
    txt = render_inline_clean(ch)
    if 'ltx_title_bibliography' in cls or 'ltx_title_appendix' in cls:
        lvl = 2
    if lvl >= 6: lvl = 5
    lines.append(f'\n[H{lvl}] {txt}')

def walk_any(node, lines):
    for ch in list(node.children):
        if isinstance(ch, (NavigableString, Comment)):
            continue
        name = ch.name
        cls = ch.get('class') or []
        if name in ('h2','h3','h4','h5','h6'):
            emit_heading(ch, lines)
            continue
        if name == 'section':
            # direct heading before body
            h = ch.find(['h2','h3','h4','h5','h6'], recursive=False)
            if h is not None:
                emit_heading(h, lines)
            # walk children except heading
            for c2 in list(ch.children):
                if isinstance(c2, (NavigableString, Comment)): continue
                if c2.name in ('h2','h3','h4','h5','h6') and c2 is h: continue
                walk_any_one(c2, lines)
            continue
        walk_any_one(ch, lines)

def walk_any_one(ch, lines):
    name = ch.name
    cls = ch.get('class') or []
    if name == 'figure':
        if 'ltx_table' in cls:
            handle_table_figure(ch, lines)
        else:
            handle_figure(ch, lines)
        return
    if name == 'table':
        if 'ltx_equation' in cls or 'ltx_equationgroup' in cls:
            handle_equation(ch, lines)
        else:
            lines.append('[TABLE]')
            for r in extract_table(ch):
                lines.append('|| ' + ' || '.join(r) + ' ||')
            lines.append('[/TABLE]')
        return
    if 'ltx_equation' in cls:
        handle_equation(ch, lines)
        return
    if name in ('ul','ol'):
        handle_list(ch, lines)
        return
    if name == 'div' or name == 'span':
        if 'ltx_pagination' in cls or name == 'nav':
            return
        if name == 'div' and 'ltx_title' in cls:
            emit_heading(ch, lines); return
        # box?
        if is_box(ch):
            handle_box(ch, lines); return
        if 'ltx_p' in cls:
            txt = render_inline_clean(ch)
            if txt: lines.append('[P] ' + txt)
            return
        # container?
        has_block = ch.find(lambda t: getattr(t,'name',None) in ('p','table','figure','ul','ol','section','h2','h3','h4','h5','h6','svg') or (t.get('class') and any(x in t.get('class') for x in ('ltx_p','ltx_equation','ltx_para','ltx_picture'))))
        if has_block:
            walk_any(ch, lines)
        else:
            txt = render_inline_clean(ch)
            if txt: lines.append('[P] ' + txt)
        return
    if name == 'p':
        txt = render_inline_clean(ch)
        if txt: lines.append('[P] ' + txt)
        return
    if name == 'svg':
        txt = render_inline_clean(ch)
        if txt: lines.append('[P] ' + txt)
        return
    if name == 'nav':
        return
    # generic container
    if ch.find(['p','table','figure','section','div','span']):
        walk_any(ch, lines)
    else:
        txt = render_inline_clean(ch)
        if txt: lines.append('[P] ' + txt)

def process_blocks(container, lines, chapter_label):
    walk_any(container, lines)

# ---------- main sections ----------
sections = []
article = soup.find('article') or soup.body
# figure 1 before TOC (belongs to front/intro)
front_fig = article.find('figure', id='S0.F1')

sec_ids = [f'S{i}' for i in range(1,16)] + [f'A{i}' for i in range(1,4)]
for sid in sec_ids:
    sec = soup.find('section', id=sid)
    if not sec: 
        print('MISSING section', sid); continue
    lines = []
    # If section is S1, prepend Figure 1 (from before TOC)
    if sid == 'S1' and front_fig is not None:
        handle_figure(front_fig, lines)
    process_blocks(sec, lines, sid)
    text = '\n'.join(lines)
    # collapse >2 newlines
    text = re.sub(r'\n{3,}', '\n\n', text)
    (OUT / f'{sid}.md').write_text(text, encoding='utf-8')
    print(sid, len(text), 'chars', text.count('[P]'), 'paras', text.count('[EQ]'), 'eqs', text.count('[FIG'), 'figs', text.count('[TAB '), 'tabs')

# acknowledgments
for sec in soup.find_all('section', class_=['ltx_acknowledgments','ltx_bibliography']):
    cls = sec.get('class')
    sid = 'ACK' if 'ltx_acknowledgments' in cls else 'BIB'
    lines = []
    process_blocks(sec, lines, sid)
    text = '\n'.join(lines)
    (OUT / f'{sid}.md').write_text(text, encoding='utf-8')
    print(sid, len(text), 'chars')

# save math mapping for reference
(OUT/'math_map.json').write_text(json.dumps(MATH, ensure_ascii=False, indent=1), encoding='utf-8')
