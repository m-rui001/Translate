# -*- coding: utf-8 -*-
"""对 assemble.py 生成的章节文件做确定性的语法清理。"""
import re, sys, os
from mathfix import fix_math_identifiers
OUT = os.path.dirname(os.path.abspath(__file__))

def fix_cases_dollars(s):
    """cases( 内部每行被 $...$ 包裹时去掉内层 $。"""
    lines = s.splitlines()
    out = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        if 'cases(' in ln and re.search(r'cases\(\s*\$?\s*$', ln):
            j = i + 1
            while j < len(lines) and not re.match(r'^\)\s*\$?\s*$', lines[j].strip()):
                j += 1
            if j < len(lines):
                # 开头的 $ 保留，去掉 cases( 之后行尾的 $
                head = ln.rstrip()[:-1].rstrip() if ln.rstrip().endswith('$') else ln.rstrip()
                out.append(head)
                for k in range(i+1, j):
                    st = lines[k].strip()
                    indent = lines[k][:len(lines[k])-len(lines[k].lstrip())]
                    if st.startswith('$') and st.endswith('$') and st.count('$') == 2:
                        body = st[1:-1].strip()
                        body = re.sub(r'\s*,\s*l\s*,\s*', ', ', body)
                        out.append(indent + body)
                    elif st == '$':
                        out.append('')
                    else:
                        out.append(lines[k])
                close = lines[j].rstrip()
                if not close.endswith('$'):
                    close = close + ' $'
                out.append(close)
                i = j + 1
                continue
        out.append(ln)
        i += 1
    return '\n'.join(out)


ATOM_R = r'(?:upright\("[^"\n]*"\)|\("[^()\n]*"\)|\"[A-Za-z0-9]+\"|[A-Za-z][A-Za-z0-9]*)'
SCRIPT_R = r'(?:_(?:\{[^}\n]*\}|\([^()\n]*\)|\"[^\"\n]*\"|[A-Za-z0-9]+)|\^(?:\([^()\n]*\)|\{[^}\n]*\}|\"[^\"\n]*\"|[A-Za-z0-9]+))'
TOKEN_RE = re.compile(ATOM_R + r'(?:' + SCRIPT_R + r')+')

def _wrap_prose_seg(seg):
    def rep(m):
        tok = m.group(0)
        if tok.startswith('#'):
            return tok
        return '$' + tok + '$'
    return TOKEN_RE.sub(rep, seg)

def _wrap_script_prose(seg):
    seg = seg.replace('←_R', '$arrow.l.double^R$').replace('→_R', '$arrow.r.double^R$')
    seg = re.sub(r'(?<![A-Za-z0-9$])([A-Za-z]+\([A-Za-z0-9]*\))(_[A-Za-z0-9]+)', r'$\1\2$', seg)
    seg = re.sub(r'(?<![A-Za-z0-9$])cal\(([A-Za-z])\)', r'$cal(\1)$', seg)
    seg = re.sub(r'(?<![A-Za-z0-9$])widehat\(([^()\n]+)\)', r'$hat(\1)$', seg)
    seg = re.sub(r'(?<![A-Za-z0-9$])hat\(([^()\n]+)\)(_[A-Za-z0-9]+)?', lambda m: '$hat(' + m.group(1) + ')' + (m.group(2) or '') + '$', seg)
    seg = re.sub(r'(?<![A-Za-z0-9$])widetilde\(([^()\n]+)\)', r'$tilde(\1)$', seg)
    seg = re.sub(r'(?<![A-Za-z0-9$])overline\(([^()\n]+)\)', r'$overline(\1)$', seg)
    seg = re.sub(r'(?<![A-Za-z0-9$])([A-Za-z])_([A-Za-z0-9])(?![A-Za-z0-9$])', r'$\1_\2$', seg)
    return seg

def _map_lines_stateful(s, fn_prose, fn_math):
    out = []
    in_math = False
    for ln in s.splitlines():
        parts = ln.split('$')
        res = []
        cur = in_math
        for i, part in enumerate(parts):
            if cur:
                res.append(fn_math(part))
            else:
                res.append(fn_prose(part))
            if i < len(parts) - 1:
                res.append('$')
                cur = not cur
        in_math = cur
        out.append(''.join(res))
    return '\n'.join(out)

def wrap_prose_math(s):
    return _map_lines_stateful(s, _wrap_prose_seg, lambda x: x)

GREEK = {
 'α':'alpha','β':'beta','γ':'gamma','δ':'delta','ε':'epsilon','ϵ':'epsilon','ζ':'zeta',
 'η':'eta','θ':'theta','ϑ':'theta','ι':'iota','κ':'kappa','λ':'lambda','μ':'mu','ν':'nu',
 'ξ':'xi','π':'pi','ρ':'rho','σ':'sigma','ς':'sigma','τ':'tau','υ':'upsilon','φ':'phi',
 'ϕ':'phi','χ':'chi','ψ':'psi','ω':'omega','Γ':'Gamma','Δ':'Delta','Θ':'Theta','Λ':'Lambda',
 'Ξ':'Xi','Π':'Pi','Σ':'Sigma','Υ':'Upsilon','Φ':'Phi','Ψ':'Psi','Ω':'Omega',
}

def fix_math_unicode(seg):
    out = []
    for i, ch in enumerate(seg):
        if ch in GREEK:
            name = GREEK[ch]
            nxt = seg[i+1] if i+1 < len(seg) else ''
            out.append(name + (' ' if (nxt.isalnum() or nxt in 'αβγδεζηθικλμνξπρστυφχψω') else ''))
        else:
            out.append(ch)
    seg = ''.join(out)
    seg = re.sub(r'""([\u4e00-\u9fff]+)""', r'"\1"', seg)
    # quote CJK runs that are not already inside "..." strings
    pieces = seg.split('"')
    for idx in range(0, len(pieces), 2):
        pieces[idx] = re.sub(r'[\u4e00-\u9fff]+', lambda m: '"' + m.group(0) + '"', pieces[idx])
    seg = '"'.join(pieces)
    seg = seg.replace('←_R', 'arrow.l.double^R').replace('→_R', 'arrow.r.double^R')
    if '//' in seg:
        seg = seg.split('//', 1)[0]
    seg = re.sub(r'"([^"\n]*)"_\{[^}]*\}', lambda m: '(' + m.group(0).split('}"',1)[0] + '")', seg)
    seg = re.sub(r'"([^"\n]*)"_("[^"\n]*")', r'("\1")_("\2")', seg)
    seg = re.sub(r'"([^"\n]*)"\^("[^"\n]*")', r'("\1")^("\2")', seg)
    return seg

def fix_unicode_math_all(s):
    return _map_lines_stateful(s, lambda x: x, fix_math_unicode)


def wrap_table_cells(s):
    out=[]
    for ln in s.splitlines():
        st=ln.strip()
        if st.startswith('[') and (st.endswith('],') or st.endswith(']')) and '$' not in st:
            if re.search(r'upright\(|[A-Za-z0-9)_]\w|\^|:=|#h\(|←|→', st):
                indent=ln[:len(ln)-len(ln.lstrip())]
                head='[$ '
                tail=' $]' + (',' if st.endswith('],') else '')
                inner=st[1:-2].strip() if st.endswith('],') else st[1:-1].strip()
                inner=re.sub(r'([_*])([A-Za-z0-9]+)\1', r'\2', inner)
                out.append(indent+head+inner+tail)
                continue
        out.append(ln)
    return '\n'.join(out)

def fix_generic(s):
    # #align(center): $...$. -> #align(center)[$...$]
    s = re.sub(r'(?m)^#align\(center\):\s*\$(.*?)\$[.,]?\s*$', r'#align(center)[$\1$]', s)
    # 模型生成的箭头/黑板体残留
    s = re.sub(r'arrow\.l\.rarrow\.double\^R\\\\\.double\[upright\("bb"\)"Z"\]_q', 'arrow.l.r.double^R bb(Z)_q', s)
    s = s.replace('arrow.l.rarrow.double', 'arrow.l.r.double')
    s = s.replace('arrow.r.larrow.double', 'arrow.r.l.double')
    s = s.replace('upright("bb")\\("G")', 'bb(G)').replace('upright("bb")\\("Z")', 'bb(Z)')
    s = s.replace('upright("bb")"G"', 'bb(G)').replace('upright("bb")"Z"', 'bb(Z)')
    s = s.replace('arrow.r.double arrow.l.double^(R)', 'arrow.r.double^R')
    s = s.replace('arrow.l.double arrow.r.double^(R)', 'arrow.l.double^R')
    s = s.replace('arrow.l.from.body(upright("dbl")) upright("overscript")(arrow.l, " ")', 'arrow.l.double')
    s = s.replace('arrow.l.from.body(upright("dbl")) upright("overscript")(arrow.r, " ")', 'arrow.l.double')
    s = s.replace('arrow.l.from.body(upright("dbl"))', 'arrow.l.double')
    s = s.replace('upright("overscript")(arrow.l, " ")', 'arrow.l')
    s = s.replace('upright("overscript")(arrow.r, " ")', 'arrow.r')
    s = re.sub(r'arrow\.l\.from\.body\(dbl\)\s+overscript\((?:leftarrow|rightarrow),\s*" "\s*\)', 'arrow.l.double', s)
    s = re.sub(r'overscript\((leftarrow|rightarrow),\s*" "\s*\)', lambda m: 'arrow.l' if m.group(1)=='leftarrow' else 'arrow.r', s)
    s = re.sub(r'arrow\.l\.from\.body\(dbl\)', 'arrow.l.double', s)
    s = s.replace('overset(?)(=)', '=')
    s = re.sub(r'""([\u4e00-\u9fff]+)""', r'"\1"', s)
    s = re.sub(r'(?: quad){5,}', '', s)
    s = s.replace('$quad//$', '')
    s = re.sub(r'""([A-Za-z0-9]+)""', r'"\1"', s)
    s = re.sub(r'\$_([0-9])\$', r'#sub[\1]', s)
    s = re.sub(r'_(upright\("[^"\n]*"\))', r'_(\1)', s)
    s = re.sub(r'(?m)#\s*$', '', s)
    outm = []
    for ln in s.splitlines():
        st = ln.strip()
        if st.startswith('$') and (st.endswith('$') or st.endswith('$]')) and st.count('$') >= 3 and not re.search(r'[\u4e00-\u9fff]', ln):
            if st.endswith('$]'):
                body = st[1:-2]; tail = '$]'
            else:
                body = st[1:-1]; tail = '$'
            body = body.replace('$', '')
            indent = ln[:len(ln)-len(ln.lstrip())]
            outm.append(indent + '$' + body + tail)
        else:
            outm.append(ln)
    s = '\n'.join(outm)
    s = s.replace('B_upright("sig")', 'B_(upright("sig"))')
    s = s.replace('G^(n+2nm)', 'G^(n + 2 n m)')
    s = s.replace('"1CCA"upright("ro") upright("adv")', '"1CCAadv"')
    s = s.replace('"RSA"upright("adv")', '"RSAadv"')
    s = s.replace('"1CCA"upright("adv")', '"1CCAadv"')
    s = s.replace('#upright("pad")(mod, ', '(mod, ')
    s = re.sub(r'\^\{([^{}\n]*)\}', r'^(\1)', s)
    s = re.sub(r'\[#cite\(<([^>]+)>(?:\s*,\s*<([^>]+)>)?\)\]', lambda m: '[' + m.group(1) + (', ' + m.group(2) if m.group(2) else '') + ']', s)
    # 表格中单元格 ] 后直接跟 $arrow...$ 时补逗号
    s = re.sub(r'\]\s+(\$arrow\.)', r'], \1', s)
    s = s.replace('arrow.random', 'arrow.l.double^R')
    s = s.replace('.triple.long', '.triple')
    s = s.replace('arrow.l.from R', 'arrow.l.double^R').replace('arrow.l.from', 'arrow.l.double')
    s = re.sub(r'([A-Za-z][A-Za-z0-9]*)"([A-Za-z0-9]+)"\.adv\b', r'\1"\2" dot upright("adv")', s)
    s = re.sub(r'([A-Za-z][A-Za-z0-9]*)\.adv\b', r'\1 dot upright("adv")', s)
    s = re.sub(r'\bhat\.([A-Za-z])\b', r'hat(\1)', s)
    s = re.sub(r'#(alpha|beta|gamma|delta|epsilon|lambda|mu|nu|rho|sigma|tau|phi|omega|theta|pi)\b', r'\1', s)
    return s

def chapter_extra(ch, s):
    if ch == 'ch21':
        s = re.sub(r'\$_\{upright\("([^"\n]+)"\)\}\$', r'（\1）', s)
        for n in ['AKE4','AKE3','AKE2','AKE1']:
            s = s.replace(n+'*_"eg"', n+'#sub[eg]')
            s = s.replace(n+'^_', n+'∗').replace(n+'^*', n+'∗').replace(n+'^∗', n+'∗')
            s = s.replace(n+'*', n+'∗')
            s = s.replace(n+'_"eg"', n+'#sub[eg]')
            s = s.replace(n+'∗_"eg"', n+'#sub[eg]')
            s = s.replace(n+'∗#sub[eg]', n+'#sub[eg]')
        s = s.replace('AKE4#sub[eg]', 'AKE4#sub[eg]')
        s = re.sub(r'#theorem\[定理 ([0-9.]+)\]\[', r'#thm("\1")[', s)
        s = re.sub(r'#label\(([0-9.]+)\)', r'#label("\1")', s)
        s = s.replace('xor.opposite', 'xor')
        s = s.replace('I^2CDH', 'I^2 upright("CDH")')
        s = s.replace('$AKE4#sub[eg]$', 'AKE4#sub[eg]')
        s = s.replace('$AKE3#sub[eg]$', 'AKE3#sub[eg]')
        s = s.replace('$AKE2#sub[eg]$', 'AKE2#sub[eg]')
    if ch == 'ch11':
        s = s.replace('$ "SSadv"[A, cal(E)] = 2 dot "SSadv"^*[A, cal(E)]. #upright("footnote")[(11.1)] $', '$ "SSadv"[A, cal(E)] = 2 dot "SSadv"^*[A, cal(E)]. $ (11.1)')
        s = s.replace('\n\n]\n=== 数学细节', '\n\n=== 数学细节')
    if ch == 'ch12':
        s = s.replace('#eqn("12.15")[$ mat(upright("dlog")_g(h), upright("dlog")_g(z);) = mat(1, alpha; beta, gamma)#upright("underbrace")(mat(sigma, tau;), upright("label"): $=: M$). $]',
                      '#eqn("12.15")[$ mat(upright("dlog")_g(h), upright("dlog")_g(z);) = mat(1, alpha; beta, gamma) underbrace(mat(sigma, tau;), "label") =: M. $]')
    if ch == 'ch23':
        s = s.replace('rect(...), // 图 23.4：一个布尔电路（此处按原书插图排入）', '[图 23.4：布尔电路示意],')
        s = s.replace('#box[图 23.4：布尔电路示意]', '[图 23.4：布尔电路示意],')
    if ch == 'ch14':
        s = s.replace('否则输出拒绝\n\n\n该方案是', '否则输出拒绝\n]\n\n该方案是')
    if ch == 'ch23':
        s = s.replace('#box[图 23.4：布尔电路示意]', 'box[图 23.4：布尔电路示意],')
    if ch == 'ch15':
        s = s.replace('e($g_0$, $g_1$)^(#alpha beta tau)', 'e($g_0$, $g_1^(alpha beta tau)$)')
    if ch == 'ch10':
        s = re.sub(r'其中诸 [^，。]*独立均匀分布。', '其中诸 $alpha_i$、$beta_j$、$gamma_(i j)$ 在 $Z_q$ 上独立均匀分布。', s)
        s = s.replace('$g^{alpha_{upright("ij")}$}', '$g^(alpha_(i j))$')
        s = s.replace('$g^{R^{(k₁)}$}', '$g^(R^((k_1)))$').replace('$g^{R^{(k₂)}$}', '$g^(R^((k_2)))$')
        s = s.replace('A = (α_{ij})', 'A = $alpha_(i j)$')
        s = s.replace('n ≤ m。', 'n <= m。').replace('1 ≤ k₁ < k₂ ≤ n', '$1 <= k_1 < k_2 <= n$')
        s = s.replace('_10.22（Z_ₚ 中的抗碰撞性）.*', '*10.22（$Z_p$ 中的抗碰撞性）.*')
    return s


def fix_missing_dollars(s, ch):
    """修复被模型漏掉结尾 $ 的单行公式（限定章节）。"""
    if ch not in ('ch10','ch11','ch12','ch13','ch14','ch15','ch16','ch21','ch22'):
        return s
    L = s.splitlines()
    out = []
    for i, ln in enumerate(L):
        st = ln.strip()
        c = ln.count('$')
        if c == 1 and not st.endswith('$') and st not in ('$','$]',']') and not st.startswith('#'):
            nxt = ''
            for j in range(i+1, len(L)):
                if L[j].strip():
                    nxt = L[j].strip(); break
            if not nxt.startswith('$') and not nxt.startswith('&'):
                ln = ln.rstrip() + ' $'
        elif c == 1 and st.endswith('$') and not st.startswith('$') and not st.startswith('#'):
            ln = ln.rstrip()[:-1].rstrip()
        out.append(ln)
    return '\n'.join(out)

def process(ch):
    p = os.path.join(OUT, ch + '.typ')
    s = open(p, encoding='utf-8').read()
    s = fix_missing_dollars(s, ch)
    s = fix_cases_dollars(s)
    s = s.replace('#arrow("r")', '→').replace('#arrow("l")', '←').replace('#arrow(r)', '→').replace('#arrow(l)', '←')
    s = fix_generic(s)
    s = wrap_table_cells(s)
    s = wrap_prose_math(s)
    s = _map_lines_stateful(s, _wrap_script_prose, lambda x: x)
    s = fix_math_identifiers(s)
    s = fix_unicode_math_all(s)
    s = chapter_extra(ch, s)
    open(p, 'w', encoding='utf-8').write(s)

if __name__ == '__main__':
    chs = sys.argv[1:] or ['ch10','ch11','ch12','ch13','ch14','ch15','ch16','ch21','ch22','ch23']
    for ch in chs:
        process(ch)
