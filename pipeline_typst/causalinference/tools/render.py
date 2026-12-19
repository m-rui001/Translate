# -*- coding: utf-8 -*-
"""Render extracted + translated chapters into Chinese Typst source."""
import json, re, shutil, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/causalinference/extracted'
TR = ROOT / 'work/typst/causalinference/translated/zh.json'
FIGSRC = ROOT / 'work/typst/causalinference/figs'
PIPE = ROOT / 'pipeline_typst/causalinference'
FIG = PIPE / 'figures'
CHDIR = PIPE / 'chapters'
CHDIR.mkdir(parents=True, exist_ok=True)
(FIG / 'eq').mkdir(parents=True, exist_ok=True)

CHAPTER_TITLES = {
    'intro': ('引言', '引言：走向不那么随意的因果推断', 'Introduction: Towards less casual causal inferences'),
    'ch01': ('1', '因果效应的定义', 'A definition of causal effect'),
    'ch02': ('2', '随机实验', 'Randomized experiments'),
    'ch03': ('3', '观察性研究', 'Observational studies'),
    'ch04': ('4', '效应修饰', 'Effect modification'),
    'ch05': ('5', '交互作用', 'Interaction'),
    'ch06': ('6', '因果效应的图形表示', 'Graphical representation of causal effects'),
    'ch07': ('7', '混杂', 'Confounding'),
    'ch08': ('8', '选择偏倚', 'Selection bias'),
    'ch09': ('9', '测量偏倚与“非因果”图', 'Measurement bias and “Noncausal” diagrams'),
    'ch10': ('10', '随机变异', 'Random variability'),
    'ch11': ('11', '为什么要建模？', 'Why model?'),
    'ch12': ('12', '逆概率加权与边际结构模型', 'IP weighting and marginal structural models'),
    'ch13': ('13', '标准化与参数化 g 公式', 'Standardization and the parametric g-formula'),
    'ch14': ('14', '结构嵌套模型的 g 估计', 'G-estimation of structural nested models'),
    'ch15': ('15', '结局回归与倾向评分', 'Outcome regression and propensity scores'),
    'ch16': ('16', '工具变量估计', 'Instrumental variable estimation'),
    'ch17': ('17', '因果生存分析', 'Causal survival analysis'),
    'ch18': ('18', '变量选择与高维数据', 'Variable selection and high-dimensional data'),
    'ch19': ('19', '时变处理', 'Time-varying treatments'),
    'ch20': ('20', '处理-混杂因素反馈', 'Treatment-confounder feedback'),
    'ch21': ('21', '时变处理的 G 方法', 'G-methods for time-varying treatments'),
    'ch22': ('22', '目标试验模拟', 'Target trial emulation'),
    'ch23': ('23', '因果中介分析', 'Causal mediation'),
    'refs': ('', '参考文献', 'References'),
}

# CeTZ redraws for selected key DAG figures
CETZ_OVERRIDES = {
    '1.1': 'dag_fig_1_1()',
    '6.1': 'dag_fig_6_1()',
    '7.1': 'dag_fig_7_1()',
    '7.2': 'dag_fig_7_2()',
    '7.3': 'dag_fig_7_3()',
    '8.1': 'dag_fig_8_1()',
    '16.1': 'dag_fig_16_1()',
}

TAG_RE = re.compile(r'(\$[^$]*\$|<b>|</b>)')

def escape_markup(s):
    out = []
    for ch in s:
        if ch in '\\#$*_`<>@~[]':
            out.append('\\' + ch)
        else:
            out.append(ch)
    return ''.join(out)

KNOWN_FUNCS = {
    'frac', 'sqrt', 'root', 'upright', 'op', 'bold', 'italic', 'serif', 'sans', 'mono',
    'sum', 'prod', 'integral', 'lim', 'exp', 'log', 'ln', 'max', 'min', 'sup', 'inf',
    'sin', 'cos', 'tan', 'abs', 'norm', 'hat', 'tilde', 'bar', 'dot', 'dot.op', 'times',
    'thin', 'med', 'thick', 'quad', 'wide', 'cases', 'mat', 'vec', 'binom', 'floor', 'ceil',
    'round', 'cal', 'bb', 'frak', 'display', 'inline', 'script', 'sscript', 'attach',
    'limits', 'scripts', 'stretch', 'lr', 'mid', 'dif', 'difb', 'grad', 'div', 'curl', 'Pr',
}
UPRIGHT = {
    'Pr', 'Var', 'Cov', 'Corr', 'SE', 'SD', 'CI', 'RR', 'RD', 'OR', 'ATE', 'ATT', 'ATC',
    'LATE', 'NNT', 'NNH', 'SUTVA', 'DAG', 'cdf', 'pdf', 'expit', 'logit', 'se', 'sd',
    'iid', 'max', 'min', 'sup', 'inf', 'lim', 'exp', 'log', 'ln', 'sin', 'cos', 'tan',
    'det', 'dim', 'rank', 'tr', 'E', 'Var', 'Cov', 'IV', 'IP', 'IPW', 'MSM', 'SNMM',
    'SMM', 'g', 'G', 'MLE', 'GMM', 'TMLE', 'AIPW', 'RD', 'RR', 'OR', 'HR', 'CI', 'SD',
    'LHS', 'RHS', 'NNE', 'NP', 'IE', 'DE', 'TE', 'CDE', 'NDE', 'NIE', 'PNDE', 'PNIE',
    'g-formula',
}
FUNC_NAMES = {'frac', 'sqrt', 'root', 'upright', 'op', 'bold', 'italic', 'serif', 'sans',
              'mono', 'sum', 'prod', 'integral', 'lim', 'exp', 'log', 'ln', 'max', 'min',
              'sup', 'inf', 'sin', 'cos', 'tan', 'abs', 'norm', 'hat', 'tilde', 'bar',
              'dot', 'times', 'thin', 'med', 'thick', 'quad', 'wide', 'cases', 'mat',
              'vec', 'binom', 'floor', 'ceil', 'round', 'cal', 'bb', 'frak', 'display',
              'inline', 'script', 'lr', 'mid', 'dif', 'difb', 'grad', 'div', 'curl'}

def _fix_math_segment(m):
    # nested/extraction artefacts such as p_(Ya) -> p_(Y^a)
    m = re.sub(r'_\(Y\s*a\)', '_(Y^a)', m)
    m = re.sub(r'_\(Y\s*0\)', '_(Y^0)', m)
    # protect quoted strings and known function calls
    out = []
    i = 0
    n = len(m)
    while i < n:
        ch = m[i]
        if ch == '"':
            j = m.find('"', i + 1)
            if j == -1:
                j = n - 1
            out.append(m[i:j + 1]); i = j + 1; continue
        if ch == '\\':
            # escape sequence
            out.append(m[i:i + 2]); i += 2; continue
        if ch.isalpha():
            j = i
            while j < n and (m[j].isalpha() or m[j] in '._'):
                j += 1
            w = m[i:j]
            # function call e.g. frac, sqrt, upright
            if j < n and m[j] == '(' and w in FUNC_NAMES:
                out.append(w)
            elif w in UPRIGHT and w not in ('E', 'g', 'G', 'iid'):
                out.append('"' + w + '"')
            elif w in UPRIGHT and w == 'E':
                out.append('E')
            elif w in FUNC_NAMES and w not in ('exp', 'log', 'ln', 'max', 'min', 'sup', 'inf', 'lim'):
                out.append(w)
            elif len(w) <= 1:
                out.append(w)
            else:
                # split multi-letter variable into single-letter variables
                out.append(' '.join(list(w)))
            i = j; continue
        out.append(ch); i += 1
    m = ''.join(out)
    # recover letter + digits as subscripts (V1 -> V_1), only outside quotes
    def fix_digits(seg):
        if '"' in seg:
            return seg
        return re.sub(r'(?<![A-Za-z_])([A-Za-z])([0-9]+)', r'\1_\2', seg)
    parts = re.split(r'("[^"]*")', m)
    m = ''.join(p if p.startswith('"') else fix_digits(p) for p in parts)
    m = re.sub(r'[ \t]+', ' ', m).strip()
    m = m.replace('^()', '').replace('_()', '')
    return m

def fix_math(m):
    m = m.strip()
    m = m.replace('\u00a0', ' ')
    # LaTeX-ish leftovers -> Typst math
    m = re.sub(r'\\frac\{([^{}]*)\}\{([^{}]*)\}', r'frac(\1, \2)', m)
    m = re.sub(r'\^\{([^{}]*)\}', r'^(\1)', m)
    m = re.sub(r'\b(hat|tilde|bar|dot|vec)\{([^{}]*)\}', r'\1(\2)', m)
    for gname, gsym in [('alpha','α'),('beta','β'),('gamma','γ'),('delta','δ'),('epsilon','ε'),
                        ('varepsilon','ε'),('zeta','ζ'),('eta','η'),('theta','θ'),('lambda','λ'),
                        ('mu','μ'),('nu','ν'),('pi','π'),('rho','ρ'),('sigma','σ'),('tau','τ'),
                        ('upsilon','υ'),('phi','φ'),('psi','ψ'),('omega','ω')]:
        m = re.sub(r'(?<![A-Za-z])' + gname + r'(?![A-Za-z])', gsym, m)
    m = re.sub(r'_\{([^{}]*)\}', r'_(\1)', m)
    m = re.sub(r'\\text\{([^{}]*)\}', r'"\1"', m)
    m = re.sub(r'\\mathrm\{([^{}]*)\}', r'upright(\1)', m)
    m = re.sub(r'\\(?:left|right|bigl|bigr|Bigl|Bigr|big|Big)\s*', '', m)
    m = m.replace('\\cdot', ' dot.op ').replace('\\times', ' times ')
    m = m.replace('\\le ', ' <= ').replace('\\ge ', ' >= ').replace('\\neq', ' != ')
    m = m.replace('\\perp', ' perp ').replace('\\sum', ' sum ').replace('\\prod', ' prod ')
    m = m.replace('\\int', ' integral ').replace('\\infty', ' infinity ')
    m = m.replace('\\,', ' thin ').replace('\\;', ' med ').replace('\\quad', ' quad ')
    m = m.replace('\\', '')
    # split into quoted / unquoted segments and normalize identifiers
    parts = re.split(r'("[^"]*")', m)
    m = ''.join(p if p.startswith('"') else _fix_math_segment(p) for p in parts)
    m = re.sub(r'\^\(/(\d+)', r'^(1/\1', m)
    m = m.replace('(^(', '((')
    m = re.sub(r'^/+\s*', '', m)
    m = re.sub(r'(^|[\s(=,])/(?=\S)', r'\1', m)
    m = m.replace('q^(', 'sqrt(')
    m = re.sub(r'([A-Za-zθβγμσ])ˆ', r'hat(\1)', m)
    m = re.sub(r'[ \t]+', ' ', m).strip()
    m = m.replace('^()', '').replace('_()', '')
    return m

def render_inline(text, depth=0):
    if depth > 6:
        return escape_markup(text)
    parts = TAG_RE.split(text)
    out = []
    bold = False
    for p in parts:
        if p == '<b>':
            out.append('#strong[')
            bold = True
        elif p == '</b>':
            out.append(']')
            bold = False
        elif p.startswith('$') and p.endswith('$') and len(p) >= 2:
            body = fix_math(p[1:-1])
            if body:
                out.append('$' + body + '$')
        else:
            # strip any stray tags
            p2 = re.sub(r'</?[A-Za-z][^>]*>', '', p)
            out.append(escape_markup(p2))
    # if bold never closed, close it
    if bold:
        out.append(']')
    res = ''.join(out)
    # a leading '=' or '-' would be parsed by Typst as a heading/list marker
    res = re.sub(r'^(\s*)=', r'\1\\=', res)
    return res

def copy_assets():
    assets = json.loads((EXT / 'assets.json').read_text(encoding='utf-8'))
    for k, v in assets['figures'].items():
        if v.get('file'):
            src = pathlib.Path(v['file'])
            if src.exists():
                shutil.copy2(src, FIG / src.name)
    for k, v in assets['tables'].items():
        if v.get('file'):
            src = pathlib.Path(v['file'])
            if src.exists():
                shutil.copy2(src, FIG / src.name)
    eqdir = FIGSRC / 'eq'
    if eqdir.exists():
        for f in eqdir.glob('*.png'):
            shutil.copy2(f, FIG / 'eq' / f.name)

def img_width_fig(wcm):
    w = max(7.2, min(15.5, wcm * 1.42))
    return f'{w:.2f}cm'

def img_width_tab(wcm):
    w = max(6.4, min(9.0, wcm * 1.18))
    return f'{w:.2f}cm'

def img_width_eq(wcm):
    w = max(4.0, min(14.8, wcm * 1.12))
    return f'{w:.2f}cm'

def image_for(file_rel, width=None, alt=''):
    path = '../figures/' + file_rel
    args = [f'"{path}"']
    if width:
        args.append(f'width: {width}')
    return 'image(' + ', '.join(args) + ')'

def render_chapter(ch, zh):
    cid = ch['id']
    num, tzh, ten = CHAPTER_TITLES[cid]
    lines = []
    lines.append('#import "../template.typ": *')
    lines.append('#import "../cetz_dags.typ": *')
    if cid == 'refs':
        lines.append('#pagebreak(weak: true)')
        lines.append('#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[参考文献]')
        lines.append('#v(0.4em)')
        entries = [e for e in ch['blocks'][0]['entries'] if not re.fullmatch(r'<?/?b?>?References</?/?b?>?', e.strip(), re.I)]
        for i, e in enumerate(entries, 1):
            # clean superscripts for bibliography
            e2 = e.replace('’', "'")
            lines.append(f'#ref-item({i})[{escape_markup(e2)}]')
        return '\n'.join(lines) + '\n'

    if cid == 'intro':
        lines.append('#pagebreak(weak: true)')
        lines.append('#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[引言：走向不那么随意的因果推断]')
        lines.append('#block(below: 1.0em)[#text(font: "Times New Roman", size: 10pt, fill: luma(110))[Introduction: Towards less casual causal inferences]]')
    else:
        lines.append(f'#chapter-head({num}, "{tzh}", "{ten}")')

    def emit_blocks(blocks, prefix, in_box=False):
        i = 0
        while i < len(blocks):
            b = blocks[i]
            t = b['type']
            uid = f"{cid}:{prefix}{i}" if prefix is None else None
            if t == 'heading':
                uid = f'{cid}:{i}:h'
                txt = zh.get(uid) or zh.get(f'{cid}:{i}:heading') or b['text']
                lines.append('')
                lines.append(f'#section-head[{render_inline(txt)}]')
            elif t == 'para':
                uid = f'{cid}:{i}:para' if not in_box else f'{cid}:{i}:box'
                # note: in-box uid construction is handled by caller via prefixed index mapping
                txt = zh.get(uid) or b['text']
                lines.append('')
                lines.append(render_inline(txt))
            elif t == 'bullet':
                # collect consecutive bullets
                bl = []
                j = i
                while j < len(blocks) and blocks[j]['type'] == 'bullet':
                    uidb = f"{cid}:{j}:bullet"
                    bl.append(render_inline(zh.get(uidb) or blocks[j]['text']))
                    j += 1
                lines.append('')
                lines.append('#block(above: 0.55em, below: 0.65em)[')
                lines.append('  #set par(first-line-indent: 0pt, leading: 0.85em, spacing: 0.45em)')
                for x in bl:
                    lines.append('  - ' + x)
                lines.append(']')
                i = j - 1
            elif t == 'note':
                uid = f'{cid}:{i}:n'
                txt = zh.get(uid) or b['text']
                lines.append('')
                lines.append('#note-box[' + render_inline(txt) + ']')
            elif t == 'figure':
                numf = b['num']
                if numf in CETZ_OVERRIDES:
                    lines.append('')
                    lines.append(f'#cetz-fig("{numf}")[#{CETZ_OVERRIDES[numf]}]')
                else:
                    w = img_width_fig(b.get('wcm') or 8)
                    lines.append('')
                    lines.append(f'#fig-box("{numf}", {image_for(b["file"], w)})')
            elif t == 'table':
                w = img_width_tab(b.get('wcm') or 6.4)
                lines.append('')
                lines.append(f'#tab-box("{b["num"]}", {image_for(b["file"], w)})')
            elif t == 'equation':
                w = img_width_eq(b.get('wcm') or 8)
                lines.append('')
                lines.append(f'#eq-box({image_for(b["file"], w)})')
            elif t == 'box':
                kind = '技术要点' if b['box'] == 'technical' else '要点'
                lines.append('')
                lines.append(f'#point-box("{kind}", "{b["num"]}")[')
                # render inner box blocks
                for si, sb in enumerate(b['blocks']):
                    uidb = f'{cid}:{i}:{si}'
                    txt = zh.get(uidb) or sb['text']
                    if sb['type'] == 'bullet':
                        lines.append('  - ' + render_inline(txt))
                    elif sb['type'] == 'para':
                        if si == 0:
                            lines.append('  ' + render_inline(txt))
                        else:
                            lines.append('')
                            lines.append('  ' + render_inline(txt))
                lines.append(']')
            i += 1

    emit_blocks(ch['blocks'], None)
    return '\n'.join(lines) + '\n'

def main():
    copy_assets()
    chapters = json.loads((EXT / 'chapters.json').read_text(encoding='utf-8'))
    zh = json.loads(TR.read_text(encoding='utf-8')) if TR.exists() else {}
    for ch in chapters:
        cid = ch['id']
        tex = render_chapter(ch, zh)
        (CHDIR / f'{cid}.typ').write_text(tex, encoding='utf-8')
        missing = 0
        print(cid, 'chars', len(tex))
    # main.typ
    m = []
    m.append('#import "template.typ": *')
    m.append('#import "cetz_dags.typ": *')
    m.append('#show: book')
    m.append('')
    m.append('#cover-page()')
    m.append('#title-page()')
    m.append('#toc-page()')
    m.append('')
    m.append('#set page(numbering: "1")')
    m.append('#counter(page).update(1)')
    m.append('')
    m.append('#include "chapters/intro.typ"')
    m.append('#part-page("第一编", "无模型的因果推断", "Causal inference without models")')
    for i in range(1, 11):
        m.append(f'#include "chapters/ch{i:02d}.typ"')
    m.append('#part-page("第二编", "用模型进行因果推断", "Causal inference with models")')
    for i in range(11, 19):
        m.append(f'#include "chapters/ch{i:02d}.typ"')
    m.append('#part-page("第三编", "时变处理的因果推断", "Causal inference for time-varying treatments")')
    for i in range(19, 24):
        m.append(f'#include "chapters/ch{i:02d}.typ"')
    m.append('#include "chapters/refs.typ"')
    (PIPE / 'main.typ').write_text('\n'.join(m) + '\n', encoding='utf-8')
    print('wrote main.typ')

if __name__ == '__main__':
    main()
