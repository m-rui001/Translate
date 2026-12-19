# -*- coding: utf-8 -*-
"""把翻译后的 LaTeX 章节转换为 Typst 章节文件。"""
import re, pathlib, json, subprocess, sys, os
ROOT = pathlib.Path(__file__).resolve().parents[3]
WORK = ROOT / 'work/typst/probprog'
PIPE = ROOT / 'pipeline_typst/probprog'
sys.path.insert(0, str(PIPE / 'tools'))

# ---------- 平衡括号工具 ----------
def balanced(s, i, open_c='{', close_c='}'):
    assert s[i] == open_c, (s[i:i+30], i)
    d = 0; j = i
    while j < len(s):
        c = s[j]
        if c == '\\' and j + 1 < len(s):
            j += 2; continue
        if c == open_c: d += 1
        elif c == close_c:
            d -= 1
            if d == 0:
                return s[i+1:j], j + 1
        j += 1
    return s[i+1:], len(s)

def parse_opt(s, i):
    if i < len(s) and s[i] == '[':
        d = 0; j = i
        while j < len(s):
            c = s[j]
            if c == '\\' and j + 1 < len(s):
                j += 2; continue
            if c == '[': d += 1
            elif c == ']':
                d -= 1
                if d == 0:
                    return s[i+1:j], j + 1
            j += 1
    return '', i

def find_env_end(text, env, start):
    pat = re.compile(r'\\(begin|end)\{' + re.escape(env) + r'\}')
    depth = 1
    for m in pat.finditer(text, start):
        if m.group(1) == 'begin': depth += 1
        else:
            depth -= 1
            if depth == 0:
                return m.start(), m.end()
    return len(text), len(text)

# ---------- 数学/代码文本处理 ----------
SUBS = str.maketrans('0123456789+-=()aehijklmnoprstuvx', '₀₁₂₃₄₅₆₇₈₉₊₋₌₍₎ₐₑₕᵢⱼₖₗₘₙₒₚᵣₛₜᵤᵥₓ')
SUPS = str.maketrans('0123456789+-=()nix', '⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁼⁽⁾ⁿⁱˣ')
GREEK = {
    'alpha':'α','beta':'β','gamma':'γ','delta':'δ','epsilon':'ε','varepsilon':'ε','zeta':'ζ','eta':'η',
    'theta':'θ','vartheta':'θ','iota':'ι','kappa':'κ','lambda':'λ','mu':'μ','nu':'ν','xi':'ξ','pi':'π',
    'rho':'ρ','sigma':'σ','tau':'τ','upsilon':'υ','phi':'φ','varphi':'φ','chi':'χ','psi':'ψ','omega':'ω',
    'Gamma':'Γ','Delta':'Δ','Theta':'Θ','Lambda':'Λ','Xi':'Ξ','Pi':'Π','Sigma':'Σ','Phi':'Φ','Psi':'Ψ','Omega':'Ω',
    'ldots':'…','cdots':'⋯','dots':'…','vdots':'⋮','ddots':'⋱','lldots':'⋯','times':'×','cdot':'·','mid':'|','le':'≤','leq':'≤','ge':'≥','geq':'≥',
    'ne':'≠','neq':'≠','in':'∈','notin':'∉','to':'→','rightarrow':'→','leftarrow':'←','gets':'←',
    'Rightarrow':'⇒','Leftarrow':'⇐','leftrightarrow':'↔','subseteq':'⊆','cup':'∪','cap':'∩',
    'emptyset':'∅','forall':'∀','exists':'∃','neg':'¬','vee':'∨','wedge':'∧','sum':'∑','prod':'∏',
    'infty':'∞','partial':'∂','nabla':'∇','approx':'≈','sim':'∼','equiv':'≡','langle':'⟨','rangle':'⟩',
    'lbrace':'{','rbrace':'}',
}

def latex_math_to_unicode(m):
    m = m.strip()
    if m.startswith('$') and m.endswith('$'): m = m[1:-1]
    m = re.sub(r'\\(?:left|right|big|Big|bigg|Bigg)\b', '', m)
    m = m.replace('\\,', '').replace('\\;', '').replace('\\ ', ' ').replace('\\!', '')
    m = re.sub(r'\\(?:text|mathrm|textrm|textsf|textnormal|mathsf|mathtt|mathit|mathbf|texttt|mathcal|operatorname)\{([^{}]*)\}', r'{\1}', m)
    def rep_cmd(mo):
        name = mo.group(1)
        return GREEK.get(name, name)
    m = re.sub(r'\\([A-Za-z]+)', rep_cmd, m)
    m = m.replace('\\', '')
    m = re.sub(r'_\{([^{}]*)\}', lambda mo: mo.group(1).translate(SUBS), m)
    m = re.sub(r'_([A-Za-z0-9])', lambda mo: mo.group(1).translate(SUBS), m)
    m = re.sub(r'\^\{([^{}]*)\}', lambda mo: mo.group(1).translate(SUPS), m)
    m = re.sub(r'\^([A-Za-z0-9])', lambda mo: mo.group(1).translate(SUPS), m)
    m = m.replace('{', '').replace('}', '')
    m = re.sub(r'\s+', ' ', m).strip()
    return m

def code_to_plain(code):
    code = code.replace('\\ ', ' ').replace('\\,', ' ').replace('\\;', ' ').replace('\\!', '')
    code = re.sub(r'\$[^$]*\$', lambda mo: latex_math_to_unicode(mo.group(0)), code)
    code = code.replace('\\lldots', '⋯').replace('\\ldots', '…').replace('\\cdots', '⋯').replace('\\vdots', '⋮').replace('\\ddots', '⋱')
    code = code.replace('\\', ' ')
    return code

def raw_inline(code):
    code = code_to_plain(code).replace('\n', ' ')
    code = re.sub(r'\s+', ' ', code).strip()
    esc = code.replace('\\', '\\\\').replace('"', '\\"')
    return '#raw("' + esc + '")'

def raw_block(code, lang='clojure'):
    code = code.strip('\n')
    code = code_to_plain(code)
    runs = re.findall(r'`+', code)
    fence = '`' * max(3, (max((len(r) for r in runs), default=0) + 1))
    return f'{fence}{lang}\n{code}\n{fence}'

# ---------- 转换器 ----------
class Converter:
    def __init__(self, ch_key, ch_num, labels, bib):
        self.ch_key = ch_key
        self.ch_num = ch_num
        self.labels = labels
        self.bib = bib
        self.tokens = {}
        self.inline_count = 0
        self.block_count = 0
        self.figure_i = 0
        self.alg_i = 0
        self.prog_i = 0
        self.lang_i = 0
        self.table_i = 0
        self.log = []

    def new_inline(self, typst):
        self.inline_count += 1
        tok = f'9876540{self.inline_count:04d}'
        self.tokens[tok] = typst
        return tok

    def new_block(self, typst):
        self.block_count += 1
        tok = f'9876541{self.block_count:04d}'
        self.tokens[tok] = typst
        return tok

    def protect_code(self, text):
        out = []; i = 0; n = len(text)
        pat = re.compile(r'\\(mfop|mhop|mang|mlisp|fop|hop|ang|py|lsi|mc|lisp)\b')
        while i < n:
            m = pat.search(text, i)
            if not m:
                out.append(text[i:]); break
            out.append(text[i:m.start()])
            name = m.group(1)
            j = m.end()
            if j < n and text[j] == '{':
                content, j2 = balanced(text, j)
                i = j2
            elif j < n and text[j] in '!`':
                delim = text[j]; k = text.find(delim, j + 1)
                if k == -1: k = n
                content = text[j+1:k]; i = k + 1
            else:
                content = ''; i = j
            out.append(self.new_inline(raw_inline(content)))
        return ''.join(out)

    def expand_macros(self, text):
        zero = {
            'argmax': r'\mathrm{argmax}', 'argmin': r'\mathrm{argmin}',
            'lldots': r'\ldots', 'ELBO': r'\mathrm{ELBO}', 'dom': r'\mathrm{dom}',
            'Normal': r'\mathrm{Normal}', 'Bernoulli': r'\mathrm{Bernoulli}', 'Discrete': r'\mathrm{Discrete}',
            'Ev': r'\mathbb{E}', 'backend': r'\mathcal{B}', 'Tr': r'\mathrm{Tr}', 'iid': r'\textit{iid}',
            'diag': r'\mathrm{diag}', 'Var': r'\mathrm{Var}', 'predict': r'\texttt{predict}',
            'sample': r'\texttt{sample}', 'observe': r'\texttt{observe}',
            'id': r'\sigma', 'state': r'\sigma', 'pa': r'\mathrm{pa}', 'ch': r'\mathrm{ch}', 'mb': r'\mathrm{mb}',
            'R': r'\mathbb{R}', 'D': r'\mathcal{D}', 'N': r'\mathcal{N}',
            'cL': r'\mathcal{L}', 'P': r'\mathcal{P}', 'S': r'\mathcal{S}', 'O': r'\mathcal{O}',
            'C': r'\mathcal{C}', 'Q': r'\mathcal{Q}', 'V': r'\mathcal{V}', 'F': r'\mathcal{F}',
            'U': r'\mathcal{U}', 'E': r'\mathcal{E}', 'G': r'\mathcal{G}', 'M': r'\mathcal{M}',
            'X': r'\mathcal{X}', 'Y': r'\mathcal{Y}', 'L': r'\mathcal{L}',
            'bs': r'\backslash', 'given': r'\lvert',
            'x': r'\boldsymbol{x}', 'y': r'\boldsymbol{y}', 'z': r'\boldsymbol{z}',
            'h': r'\boldsymbol{\eta}', 'u': r'u', 'l': r'\lambda', 't': r'\tau',
        }
        one = {
            'm': r'\mathcal{#1}', 'map': r'\mathcal{#1}', 'v': r'\boldsymbol{#1}', 'vec': r'\boldsymbol{#1}', 'avec': r'\boldsymbol{#1}',
            'cps': r'\overline{#1}', 'ad': r'\tilde{#1}', 'td': r'\tilde{#1}', 'tr': r'\underline{#1}',
            'fresh': r'\mathrm{Fresh}\ #1',
        }
        two = {
            'KL': r'D_{\mathrm{KL}}\left(#1 \,\|\, #2\right)',
            'pdff': r'\frac{\partial #1}{\partial #2}', 'fdff': r'\frac{\delta #1}{\delta #2}',
            'dd': r'\frac{\partial #1}{\partial #2}', 'ifrac': r'#1 / #2',
            'indicator': r'\mathbb{I}[#1 = #2]',
        }
        for _ in range(8):
            old = text
            for name, rep in two.items():
                pat = re.compile(r'\\' + name + r'(?![A-Za-z])')
                pos = 0; res = []
                while True:
                    m = pat.search(text, pos)
                    if not m: res.append(text[pos:]); break
                    res.append(text[pos:m.start()])
                    j = m.end()
                    while j < len(text) and text[j] in ' \t': j += 1
                    if j < len(text) and text[j] == '{':
                        a1, j = balanced(text, j)
                        while j < len(text) and text[j] in ' \t\n': j += 1
                        if j < len(text) and text[j] == '{':
                            a2, j = balanced(text, j)
                            res.append(rep.replace('#1', a1).replace('#2', a2)); pos = j
                        else:
                            res.append(m.group(0)); pos = m.end()
                    else:
                        res.append(m.group(0)); pos = m.end()
                text = ''.join(res)
            for name, rep in one.items():
                pat = re.compile(r'\\' + name + r'(?![A-Za-z])')
                pos = 0; res = []
                while True:
                    m = pat.search(text, pos)
                    if not m: res.append(text[pos:]); break
                    res.append(text[pos:m.start()])
                    j = m.end()
                    while j < len(text) and text[j] in ' \t': j += 1
                    if j < len(text) and text[j] == '{':
                        a1, j = balanced(text, j)
                        res.append(rep.replace('#1', a1)); pos = j
                    else:
                        res.append(m.group(0)); pos = m.end()
                text = ''.join(res)
            for name in sorted(zero, key=len, reverse=True):
                rep = zero[name]
                text = re.sub(r'\\' + name + r'(?![A-Za-z])', lambda mo, r=rep: r, text)
            if text == old: break
        text = re.sub(r'\\textsc\{([^{}]*)\}', lambda mo: r'\mathrm{' + mo.group(1) + '}', text)
        return text

    def replace_refs(self, text):
        def rep_ref(m):
            cmd = m.group(1); key = m.group(2).strip()
            info = self.labels.get(key)
            if not info:
                return '??'
            typ = info['type']; num = info['num']
            before = text[max(0, m.start()-6):m.start()]
            after = text[m.end():m.end()+6]
            if cmd == 'eqref':
                return f'（{num}）'
            if typ == 'eq':
                return f'（{num}）'
            if typ == 'ch':
                if '第' in before and '章' in after[:2]:
                    return num
                return f'第 {num} 章'
            if typ == 'sec':
                if '第' in before:
                    return num
                if '节' in after[:2]:
                    return num
                return f'第 {num} 节'
            if typ == 'fig':
                if '图' in before: return num
                return f'图 {num}'
            if typ == 'table':
                if '表' in before: return num
                return f'表 {num}'
            if typ == 'alg':
                if '算法' in before: return num
                return f'算法 {num}'
            if typ == 'prog':
                if '程序' in before: return num
                return f'程序 {num}'
            if typ == 'lang':
                if '语言' in before: return num
                return f'语言 {num}'
            if typ == 'thm':
                if '定理' in before: return num
                return f'定理 {num}'
            return num
        return re.sub(r'\\(eqref|ref)\{([^}]+)\}', rep_ref, text)

    def cite_label(self, key):
        b = self.bib.get(key)
        if not b:
            return (key, '')
        a = b['author'].replace('~', ' ').strip()
        return (a, b['year'].strip())

    def replace_cites(self, text):
        pat = re.compile(r'\\cite([pt]?)((?:\[[^\]]*\])*)\{([^}]+)\}')
        def rep(m):
            mode = m.group(1)
            opts = re.findall(r'\[([^\]]*)\]', m.group(2) or '')
            keys = [k.strip() for k in m.group(3).split(',') if k.strip()]
            items = [self.cite_label(k) for k in keys]
            pre = opts[0] if len(opts) >= 1 else ''
            post = opts[1] if len(opts) >= 2 else ''
            if mode == 't':
                parts = [(f'{a}（{y}）' if y else a) for a, y in items]
                s = '；'.join(parts)
                if pre: s = pre + ' ' + s
                if post: s += '，' + post
                return s
            else:
                parts = [(f'{a}，{y}' if y else a) for a, y in items]
                s = '；'.join(parts)
                if pre: s = pre + '，' + s
                if post: s = s + '，' + post
                return f'（{s}）' if mode == 'p' else f'[{s}]'
        return pat.sub(rep, text)

    def fix_text_math(self, tex):
        pat = re.compile(r'\\(mbox|text)\{([^{}]*)\}')
        def rep(m):
            content = m.group(2)
            if '$' not in content:
                return m.group(0)
            parts = content.split('$')
            out = []
            for i, part in enumerate(parts):
                if i % 2 == 0:
                    if part.strip():
                        out.append('\\text{' + part + '}')
                else:
                    out.append(part)
            return ' '.join(out)
        return pat.sub(rep, tex)

    def pandoc(self, tex):
        tex = self.fix_text_math(tex.strip())
        tex = tex.replace('&&', r'\qquad ')
        if not tex:
            return ''
        try:
            p = subprocess.run(['pandoc', '-f', 'latex', '-t', 'typst'], input=tex, capture_output=True, text=True, encoding='utf-8', timeout=120)
        except Exception as e:
            self.log.append('PANDOC EXC: ' + repr(e))
            return ''
        if p.returncode != 0:
            self.log.append('PANDOC ERR: ' + p.stderr[:300] + ' || ' + tex[:120]); pathlib.Path('work/typst/probprog/scratch/pandoc_fail_'+self.ch_key+'.tex').write_text(tex, encoding='utf-8')
            return ''
        for line in p.stderr.splitlines():
            if 'Could not convert' in line:
                self.log.append('MATH WARN: ' + line[:200])
        return p.stdout

    def fragment(self, latex):
        t = self.protect_code(latex)
        t = self.expand_macros(t)
        t = self.infer_to_frac(t)
        t = t.replace('``', '“').replace("''", '”')
        t = self.replace_refs(t)
        t = self.replace_cites(t)
        out = self.pandoc(t)
        out = self.restore(out)
        return out.strip()

    def restore(self, typ):
        lines = typ.splitlines()
        out = []
        for ln in lines:
            s = ln.strip()
            if s in self.tokens and s.startswith('9876541'):
                out.append(self.tokens[s])
            else:
                for tok, val in self.tokens.items():
                    if tok in ln:
                        ln = ln.replace(tok, val)
                out.append(ln)
        res = '\n'.join(out)
        res = re.sub(r'^<[A-Za-z0-9_\-]+>\s*$\n?', '', res, flags=re.M)
        return res

    # ---- 图 ----
    def convert_figures(self, text):
        pat = re.compile(r'\\begin\{figure\*?\}(?:\[[^\]]*\])?')
        out = []; pos = 0
        while True:
            m = pat.search(text, pos)
            if not m:
                out.append(text[pos:]); break
            out.append(text[pos:m.start()])
            env = 'figure*' if 'figure*' in m.group(0) else 'figure'
            body_end, end = find_env_end(text, env, m.end())
            body = text[m.end():body_end]
            pos = end
            self.figure_i += 1
            maybe = re.search(r'\\label\{([^}]+)\}', body)
            lab = maybe.group(1) if maybe else None
            num = self.labels[lab]['num'] if (lab and lab in self.labels) else f'{self.ch_num}.{self.figure_i}'
            cap = ''
            mc = re.search(r'\\caption\s*\{', body)
            body_nocap = body
            if mc:
                ci = mc.end() - 1
                capt, cend = balanced(body, ci)
                cap = re.sub(r'\\label\{[^}]*\}', '', capt)
                body_nocap = body[:mc.start()] + body[cend:]
            body_nocap = re.sub(r'\\label\{[^}]*\}', '', body_nocap)
            typst_body = ''
            if 'tikzpicture' in body_nocap:
                typst_body = self.tikz_fig3_1() if (lab == 'fig:simple_foppl_example_graphical_model' or self.ch_num == '3' and self.figure_i == 1) else ''
            elif '\\infer' in body_nocap:
                inner = re.sub(r'\\centering', '', body_nocap)
                mm = re.search(r'\\begin\{(gather\*?|align\*?)\}(.*?)\\end\{\1\}', inner, re.S)
                if mm:
                    mathbody = self.infer_to_frac(mm.group(2))
                    envname = 'gather*' if mm.group(1).startswith('gather') else 'align*'
                    mathbody = mathbody.replace('\\\\[8pt]', '\\\\').replace('\\\\[4pt]', '\\\\')
                    typ = self.fragment('\\begin{' + envname + '}\n' + mathbody + '\n\\end{' + envname + '}')
                    typst_body = typ
            elif 'hoppl' in body_nocap or 'foppl' in body_nocap:
                typst_body = self.extract_code_envs(body_nocap, inline_only=True)
            else:
                imgs = re.findall(r'\\includegraphics(?:\[([^\]]*)\])?\{([^}]+)\}', body_nocap)
                parts = []
                for opt, path in imgs:
                    path = path.strip()
                    if not re.search(r'\.(pdf|png|jpg|jpeg|svg)$', path):
                        path = path + '.pdf' if (path.startswith('figs/kl') or path.startswith('figs/hoppl')) else path + '.png'
                    fname = path.split('/')[-1]
                    if fname.startswith('lbwcaptcha'): w = '100%'
                    elif fname.startswith('ppintuition'): w = '9.5cm'
                    elif fname.startswith('ritchietrees'): w = '4.8cm'
                    elif fname.startswith('hoppl-function'): w = '7.2cm'
                    elif fname.startswith('ad-overview'): w = '90%'
                    elif fname.startswith('kl-'): w = '7.4cm'
                    else: w = '80%'
                    parts.append(f'image("figures/{fname}", width: {w})')
                if len(imgs) == 4:
                    typst_body = '#grid(columns: (1fr, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,\n  ' + ',\n  '.join(parts) + '\n)'
                elif len(imgs) > 1:
                    typst_body = '#grid(columns: (' + ', '.join(['1fr']*len(imgs)) + '), column-gutter: 0.5em,\n  ' + ',\n  '.join(parts) + '\n)'
                elif imgs:
                    typst_body = '#' + parts[0]
                else:
                    typst_body = self.fragment(body_nocap)
            cap_typ = self.fragment(cap) if cap else ''
            block = f'#figblock([{num}], [{cap_typ}])[\n{typst_body}\n]'
            out.append('\n\n' + self.new_block(block) + '\n\n')
        return ''.join(out)

    def infer_to_frac(self, s):
        pat = re.compile(r'\\infer(?![A-Za-z])')
        res = []; pos = 0
        while True:
            m = pat.search(s, pos)
            if not m:
                res.append(s[pos:]); break
            res.append(s[pos:m.start()])
            j = m.end()
            while j < len(s) and s[j] in ' \t\n': j += 1
            if j < len(s) and s[j] == '{':
                concl, j = balanced(s, j)
                while j < len(s) and s[j] in ' \t\n': j += 1
                prem = ''
                if j < len(s) and s[j] == '{':
                    prem, j = balanced(s, j)
                prem = self.infer_to_frac(prem); concl = self.infer_to_frac(concl)
                if prem.strip():
                    res.append(r'\frac{' + prem + '}{' + concl + '}')
                else:
                    res.append(concl)
                pos = j
            else:
                res.append(m.group(0)); pos = m.end()
        return ''.join(res)

    def tikz_fig3_1(self):
        return '''#align(center)[
  #import "@preview/cetz:0.5.3": canvas, draw
  #canvas({
    import draw: *
    // 隐变量节点 z（白底圆圈）
    let z = (0, 1.15)
    let y = (0, 0)
    // 有向边 z -> y
    line(z, y, mark: (end: "stealth"), stroke: 0.7pt)
    circle(z, radius: 0.26, fill: white, stroke: 0.8pt)
    content(z, $z$)
    // 观测变量节点 y（灰底圆圈）
    circle(y, radius: 0.26, fill: luma(210), stroke: 0.8pt)
    content(y, $y$)
    // 右侧概率密度标注
    content((0.42, 1.15), anchor: "west", $\(p_(italic("bern")) (z, 0.5)\)$)
    content((0.42, 0), anchor: "west", $\(p_(italic("norm")) (y, "if" (z = 0, -1.0, 1.0), 1.0)\)$)
  })
]'''

    # ---- 代码环境 ----
    def extract_code_envs(self, text, inline_only=False):
        envs = ['hoppl', 'foppl', 'anglican', 'bugs', 'lstlisting', 'minted', 'grammar']
        pat = re.compile(r'\\begin\{(' + '|'.join(envs) + r')\}')
        out = []; pos = 0
        while True:
            m = pat.search(text, pos)
            if not m:
                out.append(text[pos:]); break
            out.append(text[pos:m.start()])
            env = m.group(1)
            j = m.end()
            opt = ''
            if j < len(text) and text[j] == '[':
                opt, j = parse_opt(text, j)
            if env == 'minted':
                k = j
                while k < len(text) and text[k] in ' \t\n': k += 1
                if k < len(text) and text[k] == '{':
                    _, j = balanced(text, k)
            body_end, end = find_env_end(text, env, j)
            code = text[j:body_end]
            pos = end
            cap = None; lab = None
            mc = re.search(r'caption\s*=\s*\{', opt)
            if mc:
                ci = opt.index('{', mc.start())
                cap, _ = balanced(opt, ci)
            ml = re.search(r'label\s*=\s*\{?([^,}\]]+)\}?', opt)
            if ml: lab = ml.group(1).strip()
            if env == 'grammar':
                if inline_only:
                    out.append(self.fragment(code)); continue
                self.lang_i += 1
                num = self.labels.get(lab, {}).get('num', f'{self.ch_num}.{self.lang_i}') if lab else f'{self.ch_num}.{self.lang_i}'
                glines = [ln.strip() for ln in code.splitlines() if ln.strip()]
                conv_lines = [self.fragment(ln) for ln in glines]
                body_typ = (" " + chr(92) + chr(10)).join(conv_lines)
                cap_typ = self.fragment(cap) if cap else ''
                block = f'#langblock([{num}], [{cap_typ}])[\n{body_typ}\n]'
                out.append('\n\n' + self.new_block(block) + '\n\n')
            else:
                if cap is not None:
                    self.prog_i += 1
                    num = self.labels.get(lab, {}).get('num', f'{self.ch_num}.{self.prog_i}') if lab else f'{self.ch_num}.{self.prog_i}'
                    cap_typ = self.fragment(cap) if cap else ''
                    rb = raw_block(code, 'clojure')
                    block = f'#progblock([{num}], [{cap_typ}])[\n{rb}\n]'
                else:
                    rb = raw_block(code, 'clojure')
                    block = f'#plaincode[\n{rb}\n]'
                if inline_only:
                    out.append('\n\n' + block + '\n\n')
                else:
                    out.append('\n\n' + self.new_block(block) + '\n\n')
        return ''.join(out)

    # ---- 算法 ----
    def extract_algorithms(self, text):
        pat = re.compile(r'\\begin\{algorithm\}(?:\[[^\]]*\])?')
        out = []; pos = 0
        while True:
            m = pat.search(text, pos)
            if not m:
                out.append(text[pos:]); break
            out.append(text[pos:m.start()])
            body_end, end = find_env_end(text, 'algorithm', m.end())
            body = text[m.end():body_end]
            pos = end
            self.alg_i += 1
            lab = None
            ml = re.search(r'\\label\{([^}]+)\}', body)
            if ml: lab = ml.group(1)
            num = self.labels.get(lab, {}).get('num', f'{self.ch_num}.{self.alg_i}') if lab else f'{self.ch_num}.{self.alg_i}'
            cap = ''
            mc = re.search(r'\\caption\s*\{', body)
            if mc:
                ci = mc.end() - 1
                cap, cend = balanced(body, ci)
                cap = re.sub(r'\\label\{[^}]*\}', '', cap)
                body_wo_cap = body[:mc.start()] + body[cend:]
            else:
                body_wo_cap = body
            ma = re.search(r'\\begin\{algorithmic\}(?:\[[^\]]*\])?(.*?)\\end\{algorithmic\}', body_wo_cap, re.S)
            alg_body = ma.group(1) if ma else ''
            trailing = body_wo_cap[ma.end():] if ma else ''
            trailing = re.sub(r'\\hrule\b', '', trailing).strip()
            typ_body = self.convert_alg_lines(alg_body)
            if trailing:
                typ_body += '\n#v(0.25em)\n' + self.fragment(trailing)
            cap_typ = self.fragment(cap) if cap else ''
            block = f'#algblock([{num}], [{cap_typ}])[\n{typ_body}\n]'
            out.append('\n\n' + self.new_block(block) + '\n\n')
        return ''.join(out)

    def convert_alg_lines(self, body):
        cmd_pat = re.compile(r'\\(State|Statex|Require|Ensure|Function|EndFunction|Match|EndMatch|Case|EndCase|For|EndFor|While|EndWhile|If|ElsIf|Else|EndIf|Return|Comment|Switch|EndSwitch)\b')
        raw_lines = []
        i = 0; n = len(body)
        while i < n:
            m = cmd_pat.search(body, i)
            if not m: break
            cmd = m.group(1); j = m.end()
            arg = ''
            if cmd == 'Function':
                k = j
                while k < n and body[k] in ' \t\n': k += 1
                a1 = ''; a2 = ''
                if k < n and body[k] == '{':
                    a1, k = balanced(body, k)
                    k2 = k
                    while k2 < n and body[k2] in ' \t\n': k2 += 1
                    if k2 < n and body[k2] == '{':
                        a2, k = balanced(body, k2)
                arg = (a1, a2); j = k
            elif cmd in ('State', 'Statex', 'Require', 'Ensure', 'Match', 'Case', 'For', 'While', 'If', 'ElsIf', 'Return', 'Comment', 'Switch'):
                eol = body.find('\n', j)
                if eol == -1: eol = n
                seg = body[j:eol].strip()
                while seg.count('{') > seg.count('}') and eol < n:
                    eol2 = body.find('\n', eol + 1)
                    if eol2 == -1: eol2 = n
                    seg += '\n' + body[eol+1:eol2]; eol = eol2
                # 处理同一行中的 \Comment{...}
                comment = None
                mcom = re.search(r'\\Comment\s*\{', seg)
                if mcom and cmd not in ('Comment',):
                    ci = mcom.end() - 1
                    c, ce = balanced(seg, ci)
                    seg = (seg[:mcom.start()] + seg[ce:]).strip()
                    comment = c
                arg = (seg, comment)
                j = eol
            raw_lines.append((cmd, arg))
            i = j
        indent = 0
        out_lines = []
        def to_typ(latex):
            content = self.protect_code(latex.strip())
            content = self.expand_macros(content)
            content = self.replace_refs(content)
            content = self.replace_cites(content)
            content = self.alg_inline_convert(content)
            t = self.pandoc(content).strip()
            t = self.restore(t).strip()
            t = re.sub(r'\n+', ' ', t).strip()
            return t
        def add(ind, text_latex, comment=None):
            t = to_typ(text_latex) if text_latex else ''
            c = ''
            if comment:
                cl = to_typ(comment)
                c = f' #h(0.8em)#text(fill: luma(105), style: "italic")[\\/\\/ {cl}]'
            if t or c:
                out_lines.append(f'#block(inset: (left: {ind*1.5}em))[{t}{c}]')
        for cmd, arg in raw_lines:
            if cmd in ('State', 'Statex'):
                if isinstance(arg, tuple):
                    a, comment = arg
                else:
                    a, comment = arg, None
                if re.match(r'^\\Return\b', a):
                    a = re.sub(r'^\\Return\b', '返回 ', a)
                add(indent, a, comment)
            elif cmd == 'Require':
                add(indent, r'\textbf{输入：}' + (arg if isinstance(arg, str) else ''))
            elif cmd == 'Ensure':
                add(indent, r'\textbf{输出：}' + (arg if isinstance(arg, str) else ''))
            elif cmd == 'Function':
                a1, a2 = arg
                add(indent, r'\textbf{函数 }\texttt{' + a1 + '}(' + a2 + ')')
                indent += 1
            elif cmd == 'EndFunction':
                indent = max(0, indent - 1)
            elif cmd == 'Match':
                add(indent, r'\textbf{匹配 }' + (arg[0] if isinstance(arg, tuple) else arg))
                indent += 1
            elif cmd == 'EndMatch':
                indent = max(0, indent - 1)
            elif cmd == 'Case':
                add(indent, r'\textbf{情形 }' + (arg[0] if isinstance(arg, tuple) else arg))
                indent += 1
            elif cmd == 'EndCase':
                indent = max(0, indent - 1)
            elif cmd == 'For':
                a = (arg[0] if isinstance(arg, tuple) else arg).replace(r'\textbf{in}', '∈')
                add(indent, r'\textbf{对 }' + a + r'\textbf{ 执行}')
                indent += 1
            elif cmd == 'EndFor':
                indent = max(0, indent - 1)
            elif cmd == 'While':
                add(indent, r'\textbf{当 }' + (arg[0] if isinstance(arg, tuple) else arg) + r'\textbf{ 时}')
                indent += 1
            elif cmd == 'EndWhile':
                indent = max(0, indent - 1)
            elif cmd == 'If':
                add(indent, r'\textbf{若 }' + (arg[0] if isinstance(arg, tuple) else arg))
                indent += 1
            elif cmd == 'ElsIf':
                indent = max(0, indent - 1)
                add(indent, r'\textbf{否则若 }' + (arg[0] if isinstance(arg, tuple) else arg))
                indent += 1
            elif cmd == 'Else':
                indent = max(0, indent - 1)
                add(indent, r'\textbf{否则}')
                indent += 1
            elif cmd == 'EndIf':
                indent = max(0, indent - 1)
            elif cmd == 'Return':
                add(indent, r'\textbf{返回 }' + (arg[0] if isinstance(arg, tuple) else arg))
            elif cmd == 'Comment':
                add(indent, '', arg[0] if isinstance(arg, tuple) else arg)
            elif cmd == 'Switch':
                add(indent, r'\textbf{分支 }' + (arg[0] if isinstance(arg, tuple) else arg))
                indent += 1
            elif cmd == 'EndSwitch':
                indent = max(0, indent - 1)
        return '\n'.join(out_lines)

    def alg_inline_convert(self, s):
        pat = re.compile(r'\\Call(?![A-Za-z])')
        res = []; pos = 0
        while True:
            m = pat.search(s, pos)
            if not m:
                res.append(s[pos:]); break
            res.append(s[pos:m.start()])
            j = m.end()
            while j < len(s) and s[j] in ' \t': j += 1
            if j < len(s) and s[j] == '{':
                name, j = balanced(s, j)
                k = j
                while k < len(s) and s[k] in ' \t': k += 1
                args = ''
                if k < len(s) and s[k] == '{':
                    args, j = balanced(s, k)
                res.append(r'\texttt{' + name + '}(' + args + ')')
                pos = j
            else:
                res.append(m.group(0)); pos = m.end()
        s = ''.join(res)
        if '\\Call' in s:
            s = self.alg_inline_convert(s)
        s = s.replace('\\gets', '\\leftarrow')
        s = re.sub(r'\\Return\b', '返回 ', s)
        s = s.replace(r'\textbf{global}', r'\textbf{全局}')
        s = s.replace(r'\textbf{in}', '∈')
        s = s.replace(r'\textsc{', r'\mathrm{')
        return s

    # ---- 表格 ----
    def extract_tables(self, text):
        pat = re.compile(r'\\begin\{table\}(?:\[[^\]]*\])?')
        out = []; pos = 0
        while True:
            m = pat.search(text, pos)
            if not m:
                out.append(text[pos:]); break
            out.append(text[pos:m.start()])
            body_end, end = find_env_end(text, 'table', m.end())
            body = text[m.end():body_end]
            pos = end
            self.table_i += 1
            lab = None
            ml = re.search(r'\\label\{([^}]+)\}', body)
            if ml: lab = ml.group(1)
            num = self.labels.get(lab, {}).get('num', f'{self.ch_num}.{self.table_i}') if lab else f'{self.ch_num}.{self.table_i}'
            cap = ''
            mc = re.search(r'\\caption\s*\{', body)
            body2 = body
            if mc:
                ci = mc.end() - 1
                cap, cend = balanced(body, ci)
                cap = re.sub(r'\\label\{[^}]*\}', '', cap)
                body2 = body[:mc.start()] + body[cend:]
            body2 = re.sub(r'\\label\{[^}]*\}', '', body2)
            tab_typ = self.fragment(body2)
            cap_typ = self.fragment(cap) if cap else ''
            block = f'#tabblock([{num}], [{cap_typ}])[\n{tab_typ}\n]'
            out.append('\n\n' + self.new_block(block) + '\n\n')
        return ''.join(out)

    # ---- 标题编号 ----
    def number_headings(self, text):
        sec = sub = subsub = 0
        pat = re.compile(r'\\(section|subsection|subsubsection)\*?\s*\{')
        out = []; pos = 0
        while True:
            m = pat.search(text, pos)
            if not m:
                out.append(text[pos:]); break
            st = m.end() - 1
            title, end = balanced(text, st)
            out.append(text[pos:m.start()])
            kind = m.group(1)
            if kind == 'section':
                sec += 1; sub = 0; subsub = 0
                num = f'{self.ch_num}.{sec}'
            elif kind == 'subsection':
                sub += 1; subsub = 0
                num = f'{self.ch_num}.{sec}.{sub}'
            else:
                subsub += 1
                num = f'{self.ch_num}.{sec}.{sub}.{subsub}'
            out.append('\\' + kind + '{' + num + ' ' + title + '}')
            pos = end
        return ''.join(out)

    def convert(self, raw_text):
        text = raw_text.replace('{Hakaru', 'Hakaru')
        text = self.convert_figures(text)
        text = self.extract_algorithms(text)
        text = self.extract_tables(text)
        text = self.extract_code_envs(text)
        text = self.protect_code(text)
        text = self.expand_macros(text)
        text = self.number_headings(text)
        pat = re.compile(r'\\paragraph\*?\s*\{')
        out = []; pos = 0
        while True:
            m = pat.search(text, pos)
            if not m: out.append(text[pos:]); break
            st = m.end() - 1
            title, end = balanced(text, st)
            out.append(text[pos:m.start()])
            out.append(r'\textbf{' + title + r'}\ ')
            pos = end
        text = ''.join(out)
        text = self.replace_refs(text)
        text = self.replace_cites(text)
        text = self.infer_to_frac(text)
        text = re.sub(r'\{\\rm\s+([^{}]*)\}', lambda mo: r'\mathrm{' + mo.group(1) + '}', text)
        text = text.replace('``', '“').replace("''", '”')
        text = text.replace('---', '——').replace('--', '–')
        text = text.replace('第 8.3 章', '第 8.3 节')
        typ = self.pandoc(text)
        typ = self.restore(typ)
        # pandoc 对片段把 \section 输出为一级标题，这里统一降一级（章标题由外部给出）
        typ = re.sub(r'^(=+) ', lambda m: '=' + m.group(1) + ' ', typ, flags=re.M)
        typ = typ.replace(' sect ', ' without ')
        return typ

if __name__ == '__main__':
    print('module')
