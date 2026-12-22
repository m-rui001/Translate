# -*- coding: utf-8 -*-
"""Normalize translated chunk text: equation tags, stray TeX/Unicode, common model typos."""
import re

KNOWN = set("""alpha beta gamma delta epsilon varepsilon zeta eta theta vartheta iota kappa lambda mu nu xi pi rho sigma tau upsilon phi varphi chi psi omega
Gamma Delta Theta Lambda Xi Pi Sigma Phi Psi Omega
in times arrow op tilde subset supset angle dots otimes oplus cdots slash sup sub integral backslash compose pm mp product Stab PSU img codiff Cls Gen Ram Ver Typ PIdl Idl discrd tensor union inter sect union.big inter.big intersection notdiv nmid chevron diamond overline if mapsto ne sqrt sum quad plus det mat rad equiv dot ge square minus infinity disc le tau setminus dagger mid cdot perp frac sect cdots norm eq approx prop parallel divides emptyset forall exists not and or iff implies to
sin cos tan cot sec csc arcsin arccos arctan sinh cosh tanh log ln exp lim max min sup inf gcd lcm mod abs floor ceil round root binom cases vec text bold italic upright cal frak bb hat bar overline underline overbrace underbrace accent attach script sscript display inline limits
trd nrd End Aut Hom Mat tr dim deg ker im coker rank sgn spec Proj Sym Alt Pic Br Gal Norm Tr Res Ind Cor Frob Cl Cliff Clf Nm Tens GL SL PGL PSL SO SU Sp Spin O ord id vol inv pr isom codim ann char spl red
RR CC QQ ZZ NN FF HH PP
hspace vspace sym acting cong simeq neq leq geq""".split())

def apply_math(t, fn):
    """Apply fn to each $...$ math body, respecting alternating $ delimiters."""
    parts = t.split('$')
    if len(parts) < 3:
        return t
    out = [parts[0]]
    for i in range(1, len(parts), 2):
        body = parts[i]
        out.append('$' + fn(body) + '$')
        if i + 1 < len(parts):
            out.append(parts[i + 1])
    return ''.join(out)

def _math_ids(body):
    strings = []
    def keep(m):
        strings.append(m.group(0))
        return f"\x00{len(strings)-1}\x00"
    body = re.sub(r'"[^"]*"', keep, body)
    def rep(mt):
        tok = mt.group(0)
        base = tok.split('.')[0]
        if len(base) <= 1 or base in KNOWN or base.startswith('#'):
            return tok
        return ' '.join(base) + tok[len(base):]
    body = re.sub(r'#[A-Za-z]+', keep, body)
    body = re.sub(r'[A-Za-z]+(?:\.[A-Za-z]+)*', rep, body)
    for i, st in enumerate(strings):
        body = body.replace(f"\x00{i}\x00", st)
    return body

def _math_parens(body):
    if body.count('(') > body.count(')'):
        body += ')' * (body.count('(') - body.count(')'))
    return body


def fix_raw_eqn(t):
    out = []
    i = 0
    pat = re.compile(r'#eqn\("([^"]+)"\)\[')
    while True:
        m = pat.search(t, i)
        if not m:
            out.append(t[i:]); break
        out.append(t[i:m.end()])
        j = m.end()
        k = j
        while k < len(t) and t[k].isspace():
            k += 1
        if k < len(t) and t[k] == '$':
            i = m.end(); continue
        # find matching ]
        depth = 1
        p = j
        while p < len(t) and depth > 0:
            if t[p] == '[': depth += 1
            elif t[p] == ']': depth -= 1
            p += 1
        body = t[j:p-1]
        if 'table(' in body:
            out.append(body + ']')
        else:
            out.append('$ ' + body.strip() + ' $]')
        i = p
    return ''.join(out)


def repair_odd_lines(t):
    out = []
    for line in t.split('\n'):
        if line.count('$') % 2 == 1 and not re.match(r'^\s*#', line):
            parts = line.split('$')
            for i in range(1, len(parts), 2):
                seg = parts[i]
                idx = next((j for j, ch in enumerate(seg) if '\u4e00' <= ch <= '\u9fff'), None)
                if idx is not None:
                    parts[i] = seg[:idx] + '$ ' + seg[idx:]
                    break
            line = '$'.join(parts)
        out.append(line)
    return '\n'.join(out)

def fix_cases_all(t):
    res = []
    i = 0
    while True:
        k = t.find('cases(', i)
        if k < 0:
            res.append(t[i:]); break
        res.append(t[i:k])
        j = k + len('cases(')
        depth = 1
        p = j
        while p < len(t) and depth > 0:
            if t[p] == '(': depth += 1
            elif t[p] == ')': depth -= 1
            p += 1
        inner = t[j:p-1]
        inner = inner.replace(';', ',')
        inner = re.sub(r',\s*(?=(?:&|if\b|"if|"若|"其他|"否则|"otherwise))', ' & ', inner)
        res.append('cases(' + inner + ')')
        i = p
    return ''.join(res)


FUNCS = ['hat','tilde','bar','overline','sqrt','mathfrak','mathcal','mathbb','mathrm','mathbf','text','operatorname','op','bb','cal','frak','norm','abs','vec','dot','ddot']

def conv_braces(t):
    # convert \cmd{...} to cmd(...) repeatedly, supporting nesting
    i = 0
    out = []
    while i < len(t):
        if t[i] == '\\':
            m = re.match(r'\\([A-Za-z]+)\{', t[i:])
            if m:
                cmd = m.group(1)
                if cmd in ('frac','dfrac','tfrac','binom'):
                    # two brace args
                    p = i + len(m.group(0))
                    depth = 1; j = p
                    while j < len(t) and depth:
                        if t[j] == '{': depth += 1
                        elif t[j] == '}': depth -= 1
                        j += 1
                    arg1 = conv_braces(t[p:j-1])
                    k = j
                    while k < len(t) and t[k].isspace(): k += 1
                    if k < len(t) and t[k] == '{':
                        depth = 1; q = k + 1
                        while q < len(t) and depth:
                            if t[q] == '{': depth += 1
                            elif t[q] == '}': depth -= 1
                            q += 1
                        arg2 = conv_braces(t[k+1:q-1])
                        out.append(('frac' if cmd != 'binom' else 'binom') + '(' + arg1 + ', ' + arg2 + ')')
                        i = q; continue
                if cmd in FUNCS:
                    p = i + len(m.group(0))
                    depth = 1; j = p
                    while j < len(t) and depth:
                        if t[j] == '{': depth += 1
                        elif t[j] == '}': depth -= 1
                        j += 1
                    arg = conv_braces(t[p:j-1])
                    if cmd in ('mathfrak',): out.append('frak(' + arg + ')')
                    elif cmd in ('mathcal',): out.append('cal(' + arg + ')')
                    elif cmd in ('mathbb',): out.append('bb(' + arg + ')')
                    elif cmd in ('mathrm','text'): out.append('"' + arg + '"')
                    elif cmd == 'mathbf': out.append('bold(' + arg + ')')
                    elif cmd == 'operatorname': out.append('op("' + arg + '")')
                    else: out.append(cmd + '(' + arg + ')')
                    i = j; continue
        out.append(t[i]); i += 1
    return ''.join(out)

def normalize(t: str) -> str:
    t = repair_odd_lines(t)
    # 1. equation numbers written as math tags `$ ... $ <1.2.3>`
    t = re.sub(r'(?s)(?<!\$)\$\s*\n([^$]*?)\n\$\s*<(\d+\.\d+\.\d+)>',
               lambda m: f'#eqn("{m.group(2)}")[$\n{m.group(1)}\n$]', t)
    t = re.sub(r'\$([^$\n]+)\$\s*<(\d+\.\d+\.\d+)>',
               lambda m: f'#eqn("{m.group(2)}")[${m.group(1)}$]', t)
    t = re.sub(r'\s*<(\d+\.\d+\.\d+)>', '', t)

    # LaTeX display tags / delimiters
    t = re.sub(r'\\\[\s*(.*?)\s*\\tag\{([^}]*)\}\s*\\\]', lambda m: '#eqn("' + m.group(2) + '")[$ ' + m.group(1).strip() + ' $]', t, flags=re.S)
    t = t.replace(r'\[', '$').replace(r'\]', '$')
    t = conv_braces(t)
    # latex commands
    t = re.sub(r'\\operatorname\{([^}]*)\}', r'op("\1")', t)
    t = re.sub(r'\\text\{([^}]*)\}', r'"\1"', t)
    t = re.sub(r'\\mathbb\{([^}]*)\}', r'bb(\1)', t)
    t = t.replace(r'\acting', 'arrow.cw')
    t = t.replace('angle.l', 'chevron.l').replace('angle.r', 'chevron.r')
    t = t.replace('tilde.to', 'tilde.eq').replace('op.plus', 'plus').replace('op.minus', 'minus').replace('op.times', 'times')
    t = t.replace('dots.plus', 'dots.h.c').replace('dots.op', 'dots.h.c').replace('dots.times', 'dots.h.c').replace('times.cdot', 'times dots.h.c times')
    t = t.replace('not.divides', 'divides.not').replace('tilde.arrow', 'tilde.eq').replace('tilde.to', 'tilde.eq')
    t = t.replace('"Stab"_"P S U(1,1)(0)', 'op("Stab")_(op("PSU")(1,1))(0)')
    t = t.replace('normal.subgroup', 'normal').replace('s t a c k.rel.harpoon.r.t.long', 'arrow.r').replace('stack.rel.harpoon.r.t.long', 'arrow.r')
    t = re.sub(r'"Stab"_"PSU\(1,1\)\(0\)', 'op("Stab")_(op("PSU")(1,1))(0)', t)
    t = re.sub(r'"Stab"_"P S U\(1,1\)\(0\)', 'op("Stab")_(op("PSU")(1,1))(0)', t).replace('arrow.r.op', 'arrow.r').replace('arrow.d ', 'arrow.b ').replace('times.quad', 'times quad')
    t = t.replace('not.subset', 'subset.not').replace('not.in', 'in.not').replace('frac(R)', 'op("Frac")(R)')
    t = t.replace('notsubset.eq', 'subset.eq.not').replace('notsupset.eq', 'supset.eq.not').replace('plus.bb', 'plus bb').replace('t i t l e', 'title').replace('Pι', 'P iota')
    t = re.sub(r'`([^`\n]+)`', r'$\1$', t)
    t = re.sub(r'\$_', r'$""_', t)
    t = t.replace('`', '')
    t = re.sub(r'<label\("([^"]+)"\)>', r'<\1>', t)
    t = t.replace('℘', 'wp').replace('{"Clf"}', 'Clf').replace('& 否则', '& "否则"')
    t = t.replace('ﬁ', 'fi').replace('ﬂ', 'fl').replace('ﬀ', 'ff').replace('ﬃ', 'ffi').replace('ﬄ', 'ffl')
    t = t.replace('arrow.r.t', 'arrow.r').replace('arrow.rilde', 'arrow.r').replace('implied.by', '"implied by"')
    t = t.replace('op("Pl}', 'op("Pl")').replace('op("P l}', 'op("Pl")')
    t = t.replace('abs( )', 'abs(" ")').replace('abs()', 'abs(" ")')
    t = t.replace('frac(-2,-37,bb(Q))', '(-2, -37 | bb(Q))')
    t = t.replace('tilde.eq.r', 'tilde.eq').replace('tilde.r', 'tilde.eq').replace('sup.eq', 'supset.eq').replace('sub.eq', 'subset.eq').replace('not.eq', 'ne')
    t = re.sub(r'frac\(([^()]*(?:\([^()]*\)[^()]*)*)\)\}\{([^{}]*)\}', r'frac(\1, \2)', t)
    t = re.sub(r'frac\(([^()]*(?:\([^()]*\)[^()]*)*)\}\{([^{}]*)\}', r'frac(\1, \2)', t)
    t = re.sub(r'text\{([^}]*)\}', r'"\1"', t)
    t = t.replace('$$', '$').replace(', &', ' &').replace('overline( )', 'overline(" ")').replace('overline()', 'overline(" ")')
    t = t.replace('<gmail.com>', 'gmail.com')
    t = re.sub(r'op\("([A-Za-z]+)\)', r'op("\1")', t)
    t = re.sub(r'\\([A-Za-z]+)', r'\1', t)
    for a, b in [('subseteq','subset.eq'),('supseteq','supset.eq'),('subsetneq','subsetneq'),('supsetneq','supsetneq'),('simeq','simeq'),('vee','vee'),('wedge','wedge'),('infty','infinity'),('ldots','dots'),('qquad','quad quad'),('nmid','nmid')]:
        t = t.replace(a, b)
    for w in ['bigl', 'bigr', 'Bigl', 'Bigr', 'left', 'right']:
        t = t.replace(w, '')
    t = t.replace('triangle.l.eqq', 'normal').replace('triangle.l.eq', 'normal')

    t = re.sub(r'(?<![A-Za-z0-9._%+-])([A-Za-z0-9._%+-]+)@([A-Za-z0-9.-]+\.[A-Za-z]{2,})', r'\1\\@\2', t)
    t = t.replace(r'\(', '$').replace(r'\)', '$')
    t = t.replace('direct-sum', 'oplus').replace('arrow.r.eq', 'tilde.eq')
    t = re.sub(r'chevron\.l\.eqq', 'normal', t)
    t = re.sub(r'op\("([^"\}]*)\}', r'op("\1")', t)
    # raw eqn content without $ (simple, no nested brackets)
    t = re.sub(r'#eqn\("([^"]+)"\)\[\s*\n?([^$\[\]]+?)\s*\]', lambda m: '#eqn("' + m.group(1) + '")[$ ' + m.group(2).strip() + ' $]', t)
    t = re.sub(r'\$([^$\n]+)\$\s*#eqn\("([^"]+)"\)', lambda m: '#eqn("' + m.group(2) + '")[$' + m.group(1) + '$]', t)
    # 1b. normalize all #eqn calls to closed form #eqn("num")[$ ... $]
    # eqn with raw math content (no $)
    t = re.sub(r'#eqn\("([^"]+)"\)\[\s*([^$\[\]]*?)\s*\]', lambda m: '#eqn("' + m.group(1) + '")[$ ' + m.group(2).strip() + ' $]', t)
    def fix_eqn(m):
        return '#eqn("' + m.group(1) + '")[$' + m.group(2).strip() + '$]'
    t = re.sub(r'#eqn\("([^"]+)"\)\[\s*\$(.*?)\$\s*\]?', fix_eqn, t, flags=re.S)

    t = re.sub(r'(#(?:thm|lem|prop|cor|defn|ex|rem|crit)\([^\n]*?\)\[)\$(?:\n)?(?=[\u4e00-\u9fff])', r'\1', t)
    t = fix_raw_eqn(t)
    # close dangling inline math before Chinese text
    # close dangling inline math: $X followed by CJK or Chinese punctuation
    t = re.sub(r'\$([A-Za-z][A-Za-z0-9]*)\s+(?=[\u4e00-\u9fff])', r'$\1$ ', t)
    t = re.sub(r'\$([A-Za-z][A-Za-z0-9]*)(?=[，。；：、])', r'$\1$', t)
    # 2-5 math-only fixes
    t = apply_math(t, lambda b: b.replace(' // ', ' slash ').replace('//', ' slash ').replace('*/', '* slash ').replace('\\ ', 'backslash ').replace('<=', 'le').replace('>=', 'ge').replace('!=', 'ne').replace('=>', 'arrow.r.double').replace('->', 'arrow.r'))
    t = apply_math(t, lambda b: re.sub(r'\^times\^(\d+)', r'^(times \1)', b))
    t = apply_math(t, lambda b: re.sub(r'\^times(\d+)', r'^(times \1)', b))
    t = apply_math(t, lambda b: re.sub(r'\^\{times\^(\d+)\}', r'^{times \1}', b))
    t = apply_math(t, lambda b: re.sub(r'(?<![\w"])if(?![\w"])', '"if"', b))
    t = apply_math(t, _math_parens)
    t = apply_math(t, lambda b: b.replace('[[', '[ [').replace(']]', '] ]'))
    # display math tagged with #label("num")
    def fix_lab(m):
        body = m.group(1).rstrip().rstrip(',')
        return '#eqn("' + m.group(2) + '")[$\n' + body.strip() + '\n$]'
    t = re.sub(r'\$\n(.*?)#label\("([^"]+)"\)\s*\n\$', fix_lab, t, flags=re.S)
    t = t.replace('\#label("', '#label("')
    def math_cjk(b):
        strs = []
        def keep(ms):
            strs.append(ms.group(0)); return f"\x00{len(strs)-1}\x00"
        b = re.sub(r'"[^"]*"', keep, b)
        b = re.sub(r'[\u4e00-\u9fff]+', lambda m: '"' + m.group(0) + '"', b)
        for i, st in enumerate(strs):
            b = b.replace(f"\x00{i}\x00", st)
        return b
    t = apply_math(t, math_cjk)
    t = apply_math(t, lambda b: re.sub(r'(?<=[A-Za-z])(?=[0-9])', ' ', b))
    t = apply_math(t, _math_ids)
    # escape literal # inside math (cardinality notation)
    t = apply_math(t, lambda b: re.sub(r'(?<!\\)#', r'\\#', b))
    t = t.replace('""_(', '"_( ').replace('""^(', '"^( ')
    t = re.sub(r'(#(?:thm|lem|prop|cor|defn|ex|rem|crit)\([^\n]*?\)\[)\$(?:\n)?(?=[\u4e00-\u9fff])', r'\1', t)
    t = re.sub(r'\]\s*\[\s*\]', ']', t)
    t = t.replace(' # ', ' \\# ')
    t = fix_cases_all(t)

    # strip emphasis stars from heading lines
    t = '\n'.join(re.sub(r'^(=+\s*)(.*)$', lambda m: m.group(1) + m.group(2).replace('*', '').strip(), ln) if re.match(r'^=+\s', ln) else ln for ln in t.split('\n'))
    # 6. bracket cleanup outside math: drop stray ']', close env before explicit proof
    lines = []
    depth = 0
    in_math = False
    for line in t.split('\n'):
        if re.match(r'^\s*\*证明[.。]\*', line) and depth > 0:
            lines.append(']' * depth)
            lines.append('')
            depth = 0
        buf = []
        for ch in line:
            if ch == '$':
                in_math = not in_math
                buf.append(ch)
            elif not in_math:
                if ch == '[':
                    depth += 1
                    buf.append(ch)
                elif ch == ']':
                    if depth > 0:
                        depth -= 1
                        buf.append(ch)
                    # else drop stray ']'
                else:
                    buf.append(ch)
            else:
                buf.append(ch)
        lines.append(''.join(buf))
    t = '\n'.join(lines)
    t = re.sub(r'(?m)\]\s*\]\$$', ']', t)
    t = re.sub(r'\]\s*\[\s*\]', ']', t)
    t = re.sub(r'\\#(thm|lem|prop|cor|defn|ex|rem|crit|fig|exer|eqn|idxentry|bibentry|footnote|h)\b', r'#\1', t)
    t = re.sub(r'\$([^$\n]+)\$\s*#h\(([0-9]+\.[0-9]+\.[0-9]+)\)\$?', lambda m: '#eqn("' + m.group(2) + '")[$' + m.group(1) + '$]', t)
    t = re.sub(r'\$([^$\n]+)\$\s*#h\(([0-9]+\.[0-9]+\.[0-9]+)\)\$?', lambda m: '#eqn("' + m.group(2) + '")[$' + m.group(1) + '$]', t)
    t = re.sub(r'\]\s*\[\s*(\$[^$]*\$)\s*\]', lambda m: ' \\ ' + m.group(1) + ']', t)
    # unquote CJK in text segments (outside math)
    def unquote_text(t):
        parts = t.split('$')
        for i in range(0, len(parts), 2):
            parts[i] = re.sub(r'"([^"\n]*[\u4e00-\u9fff][^"\n]*)"', r'\1', parts[i])
        return '$'.join(parts)
    t = unquote_text(t)
    # merge double bracket eqn
    t = re.sub(r'#eqn\("([^"]+)"\)\[(\$[^$]*\$)\]\s*\[(\$[^$]*\$)\]', lambda m: '#eqn("' + m.group(1) + '")[' + (m.group(2) if not m.group(3).strip().strip('$').strip() else m.group(2) + ' \\ ' + m.group(3)) + ']', t)
    t = re.sub(r'([。，；：！？])\$\]', r'\1]', t)
    t = t.replace('t i t l e', 'title')
    t = t.replace('& 否则', '& "否则"')
    t = t.replace('square$$', 'square$')
    t = t.replace('not.cong', 'ne')
    t = re.sub(r'text\(([^()"]*[\u4e00-\u9fff][^()"]*)\)', lambda m: 'text("'+m.group(1)+'")', t)
    t = re.sub(r'#eqn\("([^"]+)"\)\[\s*\$\$\s*\]', r'#eqn("\1")[]', t)
    return t
