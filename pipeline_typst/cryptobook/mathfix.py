# -*- coding: utf-8 -*-
import re
MATH_WORDS = set("""
cal bold sans upright italic hat bar tilde vec dot ddot over under frac sqrt root sum product integral lim log ln exp sin cos tan cot sec csc max min sup inf det dim gcd mod lcm Pr abs norm floor ceil round lr display script op attach limits scripts accent underline overline strike color text raw sym binom cases mat dif nabla partial oo infty emptyset nothing top bot perp parallel angle degree prime Re Im
in not eq lt gt le ge ne approx equiv subset supset subseteq supseteq union sect without times div plus minus ast star wreath prec succ sim simeq cong propto models vdash dashv mid nmid ni notin exists nexists forall neg land lor lnot and or implies iff mapsto to gets leftarrow rightarrow leftrightarrow uparrow downarrow arrow compose circle square triangle diamond flat natural sharp double tri closed open
NN ZZ RR QQ CC EE OO PP FF GG HH II JJ KK LL MM SS TT UU VV WW XX YY BB DD
alpha beta gamma delta epsilon varepsilon zeta eta theta vartheta iota kappa lambda mu nu xi omicron pi varpi rho varrho sigma varsigma tau upsilon phi varphi chi psi omega
Gamma Delta Theta Lambda Xi Pi Sigma Upsilon Phi Psi Omega
quad space thin med thick wide narrow qed
""".split())

SYMBOL_MAP = {
 'subseteq':'subset.eq','supseteq':'supset.eq','subsetneq':'subset.neq','supsetneq':'supset.neq',
 'neq':'eq.not','geq':'gt.eq','leq':'lt.eq','bmod':'mod',
 'rightarrow':'arrow.r','leftarrow':'arrow.l','leftrightarrow':'arrow.l.r',
 'Rightarrow':'arrow.r.double','Leftarrow':'arrow.l.double','Leftrightarrow':'arrow.l.r.double',
 'iff':'arrow.l.r.double','implies':'arrow.r.double','gets':'arrow.l','mapsto':'arrow.r.bar',
 'cdots':'dots.c','ldots':'dots.h','dots':'dots.h','vdots':'dots.v','ddots':'dots.down',
 'notin':'in.not','oplus':'xor','otimes':'times.circle','infty':'oo','emptyset':'emptyset',
 'quad':'quad','qquad':'wide quad','thinspace':'thin','neg':'not',
}
def fix_math_identifiers(s):
    def proc(seg):
        for k, v in SYMBOL_MAP.items():
            seg = re.sub(r'(?<![A-Za-z.])' + k + r'(?![A-Za-z.])', v, seg)
        strs = []
        def keep(m):
            strs.append(m.group(0)); return f'\x02{len(strs)-1}\x03'
        seg2 = re.sub(r'"[^"]*"', keep, seg)
        hexes = []
        def keephex(m):
            if re.search('[a-f]', m.group(0)):
                hexes.append('"' + m.group(0) + '"')
                return f'\x04{len(hexes)-1}\x05'
            return m.group(0)
        seg2 = re.sub(r'(?<![A-Za-z0-9_])[0-9a-f]{6,}(?![A-Za-z0-9_])', keephex, seg2)
        def rep(m):
            w = m.group(0)
            if w in MATH_WORDS or len(w) <= 1: return w
            return f'upright("{w}")'
        seg2 = re.sub(r'(?<![A-Za-z0-9.])[A-Za-z][A-Za-z0-9]*(?![A-Za-z0-9.])', rep, seg2)
        for i, st in enumerate(strs):
            seg2 = seg2.replace(f'\x02{i}\x03', st)
        for i, st in enumerate(hexes):
            seg2 = seg2.replace(f'\x04{i}\x05', st)
        return seg2
    parts = s.split('$')
    for i in range(1, len(parts), 2):
        parts[i] = proc(parts[i])
    for i in range(0, len(parts), 2):
        parts[i] = re.sub(r'upright\("([^"]*)"\)', r'\1', parts[i])
    return '$'.join(parts)
