# -*- coding: utf-8 -*-
"""Assemble translated chunk files into pipeline_typst/quaternions/chapters/*.typ."""
import os, re, glob, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from translate import load_segments, OUT, ROOT
from normalize import normalize, apply_math, _math_ids

CH = os.path.join(ROOT, "pipeline_typst", "quaternions", "chapters")
os.makedirs(CH, exist_ok=True)

segs = load_segments()
missing = []
for s in segs:
    files = glob.glob(os.path.join(OUT, s["slug"] + "_*.typ"))
    def key(fn):
        m = re.search(r"_(\d{3})-(\d{3})\.typ$", os.path.basename(fn))
        return int(m.group(1)) if m else 0
    files.sort(key=key)
    if not files:
        missing.append(s["slug"])
        continue
    parts = ['#import "../style.typ": *\n']
    for fn in files:
        t = normalize(open(fn, encoding="utf-8").read().strip())
        if t:
            parts.append(t)
    body = "\n\n".join(parts) + "\n"
    def cjk_quote(b):
        strs = []
        def keep(ms):
            strs.append(ms.group(0)); return f"\x00{len(strs)-1}\x00"
        b = re.sub(r'"[^"]*"', keep, b)
        b = re.sub(r'[\u4e00-\u9fff；：，。、！？]+', lambda m: '"' + m.group(0) + '"', b)
        for i, st in enumerate(strs):
            b = b.replace(f"\x00{i}\x00", st)
        return b
    def _fix_seg(b):
        ps = re.split(r'("[^"]*")', b)
        for k in range(0, len(ps), 2):
            ps[k] = re.sub(r'[\u4e00-\u9fff；：，。、！？]+', lambda m: '"' + m.group(0) + '"', ps[k])
        return _math_ids(''.join(ps))
    def fix_math_spans(t):
        out = []
        in_math = False
        for line in t.split('\n'):
            ps = line.split('$')
            for i, p in enumerate(ps):
                if i > 0:
                    in_math = not in_math
                if in_math:
                    ps[i] = _fix_seg(p)
            # note: toggle parity after each $; above toggles before processing piece i>0 wrong order
            out.append('$'.join(ps))
        return '\n'.join(out)
    # simpler correct toggling
    def fix_math_spans(t):
        out = []
        in_math = False
        for line in t.split('\n'):
            ps = line.split('$')
            if in_math:
                ps[0] = _fix_seg(ps[0])
            for i in range(1, len(ps)):
                in_math = not in_math
                if in_math:
                    ps[i] = _fix_seg(ps[i])
            out.append('$'.join(ps))
        return '\n'.join(out)
    body = fix_math_spans(body)
    body = body.replace('abs(Tr(N)) = {2}$。$', 'abs(Tr(N)) = {2}$。')
    body = body.replace('$]\n$\n"可见"', '$]\n"可见"')
    body = body.replace('(cz + d)', '(c z + d)')
    body = body.replace('quad 对所有 gamma', 'quad "对所有" gamma')
    body = body.replace('Gamma 的阶为 2q 的椭圆循环', 'Gamma "的阶为" 2q "的椭圆循环"')
    body = body.replace('dot.dot', 'dots')
    body = body.replace('\n]$\n', '\n]\n')
    body = body.replace('& 若 B 是除代数；,', '& "若" B "是除代数；",')
    for a,b in [('Ni^sharp','N i^sharp'),('Nj^sharp','N j^sharp'),('Nk^sharp','N k^sharp'),('N1^sharp','N 1^sharp')]:
        body = body.replace(a,b)
    body = body.replace('""由于"$\n\n$R$ 是 Dedekind', '""由于"\n\n$R$ 是 Dedekind')
    body = body.replace('& 若 B 是除环；,', '& "若" B "是除环；",')
    body = body.replace('overset(sgn_Omega, arrow.r) { } { -1, 1 }^Omega', 'arrow.r^(sgn_Omega) { -1, 1 }^Omega')
    body = body.replace('slash H^2_*"。', 'slash H^2_*$。')
    body = body.replace('+ ij)/2', '+ i j)/2')
    body = body.replace('$]\n\n"该元素满足"', '$\n\n"该元素满足"')
    body = body.replace('frac(d g, d z}(z)', 'frac(d g, d z)(z)')
    body = body.replace('$(OS)$', '$(O S)$')
    body = body.replace('t i t l e', 'title')
    body = body.replace('[[提示', '[提示')
    body = body.replace('）。]$', '）。]')
    body = body.replace('"若$]', '"若" ')
    body = re.sub(r'\n\$\s*$', '\n', body)
    body = fix_math_spans(body)
    body = body.replace('t i t l e', 'title')
    body = body.replace("arrow [I']_R\n]\n\"互为逆双射", "arrow [I']_R\n]$\n\"互为逆双射")
    body = body.replace('（[#link("http://creativecommons.org/licenses/by-nc/4.0/")[h t t p://c r e a t i v e c o m m o n s.org/l i c e n s e s/b y-n c/4.0/]]）', '（#link("http://creativecommons.org/licenses/by-nc/4.0/")）')
    body = body.replace('#Stab_', 'op("Stab")_')
    body = body.replace('equiv 0 " (mod " p^e")', 'equiv 0 " (mod " p^e ")"')
    body = body.replace('zeta_F(2s) zeta_F(2s - 1) & """若"" )$B tilde.eq M_2(F)。"', 'zeta_F(2s) zeta_F(2s - 1) & "若" B tilde.eq M_2(F) "。"')
    body = body.replace('& "若 $alpha in O^s h a r p$；",', '& "若" alpha in O^s h a r p "；",')
    body = body.replace('& "若 $F$ 是数域；",', '& "若" F "是数域；",')
    body = body.replace('& "若 $F$ 是函数域。"', '& "若" F "是函数域。"')
    body = body.replace('$ {cal(O)^1 "-$ 共轭类：最优嵌入 " phi: S arrow.r cal(O),\\ S^times_"tors" = 2q} \\', '$ {cal(O)^1 "-" "共轭类：最优嵌入" phi: S arrow.r cal(O), quad S^times_"tors" = 2q} \\')
    body = body.replace('& "若")$]v$ "为实位且在" $B$ "处分歧；",', '& "若" v "为实位且在" B "处分歧；",')
    body = body.replace('& "若" $v$ "为实位且在" $B$ "处分裂；",', '& "若" v "为实位且在" B "处分裂；",')
    body = body.replace('& "若" $v$ "为复位。"', '& "若" v "为复位。"')
    body = body.replace('CC^times times SU(2) & "若" v "为复位。"\n)\n$', 'CC^times times SU(2) & "若" v "为复位。"\n)\n$]')
    body = body.replace('& & "若 " 4 nmid N,', '& "若" 4 nmid N,')
    body = body.replace('0 & "若" 4 | N,"', '0 & "若" 4 | N,')
    body = body.replace('& & "若 " 9 nmid N,', '& "若" 9 nmid N,')
    body = body.replace('0 & "若" 9 | N."', '0 & "若" 9 | N.')
    body = re.sub(r'(?m)^> ', '', body)
    body = body.replace('\n]\n是集合之间的满射。', '\n]$\n是集合之间的满射。')
    body = body.replace('Pl(', 'P l(')
    body = body.replace('(I_2:I_4:I_6:I_(10))', '(I_2, I_4, I_6, I_(10))')
    body = body.replace('(sigma(I_2):sigma(I_4):sigma(I_6):sigma(I_(10)))', '(sigma(I_2), sigma(I_4), sigma(I_6), sigma(I_(10)))')
    open(os.path.join(CH, s["slug"] + ".typ"), "w", encoding="utf-8").write(body)
print("assembled", len(segs) - len(missing), "missing", missing)
