# -*- coding: utf-8 -*-
"""Convert TeXmacs sources of DeVoe Thermodynamics (retypeset) to Chinese Typst."""
import os, re, sys, json, glob, argparse, shutil, unicodedata
from tmparse import Node, load_tm, parse, get_body
from macros import build_macros, expand, MATH_TAGS

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
SRCDIR = os.path.join(ROOT, 'work', 'typst', 'thermochem', 'raw', 'src')
TMSRC = os.path.join(SRCDIR, 'src')
IMGDIR = os.path.join(SRCDIR, 'src')
OUTDIR = os.path.join(ROOT, 'pipeline_typst', 'thermochem')
FIGDIR = os.path.join(OUTDIR, 'figures')
CACHE_PATH = os.path.join(ROOT, 'work', 'typst', 'thermochem', 'translated', 'zh.json')

MACROS = build_macros(os.path.join(TMSRC, 'style-bk.ts'))

FUNCS={'ln','log','exp','lim','max','min','sin','cos','tan','det','sgn','erf','supp','inf'}
SYMS = {
 'circ':'°','Delta':'Δ','mu':'μ','partial':'∂','ast':'∗','cdot':'⋅','gamma':'γ',
 'nu':'ν','xi':'ξ','phi':'φ','rightarrow':'→','alpha':'α','infty':'∞','times':'×',
 'pm':'±','epsilon':'ε','kappa':'κ','rho':'ρ','ne':'≠','neq':'≠','gtr':'>','less':'<','le':'≤','ge':'≥','approx':'≈',
 'tau':'τ','omega':'ω','vartheta':'ϑ','rightleftharpoons':'⇌','up-delta':'Δ',
 'cdots':'⋯','pi':'π','langle':'⟨','rangle':'⟩','ge':'≥','theta':'θ','neq':'≠',
 'le':'≤','comma':',','ldots':'…','delta':'δ','mathLaplace':'ℒ','leq':'≤','geq':'≥',
 'copyright':'©','nosymbol':'','nobracket':'','bar':'̄','b-E':'𝐄','b-p':'𝐩',
 'b-B':'𝐁','b-m':'𝐦','minuso':'⊖','bullet':'•','gg':'≫','beta':'β','Omega':'Ω',
 'Pi':'Π','locus':'','nocomma':'','dot':'˙','dddot':'⃛','dotprod':'•',
}
# special upright symbols used as macros
MATH_SYM_MACROS = {
 'st':'^°', 'Del':'Δ', 'eq':'_"eq"', 'sys':'_"sys"', 'sur':'^"sur"', 'gas':'" (g)"',
 'liquid':'" (l)"', 'solid':'" (s)"', 'sln':'" (sln)"', 'sol':'" (sol)"',
 'mix':'" (mix)"', 'dil':'" (dil)"', 'rxn':'" (rxn)"', 'mol':'"mol"',
 'per':'^(-1)', 'aph':'^α', 'aphp':"^(α')", 'bph':'^β', 'gph':'^γ',
 'inactive':'', 'phantom':'',
}

def sym_text(name):
    if name in SYMS: return SYMS[name]
    if name.startswith('#'):
        try:
            cp=int(name[1:],16)
            if cp==0x9e: return 'đ'
            return chr(cp)
        except Exception:
            return ''
    try:
        return unicodedata.lookup(name)
    except Exception:
        pass
    # common greek fallbacks
    greek={'alpha':'α','beta':'β','gamma':'γ','Gamma':'Γ','delta':'δ','Delta':'Δ','epsilon':'ε',
      'zeta':'ζ','eta':'η','theta':'θ','vartheta':'ϑ','iota':'ι','kappa':'κ','lambda':'λ',
      'mu':'μ','nu':'ν','xi':'ξ','pi':'π','rho':'ρ','sigma':'σ','tau':'τ','upsilon':'υ',
      'phi':'φ','chi':'χ','psi':'ψ','omega':'ω','Omega':'Ω'}
    return greek.get(name, name)

def mtext_clean(t):
    t=t.replace('\x9e','đ').replace('\r',' ').replace('\n',' ')
    t=t.replace('*',' ')
    t=re.sub(r'\s+',' ',t)
    return t

MATH_TEXT_TR = [
 ('Molar volume','摩尔体积'),('Specific volume','比体积'),('heat capacity','热容'),
 ('amount of substance','物质的量'),('closed system','封闭系统'),('open system','敞开系统'),
 ('pressure','压力'),('volume','体积'),('amount','量'),('solvent','溶剂'),('solute','溶质'),
 ('length','长度'),('second','秒'),('third','第三'),('field','场'),('graphite','石墨'),
 ('rhombic','斜方'),('white','白'),('calcite','方解石'),('benzene','苯'),('α-quartz','α-石英'),
 ('and','与'),('gas','气'),('liquid','液'),('solid','固'),
]
def tr_math_text(s):
    for a,b in MATH_TEXT_TR:
        s=s.replace(a,b)
    return s

def esc_math_string(s):
    return s.replace('\\','\\\\').replace('"','\\"')

def fix_scripts(s):
    # 去掉上下标前的多余空格，使上下标紧跟其基底
    s=re.sub(r'\s+([\^_])\(', r'\1(', s)
    s=re.sub(r'\s+([\^_])([A-Za-z0-9°])', r'\1\2', s)
    # 表达式开头没有基底时，使用 Typst 的 super/sub 内容标号
    m=re.match(r'^([\^_])(?:\(([^()]*)\)|([A-Za-z0-9°]+)|(\"[^\"]+\"))', s)
    if m:
        kind='super' if m.group(1)=='^' else 'sub'
        content=m.group(2) or m.group(3) or (m.group(4)[1:-1] if m.group(4) else '')
        return '#%s[%s]'%(kind,content)+s[m.end():]
    return s

class MathConv:
    def __init__(self, text_tr=None):
        self.text_tr = text_tr or {}
    def m(self, n):
        return self._m(n)
    def text_of(self, nodes):
        """Convert nodes inside <text|...> to Typst math, keeping nested math unquoted."""
        out=[]; buf=[]
        def flush():
            if buf:
                s=''.join(buf); buf.clear()
                if s:
                    out.append('"'+esc_math_string(tr_math_text(s))+'"')
        for n in nodes:
            if n.kind=='text':
                buf.append(mtext_clean(n.text))
            elif n.kind=='sym':
                # symbols like \circ inside text -> unicode (may be quoted if ascii)
                s=sym_text(n.name)
                buf.append(s)
            elif n.kind in ('tag','block'):
                if n.name in ('math','rsub','rsup','rprime','frac','dfrac','tfrac','pd','Pd','dbar','dvar',
                              'around','around*','big','sqrt','chem','text','tx','wide','with','st','Del',
                              'Delsub','fug','g','G','K','P','m','V','A','B','subs','sups','timesten',
                              'lsup','rsupout','above','below','space','eq','sys','sur','f','pha','gas','liquid'):
                    flush()
                    out.append(self.m(n))
                else:
                    flush(); out.append(self.m(n))
            else:
                pass
        flush()
        if not out: return '""'
        res=' '.join(out)
        return res
    def _m(self, n):
        if n is None: return ''
        if isinstance(n, list):
            res=''
            for x in n:
                t=self.m(x)
                if not t: continue
                if not res: res=t
                elif t.startswith(('_','^',"'")): res+=t
                else: res+=' '+t
            return res
        if n.kind=='text':
            t=mtext_clean(n.text).replace(',', '","')
            t=re.sub(r'[A-Za-z]{2,}', lambda m: m.group(0) if m.group(0) in FUNCS else '"'+m.group(0)+'"', t)
            return t
        if n.kind=='sym':
            s=sym_text(n.name)
            if s in ('',):
                return ''
            if s in ('Δ','α','β','γ','μ','ν','ξ','π','ρ','τ','φ','ω','θ','ε','κ','ϑ','Ω','Π','∂','∞','→','⇌','⟨','⟩','⋅','×','±','≠','≈','≥','≤','…','⋯','°','∗','ℒ','©','⊖','•','≫','δ','Γ','𝛷','𝛱'):
                return s
            return s
        name=n.name; args=n.args or []
        if name in ('subindex','index','subsubindex','index-complex','index-line','glossary','glossary-line','glossary-explain','label','eq-number','border','hidden-binding','note-inline','note-ref','no-break','assign','locus'):
            return ''
        def a(i):
            return self.m(args[i]) if i < len(args) else ''
        if name in ('math',):
            return self.m(args[0]) if args else ''
        if name in ('text','tx'):
            return self.text_of(args[0]) if args else '""'
        if name=='rsub':
            c=a(0).strip()
            if not c: return ''
            if c.startswith('^(') and c.endswith(')'): c=c[2:-1]
            if c.startswith('_(') and c.endswith(')'): c=c[2:-1]
            if re.fullmatch(r'[A-Za-z0-9]+', c): return '_'+c
            if re.fullmatch(r'"[^"]+"', c): return '_'+c
            return '_('+c+')'
        if name=='rsup':
            c=a(0).strip()
            if not c: return ''
            if c=='°': return '°'
            if c.startswith('^(') and c.endswith(')'): c=c[2:-1]
            if c.startswith('_(') and c.endswith(')'): c=c[2:-1]
            if re.fullmatch(r'[A-Za-z0-9°]+', c): return '^'+c
            if re.fullmatch(r'"[^"]+"', c): return '^'+c
            return '^('+c+')'
        if name=='rsupout':
            c=a(0).strip()
            return '^('+c+')'
        if name=='lsup':
            c=a(0).strip()
            return '#super['+c+']'
        if name=='rprime':
            # arg is usually '
            c=a(0).strip()
            if not c: return "'"
            return c
        if name in ('frac','dfrac','tfrac','frac*'):
            num=a(0).strip(); den=a(1).strip() if len(args)>1 else ''
            if not num and not den: return ''
            if not num: return den
            if not den: return num
            return 'frac('+fix_scripts(num)+', '+fix_scripts(den)+')'
        if name=='sqrt':
            c=a(0)
            res='sqrt('+c+')'
            if len(args)>1:
                extra=self.m(args[1]).strip()
                if extra: res+=' '+extra
            return res
        if name in ('around','around*'):
            l=a(0); mid=a(1) if len(args)>1 else ''; r=a(2) if len(args)>2 else ''
            l=l.strip(); r=r.strip()
            if l=='' and r=='|': r='|'
            return '('+mid+')' if (l=='(' and r==')') else (l+mid+r)
        if name=='big':
            op=a(0).strip()
            return {'sum':'∑','int':'∫','prod':'∏','oint':'∮'}.get(op, op)
        if name in ('pd','Pd'):
            num=a(0); den=a(1); const=a(2) if len(args)>2 else ''
            if name=='pd':
                res='(∂'+num+' / ∂'+den+')'
            else:
                res='(frac(∂'+num+', ∂'+den+'))'
            if const.strip(): res+='_('+const+')'
            return res
        if name in ('bpd','bPd'):
            num=a(0); den=a(1); const=a(2) if len(args)>2 else ''
            if name=='bpd':
                res='[∂'+num+' / ∂'+den+']'
            else:
                res='[frac(∂'+num+', ∂'+den+')]'
            if const.strip(): res+='_('+const+')'
            return res
        if name=='dvar':
            return 'd '+a(0)
        if name=='dbar':
            return 'đ '+a(0)
        if name=='dif':
            return 'd'
        if name in ('dq','dQ','dw'):
            return 'đ '+name[1]
        if name in ('chem','chemspec'):
            return self.m(args[0]) if args else ''
        if name in ('with','resize','move','dilate','specific','inactive','surround'):
            return self.m(args[-1]) if args else ''
        if name in ('space','separating-space','hspace','vspace','vspace*'):
            return 'thin'
        if name=='wide':
            c=a(0); acc=a(1).strip() if len(args)>1 else ''
            if acc in ('bar','¯','\u0304'): return c+'̄'
            if acc in ('dot','˙'): return c+'̇'
            if acc in ('dddot','⃛'): return c+'⃛'
            if acc in ('tilde','~'): return c+'̃'
            return c
        if name=='timesten':
            return '× 10^('+a(0)+')'
        if name=='above':
            b=a(1) if len(args)>1 else ''
            return '=' if b.strip()=='=' else (a(0)+' '+b)
        if name=='below':
            base=a(0); lim=a(1) if len(args)>1 else ''
            return base+'_'+lim if False else base+'_('+lim+')'
        if name=='rsupout':
            return '^('+a(0)+')'
        if name=='chem':
            return self.m(args[0]) if args else ''
        if name=='tabular' or name=='tabular*' or name=='tformat' or name=='table':
            rows=extract_table_rows(n)
            parts=[]
            for row in rows:
                cells=[self.m(c) for c in row]
                parts.append(' quad '.join(x for x in cells if x.strip()))
            return ' ; '.join(parts)
        if name in MATH_SYM_MACROS:
            return MATH_SYM_MACROS[name]
        if name in ('A','B','C'):
            return '_'+name
        if name=='m':
            return '_"m"'
        if name=='E':
            return '^"E"'
        if name=='f':
            return '_"f"'
        if name=='fug':
            return 'f'
        if name=='g':
            return 'γ'
        if name=='G':
            return 'Γ'
        if name=='K':
            return '"K"'
        if name=='P':
            return 'Π'
        if name=='V':
            return '"V"'
        if name=='pha':
            return 'α'
        if name=='phb':
            return 'β'
        if name=='subs':
            return '_"'+a(0)+'"'
        if name=='sups':
            return '^"'+a(0)+'"'
        if name=='onehalf':
            return 'frac(1,2)'
        if name=='eq':
            return '_"eq"'
        if name=='Del':
            return 'Δ'
        if name=='Delsub':
            return 'Δ_"'+a(0)+'"'
        if name=='sys':
            return '_"sys"'
        if name=='sur':
            return '^"sur"'
        if name=='mol':
            return '"mol"'
        if name in ('em','strong'):
            return self.m(args[0]) if args else ''
        # fallback: join args
        return ' '.join(self.m(x) for x in args).strip()

def extract_table_rows(node):
    """find first <table> inside node and return list of cell-node lists."""
    tbl=None
    def find(n):
        nonlocal tbl
        if tbl is not None: return
        if n.kind in ('tag','block') and n.name=='table':
            tbl=n; return
        if n.kind in ('tag','block'):
            for a in n.args or []:
                for x in a: find(x)
            if n.body:
                for x in n.body: find(x)
    find(node)
    if tbl is None:
        # maybe node itself is <table>
        if node.kind in ('tag','block') and node.name=='table': tbl=node
        else: return []
    rows=[]
    def cells_of_row(r):
        cells=[]
        if r.kind in ('tag','block'):
            for ar in (r.args or []):
                for x in ar:
                    if x.kind in ('tag','block') and x.name=='cell':
                        if x.args and len(x.args)>0: cells.append(x.args[0])
                        elif x.body is not None: cells.append(x.body)
                    elif x.kind=='text' and not x.text.strip():
                        pass
        return cells
    def walk_rows(n):
        if n.kind in ('tag','block'):
            if n.name=='row':
                rows.append(cells_of_row(n)); return
            for ar in n.args or []:
                for x in ar: walk_rows(x)
            if n.body:
                for x in n.body: walk_rows(x)
    for ar in (tbl.args or []):
        for x in ar: walk_rows(x)
    if tbl.body:
        for x in tbl.body: walk_rows(x)
    return rows

def clean_text_nodes(nodes):
    out=[]
    def add(s):
        if not s: return
        if out: out[-1]+=s
        else: out.append(s)
    def rec(ns):
        for n in ns:
            if n.kind=='text':
                t=n.text
                t=t.replace('\\V','—').replace('\\U','–').replace('\\P','“').replace('\\Q','”')
                t=t.replace('\\ ', ' ').replace('\\|','|').replace('\\<','<').replace('\\>','>')
                t=t.replace('\\;','').replace('\\axe','')
                t=t.replace('\x9e','đ')
                add(t)
            elif n.kind=='sym':
                add(sym_text(n.name))
            elif n.kind=='tag' and n.name in ('nbsp',):
                add(' ')
            elif n.kind=='tag' and n.name in ('newblock','no-break'):
                add(' ')
            else:
                # flatten nested plain text (for captions etc only text nodes)
                if n.kind in ('tag','block'):
                    for ar in n.args or []: rec(ar)
                    if n.body: rec(n.body)
    rec(nodes)
    s=''.join(out)
    s=re.sub(r'\s+',' ',s).strip()
    return s

# ---------------------------------------------------------------------------
class Ctx:
    def __init__(self, tr=None, labels=None, cites=None):
        self.tr = tr if tr is not None else {}
        self.labels = labels if labels is not None else {}
        self.cites = cites if cites is not None else {}
        self.missing = []
        self.missing_set = set()
        self.chap = '0'; self.sec = 0; self.sub = 0; self.issub = 0
        self.eq = 0; self.fig = 0; self.tab = 0; self.prob = 0
        self.cur_section = '0'
        self.cur_num = None
        self.used_figs = set()

    def miss(self, tpl):
        if tpl not in self.missing_set:
            self.missing_set.add(tpl); self.missing.append(tpl)

    def translate(self, tpl, holders):
        tpl=tpl.strip()
        if not tpl: return ''
        # if no letters except placeholders, no need translate
        plain=re.sub(r'⟦\d+⟧','',tpl)
        if not re.search(r'[A-Za-z]', plain):
            zh=tpl
        else:
            zh=self.tr.get(tpl)
            if zh is None:
                self.miss(tpl); zh=tpl
        return render_template(zh, holders)

def esc_text(s):
    s=s.replace('\\','\\\\')
    s=s.replace('#','\\#').replace('$','\\$').replace('*','\\*').replace('_','\\_')
    s=s.replace('<','\\<').replace('>','\\>').replace('@','\\@').replace('~','\\~').replace('`','\\`')
    return s

def render_template(tpl, holders):
    parts=re.split(r'(⟦\d+⟧)', tpl)
    out=[]
    for p in parts:
        m=re.fullmatch(r'⟦(\d+)⟧', p)
        if m:
            i=int(m.group(1))
            if i < len(holders): out.append(holders[i])
        else:
            out.append(esc_text(p))
    return ''.join(out)

# ---------------------------------------------------------------------------
def label_keys(nodes):
    keys=[]
    def walk(ns):
        for n in ns:
            if n.kind in ('tag','block') and n.name=='label' and n.args:
                k=clean_text_nodes(n.args[0])
                if k: keys.append(k)
            elif n.kind in ('tag','block'):
                for a in n.args or []: walk(a)
                if n.body: walk(n.body)
    walk(nodes)
    return keys

def strip_labels(nodes, keep_math=True):
    """remove label, index, glossary, citation/ref? keep refs; used for captions."""
    out=[]
    def rec(ns):
        for n in ns:
            if n.kind=='text':
                out.append(n)
            elif n.kind=='sym':
                out.append(n)
            elif n.kind in ('tag','block'):
                if n.name in ('label','index','subindex','subsubindex','index-complex','index-line',
                              'glossary','glossary-line','eq-number','hidden-binding','associate','note-inline','note-ref','folded-comment'):
                    continue
                if n.name in ('footnote',):
                    out.append(n); continue
                # keep inline tag but strip its args/body
                if n.kind=='tag':
                    newargs=[strip_labels(a) for a in (n.args or [])]
                    out.append(Node('tag', name=n.name, args=newargs))
                else:
                    out.append(Node('block', name=n.name, args=[strip_labels(a) for a in (n.args or [])], body=strip_labels(n.body or [])))
    rec(nodes)
    return out

# ---------------------------------------------------------------------------
# image handling
def find_images(nodes):
    imgs=[]
    def walk(ns):
        for n in ns:
            if n.kind in ('tag','block') and n.name=='image' and n.args:
                path=clean_text_nodes(n.args[0])
                w=clean_text_nodes(n.args[1]) if len(n.args)>1 else ''
                h=clean_text_nodes(n.args[2]) if len(n.args)>2 else ''
                imgs.append((path,w,h))
            elif n.kind in ('tag','block'):
                for a in n.args or []: walk(a)
                if n.body: walk(n.body)
    walk(nodes)
    return imgs

def image_to_typst(ctx, path, w, h, caption_holders=None):
    # resolve source image -> copy to figures
    src_abs=os.path.join(IMGDIR, path)
    base=os.path.splitext(path)[0]
    chosen=None
    for ext in ('.svg','.png','.jpg','.jpeg','.pdf','.eps'):
        cand=os.path.join(IMGDIR, base+ext)
        if os.path.exists(cand):
            chosen=cand; break
    if chosen is None and os.path.exists(src_abs): chosen=src_abs
    if chosen is None:
        return ''
    ext=os.path.splitext(chosen)[1].lower()
    safe=re.sub(r'[^A-Za-z0-9_.-]','_',base.replace('/','_').replace('\\','_'))+ext
    os.makedirs(FIGDIR, exist_ok=True)
    dst=os.path.join(FIGDIR, safe)
    if not os.path.exists(dst) or os.path.getmtime(chosen)>os.path.getmtime(dst):
        shutil.copyfile(chosen, dst)
    # width
    ww=None
    m=re.match(r'([0-9.]+)\s*pt', w)
    if m: ww=float(m.group(1))  # source pt; typical text width ~ 440pt
    if ww:
        pct=max(18.0, min(92.0, ww/4.6))
    else:
        pct=70.0
    rel='../figures/'+safe
    if ext=='.eps':
        # convert with gs if possible
        png=os.path.splitext(dst)[0]+'.png'
        if not os.path.exists(png):
            gs=os.path.join(ROOT,'work','typst','thermochem','scratch','TeXmacs','bin','gs.exe')
            if os.path.exists(gs):
                import subprocess
                try:
                    subprocess.run([gs,'-dSAFER','-dBATCH','-dNOPAUSE','-dEPSCrop','-sDEVICE=png16m','-r200','-sOutputFile='+png,dst],check=False,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL,timeout=60)
                except Exception: pass
        if os.path.exists(png): rel='../figures/'+os.path.basename(png)
        elif os.path.exists(dst): rel='../figures/'+safe
    return f'#image("{rel}", width: {pct:.0f}%)'

# ---------------------------------------------------------------------------
FIG_RE = re.compile(r'^')

def parse_blocks(nodes, ctx, bio=False):
    out=[]; buf=[]
    def flush():
        nonlocal buf
        if buf:
            p=trim_nodes(buf)
            if p:
                out.append({'type':'para','nodes':p,'labels':label_keys(p)})
            buf=[]
    i=0; n_nodes=len(nodes)
    while i<n_nodes:
        n=nodes[i]
        if n.kind=='text':
            parts=re.split(r'\n[ \t]*\n', n.text)
            if len(parts)==1:
                buf.append(n)
            else:
                for k,part in enumerate(parts):
                    if k>0: flush()
                    if part:
                        buf.append(Node('text', text=part))
        elif n.kind=='block' and n.name=='footnote':
            buf.append(n)
        elif n.kind=='block' or (n.kind=='tag' and n.name in BLOCK_TAGS):
            flush()
            name=n.name
            if name in ('hide-preamble','new-page*','initial','references','auxiliary','collection','assign'):
                pass
            elif name in ('chapter','appendix','section','subsection','subsubsection','paragraph','paragraph*'):
                b={'type':'heading','level':name,'nodes':n.args[0] if n.args else [],'labels':[]}
                # following label tags (siblings)
                j=i+1
                while j<n_nodes and nodes[j].kind=='tag' and nodes[j].name in ('label','glossary-line','index','subindex'):
                    if nodes[j].name=='label':
                        b['labels']+=label_keys([nodes[j]])
                    j+=1
                out.append(b); i=j; continue
            elif name in ('section*','chapter*','subsubsection*'):
                out.append({'type':'heading','level':'section*','nodes':n.args[0] if n.args else [],'labels':[]})
            elif name in ('equation','equation*'):
                body=n.body or []
                labs=label_keys(body)
                core=[x for x in body if not (x.kind=='tag' and x.name in ('label','eq-number'))]
                out.append({'type':'equation','nodes':core,'labels':labs,'numbered':(name=='equation'),'cov':None})
            elif name=='equation-cov2':
                body=n.args[0] if n.args else []
                cov=n.args[1] if len(n.args)>1 else []
                labs=label_keys(body)+label_keys(cov)
                core=[x for x in body if not (x.kind=='tag' and x.name in ('label','eq-number'))]
                cov=[x for x in cov if not (x.kind in ('tag','block') and x.name in ('label','eq-number'))]
                out.append({'type':'equation','nodes':core,'labels':labs,'numbered':True,'cov':cov})
            elif name=='eqnarray*':
                rows=extract_eqnarray_rows(n.body or [])
                out.append({'type':'eqnarray','rows':rows})
            elif name in ('float','framed'):
                if n.kind=='block' and n.body:
                    out.extend(parse_blocks(n.body, ctx))
                else:
                    for a in (n.args or [])[-1:]:
                        out.extend(parse_blocks(a, ctx))
            elif name=='big-figure':
                out.append(make_figure(n, ctx))
            elif name=='big-table':
                out.append(make_table(n, ctx))
            elif name in ('tabular','tabular*','tformat'):
                rows=extract_table_rows(n)
                if rows:
                    out.append({'type':'table','rows':rows,'caption':[],'labels':[],'numbered':False})
            elif name=='problem':
                labs=label_keys(n.body or [])
                body=[remove_labels(n.body or [])]
                inner=parse_blocks(body[0], ctx)
                out.append({'type':'problem','blocks':inner,'labels':labs})
            elif name=='quote-env':
                inner=parse_blocks(n.body or [], ctx)
                out.append({'type':'quote','blocks':inner,'labels':[]})
            elif name in ('itemize','itemize-dot','enumerate','enumerate-alpha','enumerate-numeric','description-paragraphs','description-compact','description-aligned'):
                out.append(make_list(n, ctx))
            elif name=='bio-insert':
                out.append(make_bio(n, ctx))
            elif name=='padded-center':
                inner=parse_blocks(n.body or [], ctx)
                out.append({'type':'center','blocks':inner})
            elif name in ('indent','padded-left','quotation','wide-tabular'):
                inner=parse_blocks(n.body or [], ctx)
                if name=='quotation': out.append({'type':'quote','blocks':inner,'labels':[]})
                else: out.extend(inner)
            elif name=='example':
                inner=parse_blocks(n.body or [], ctx)
                out.append({'type':'example','blocks':inner})
            elif name=='include':
                fn=clean_text_nodes(n.args[0]) if n.args else ''
                fp=os.path.join(TMSRC,fn)
                if os.path.exists(fp) and fn.startswith('bio-'):
                    out.append(load_bio(fn, ctx))
            elif name=='with':
                pass
            else:
                out.extend(parse_blocks(n.body or [], ctx))
        else:
            # inline tag
            buf.append(n)
        i+=1
    flush()
    return out

BLOCK_TAGS = {'chapter','appendix','section','subsection','subsubsection','chapter*','section*',
 'equation','equation*','float','framed','big-figure','big-table','tabular','tabular*','problem',
 'quote-env','itemize','itemize-dot','enumerate','enumerate-alpha','enumerate-numeric',
 'description-paragraphs','description-compact','description-aligned','bio-insert','padded-center',
 'indent','quotation','example','with','equation-cov2','eqnarray*','padded-left','wide-tabular','include'}

def trim_nodes(nodes):
    # drop whitespace-only boundary text
    nodes=list(nodes)
    while nodes and nodes[0].kind=='text' and not nodes[0].text.strip(): nodes.pop(0)
    while nodes and nodes[-1].kind=='text' and not nodes[-1].text.strip(): nodes.pop()
    return nodes

def remove_labels(nodes):
    out=[]
    for n in nodes:
        if n.kind in ('tag','block') and n.name in ('label','index','subindex','subsubindex','index-complex','index-line','glossary','glossary-line'):
            continue
        if n.kind in ('tag','block'):
            if n.kind=='tag':
                out.append(Node('tag',name=n.name,args=[remove_labels(a) for a in (n.args or [])]))
            else:
                out.append(Node('block',name=n.name,args=[remove_labels(a) for a in (n.args or [])],body=remove_labels(n.body or [])))
        else: out.append(n)
    return out

def extract_eqnarray_rows(body):
    rows=extract_table_rows(Node('block',name='dummy',body=body))
    # each row: list of cells; detect eq-number in cell nodes
    out=[]
    for row in rows:
        has_num=any(contains_tag(c,'eq-number') for c in row)
        labs=[]
        for c in row: labs+=label_keys(c)
        cells=[[x for x in c if not (x.kind=='tag' and x.name in ('eq-number','label'))] for c in row]
        out.append({'cells':cells,'numbered':has_num,'labels':labs})
    return out

def contains_tag(nodes, name):
    for n in nodes:
        if n.kind in ('tag','block') and n.name==name: return True
        if n.kind in ('tag','block'):
            for a in n.args or []:
                if contains_tag(a,name): return True
            if n.body and contains_tag(n.body,name): return True
    return False

def contains_block(nodes):
    for n in nodes:
        if n.kind=='block' or (n.kind=='tag' and n.name in BLOCK_TAGS): return True
    return False

def make_figure(n, ctx):
    args_nodes=[]
    if n.args:
        for a in n.args: args_nodes+=a
    body=n.body or []
    # split body at sep node
    sep_idx=None
    for i,x in enumerate(body):
        if getattr(x,'kind',None)=='sep': sep_idx=i; break
    if sep_idx is not None:
        content=body[:sep_idx]; capnodes=body[sep_idx+1:]
    else:
        content=args_nodes+body; capnodes=body if args_nodes else []
    allnodes=args_nodes+body
    labs=label_keys(allnodes)
    imgs=find_images(allnodes)
    cap=strip_labels(capnodes if capnodes else [x for x in allnodes if not (x.kind in ('tag','block') and x.name=='image')])
    def rmimg(ns):
        o=[]
        for x in ns:
            if x.kind in ('tag','block') and x.name=='image': continue
            if x.kind=='sep': continue
            if x.kind in ('tag','block'):
                if x.kind=='tag': o.append(Node('tag',name=x.name,args=[rmimg(a) for a in (x.args or [])]))
                else: o.append(Node('block',name=x.name,args=[rmimg(a) for a in (x.args or [])],body=rmimg(x.body or [])))
            else: o.append(x)
        return o
    cap=rmimg(cap)
    return {'type':'figure','images':imgs,'caption':cap,'labels':labs,'numbered':True}

def make_table(n, ctx):
    nodes=[]
    if n.args:
        for a in n.args: nodes+=a
    body=n.body or []
    sep_idx=None
    for i,x in enumerate(body):
        if getattr(x,'kind',None)=='sep': sep_idx=i; break
    if sep_idx is not None:
        content=nodes+body[:sep_idx]; capnodes=body[sep_idx+1:]
        allnodes=content+capnodes
        rows=extract_table_rows(Node('block',name='dummy',body=content)) or extract_table_rows(n)
    else:
        allnodes=nodes+body
        rows=extract_table_rows(n)
        capnodes=body if nodes else body
    labs=label_keys(allnodes)
    cap=strip_labels(capnodes)
    return {'type':'table','rows':rows,'caption':cap,'labels':labs,'numbered':True}

def make_bio(n, ctx):
    body=n.body or []
    # find include
    inc=None
    def find_inc(ns):
        nonlocal inc
        for x in ns:
            if x.kind in ('tag','block') and x.name=='include' and x.args:
                inc=clean_text_nodes(x.args[0])
            elif x.kind in ('tag','block'):
                for a in x.args or []: find_inc(a)
                if x.body: find_inc(x.body)
    find_inc(body)
    if inc and os.path.exists(os.path.join(TMSRC,inc)):
        return load_bio(inc, ctx)
    inner=parse_blocks(body, ctx)
    return {'type':'bio','blocks':inner,'labels':[]}

def load_bio(fn, ctx):
    s=load_tm(os.path.join(TMSRC,fn))
    ns=expand(parse(get_body(s)), MACROS)
    blocks=parse_blocks(ns, ctx, bio=True)
    labs=[]
    for b in blocks:
        labs+=b.get('labels',[])
    return {'type':'bio','blocks':blocks,'labels':labs}

def make_list(n, ctx):
    kind=n.name
    body=n.body or []
    items=[]; cur=None
    # item tags are inline <item> or <item*|term> or block <\item>
    for x in body:
        if x.kind in ('tag','block') and x.name=='item':
            if cur is not None: items.append(cur)
            cur={'term':None,'nodes':list(x.body or []) if x.kind=='block' else [],'body':[]}
            if x.kind=='tag':
                if x.args: cur['body']=x.args[0]
                else: cur['body']=[]
        elif x.kind in ('tag','block') and x.name=='item*':
            if cur is not None: items.append(cur)
            cur={'term':x.args[0] if x.args else [],'body':[]}
        else:
            if cur is None:
                cur={'term':None,'body':[]}
            cur['body'].append(x)
    if cur is not None: items.append(cur)
    parsed=[]
    for it in items:
        bd=it['body']
        if contains_block(bd):
            parsed.append({'term':it['term'],'blocks':parse_blocks(bd, ctx)})
        else:
            parsed.append({'term':it['term'],'nodes':trim_nodes(bd),'labels':label_keys(bd)})
    return {'type':'list','kind':kind,'items':parsed,'labels':label_keys(body)}

# ---------------------------------------------------------------------------
# numbering pass
def number_blocks(blocks, ctx):
    def cnt():
        return {'eq':0,'fig':0,'tab':0,'prob':0}
    def do(bs, chap_letter, sec=None):
        # sec is list/state [n, sub, subsub, counters]
        pass
    chap=None; secn=0; subn=0; subsubn=0; fullnum='0'
    counters={'eq':0,'fig':0,'tab':0,'prob':0}
    def walk(bs):
        nonlocal chap, secn, subn, subsubn, counters, fullnum
        for b in bs:
            t=b['type']
            if t=='heading':
                lvl=b['level']
                if lvl in ('chapter','appendix'):
                    chap=b.get('num') or '0'
                    secn=0; subn=0; subsubn=0; counters={'eq':0,'fig':0,'tab':0,'prob':0}
                    fullnum=chap
                    b['num']=chap
                    ctx.labels_placeholder=None
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'chapter','num':chap}
                elif lvl=='section':
                    secn+=1; subn=0; subsubn=0; counters={'eq':0,'fig':0,'tab':0,'prob':0}
                    fullnum=f'{chap}.{secn}'
                    b['num']=fullnum
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'section','num':b['num']}
                elif lvl=='subsection':
                    subn+=1; subsubn=0
                    fullnum=f'{chap}.{secn}.{subn}'
                    b['num']=fullnum
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'subsection','num':b['num']}
                elif lvl=='subsubsection':
                    subsubn+=1
                    fullnum=f'{chap}.{secn}.{subn}.{subsubn}'
                    b['num']=fullnum
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'subsubsection','num':b['num']}
                else:
                    b['num']=None
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'section','num':fullnum}
            elif t=='equation':
                if b.get('numbered'):
                    counters['eq']+=1
                    b['num']=f'{chap}.{secn}.{counters["eq"]}'
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'eq','num':b['num']}
                else:
                    b['num']=None
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'eq','num':f'{chap}.{secn}'}
            elif t=='eqnarray':
                for row in b['rows']:
                    if row['numbered']:
                        counters['eq']+=1
                        row['num']=f'{chap}.{secn}.{counters["eq"]}'
                        for k in row.get('labels',[]): ctx.labels[k]={'kind':'eq','num':row['num']}
                    else:
                        row['num']=None
                        for k in row.get('labels',[]): ctx.labels[k]={'kind':'eq','num':f'{chap}.{secn}'}
            elif t=='figure':
                if b.get('numbered',True):
                    counters['fig']+=1
                    b['num']=f'{chap}.{secn}.{counters["fig"]}'
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'fig','num':b['num']}
            elif t=='table':
                if b.get('numbered',True):
                    counters['tab']+=1
                    b['num']=f'{chap}.{secn}.{counters["tab"]}'
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'tab','num':b['num']}
                else:
                    b['num']=None
                    for k in b.get('labels',[]): ctx.labels[k]={'kind':'tab','num':f'{chap}.{secn}'}
            elif t=='problem':
                counters['prob']+=1
                b['num']=f'{chap}.{secn}.{counters["prob"]}'
                for k in b.get('labels',[]): ctx.labels[k]={'kind':'problem','num':b['num']}
            for k in b.get('labels',[]):
                if k not in ctx.labels: ctx.labels[k]={'kind':'section','num':fullnum}
            if t=='list':
                for it in b['items']:
                    for k in it.get('labels',[]):
                        if k not in ctx.labels: ctx.labels[k]={'kind':'section','num':fullnum}
            # recurse
            if t in ('quote','example','center','bio','problem'):
                walk(b.get('blocks',[]))
            elif t=='list':
                for it in b['items']:
                    if 'blocks' in it: walk(it['blocks'])
            # generic labels in paragraphs -> current section
            if t=='para':
                for k in b.get('labels',[]):
                    if k not in ctx.labels: ctx.labels[k]={'kind':'section','num':fullnum}
    default_chap=chap
    walk(blocks)

# ---------------------------------------------------------------------------
# inline flattening
def flatten_inline(nodes, ctx, holders, parts, math_conv):
    for n in nodes:
        if n.kind=='text':
            t=n.text
            t=t.replace('\\V','—').replace('\\U','–').replace('\\P','“').replace('\\Q','”')
            t=t.replace('\\ ', ' ').replace('\\|','|').replace('\\<','<').replace('\\>','>')
            t=t.replace('\\;','').replace('\x9e','đ')
            # collapse whitespace inside text chunk (single newline -> space)
            t=re.sub(r'\s+',' ',t)
            parts.append(t)
        elif n.kind=='sym':
            parts.append(sym_text(n.name))
        elif n.kind in ('tag','block'):
            name=n.name; args=n.args or []
            def arg(i): return args[i] if i < len(args) else []
            if name=='math':
                mt=fix_scripts(MathConv().m(args[0])) if args else ''
                holders.append('$'+mt+'$'); parts.append(f'⟦{len(holders)-1}⟧')
            elif name in ('label','index','subindex','subsubindex','index-complex','index-line','glossary','glossary-line','glossary-explain','eq-number','border','hidden-binding','note-ref','no-break','note-inline','folded-comment'):
                pass
            elif name in MATH_TAGS and name not in ('text','tx'):
                mt=fix_scripts(MathConv().m(n))
                holders.append('$'+mt+'$'); parts.append(f'⟦{len(holders)-1}⟧')
            elif name in ('em','strong'):
                tag='emph' if name=='em' else 'strong'
                holders.append('#%s['%tag); parts.append(f'⟦{len(holders)-1}⟧')
                flatten_inline(arg(0), ctx, holders, parts, math_conv)
                holders.append(']'); parts.append(f'⟦{len(holders)-1}⟧')
            elif name in ('acronym','name','person','TeXmacs','abbr','person*'):
                if name=='TeXmacs':
                    parts.append('TeXmacs')
                else:
                    flatten_inline(arg(0), ctx, holders, parts, math_conv)
            elif name=='text':
                flatten_inline(arg(0), ctx, holders, parts, math_conv)
            elif name=='verbatim':
                txt=clean_text_nodes(arg(0))
                holders.append('#raw("'+txt.replace('\\','\\\\').replace('"','\\"')+'")')
                parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='hlink':
                txt=flatten_text_only(arg(0),ctx) if args else ''
                url=clean_text_nodes(args[1]) if len(args)>1 else ''
                holders.append('#link("'+url.replace('"','\\"')+'")['+txt+']')
                parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='url':
                parts.append(clean_text_nodes(arg(0)))
            elif name in ('reference','vpageref','pageref'):
                key=clean_text_nodes(arg(0))
                info=ctx.labels.get(key)
                num=info['num'] if info else '?'
                holders.append(num); parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='cite':
                keys=clean_text_nodes(arg(0))
                nums=[]
                for k in re.split(r'\s*,\s*',keys):
                    k=k.strip()
                    if k.startswith('bib-'): k=k[4:]
                    nums.append(str(ctx.cites.get(k,'?')))
                holders.append('['+', '.join(nums)+']'); parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='footnote':
                inner = n.body if n.kind=='block' else (args[0] if args else [])
                hold=[]; p2=[]
                flatten_inline(inner, ctx, hold, p2, math_conv)
                tpl=''.join(p2)
                content=ctx.translate(tpl, hold)
                holders.append('#footnote['+content+']')
                parts.append(f'⟦{len(holders)-1}⟧')
            elif name in ('nbsp','space'):
                holders.append(' '); parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='newblock':
                parts.append(' ')
            elif name in ('with','specific','resize','move','dilate','inactive'):
                # if mode math
                flatten_inline(args[-1], ctx, holders, parts, math_conv)
            elif name in ('minus','plus'):
                flatten_inline(args[-1], ctx, holders, parts, math_conv)
            elif name=='image':
                imgs=find_images([n])
                if imgs:
                    tp=image_to_typst(ctx,*imgs[0])
                    holders.append(tp); parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='tabular' or name=='tabular*':
                rows=extract_table_rows(n)
                rows_t=render_table_rows(rows,ctx)
                holders.append(rows_t); parts.append(f'⟦{len(holders)-1}⟧')
            elif name=='link' or name=='url':
                if name=='link': flatten_inline(args[-1],ctx,holders,parts,math_conv)
                else: parts.append(clean_text_nodes(arg(0)))
            else:
                # default: flatten args and body if any
                if n.body is not None:
                    flatten_inline(n.body,ctx,holders,parts,math_conv)
                else:
                    for a in args:
                        flatten_inline(a,ctx,holders,parts,math_conv)

def flatten_text_only(nodes,ctx):
    hold=[]; parts=[]
    flatten_inline(nodes,ctx,hold,parts,MathConv())
    tpl=''.join(parts).strip()
    return ctx.translate(tpl,hold)

# ---------------------------------------------------------------------------
def render_blocks(blocks, ctx):
    out=[]
    for b in blocks:
        out.append(render_block(b,ctx))
    return '\n\n'.join(x for x in out if x)

def prose(nodes, ctx):
    hold=[]; parts=[]
    flatten_inline(nodes, ctx, hold, parts, MathConv())
    tpl=''.join(parts)
    tpl=re.sub(r'\s+',' ',tpl).strip()
    if not tpl: return ''
    return ctx.translate(tpl,hold)

def render_block(b, ctx):
    t=b['type']
    if t=='heading':
        lvl=b['level']; num=b.get('num')
        title=prose(b['nodes'],ctx)
        if lvl=='chapter':
            return f'= 第 {num} 章　{title}\n'
        if lvl=='appendix':
            return f'= 附录 {num}　{title}\n'
        if lvl=='section':
            return f'== {num}　{title}\n'
        if lvl=='subsection':
            return f'=== {num}　{title}\n'
        if lvl=='subsubsection':
            return f'==== {num}　{title}\n'
        if lvl=='section*':
            return f'== {title}\n'
        return f'== {title}\n'
    if t=='para':
        return prose(b['nodes'],ctx)
    if t=='equation':
        mt=fix_scripts(MathConv().m(b['nodes']))
        num=b.get('num')
        cov=''
        if b.get('cov'):
            cov_tpl=prose(b['cov'],ctx).strip()
            cov=' / '+cov_tpl
        if num:
            if cov:
                return f'#eqblock-cov("{num}", $ {mt} $, [{esc_text(cov[3:])}])'
            return f'#eqblock("{num}", $ {mt} $)'
        return f'$ {mt} $' 
        lines=[]
        for row in b['rows']:
            mt=' & '.join(fix_scripts(MathConv().m(c)) for c in row['cells'] if MathConv().m(c).strip())
            if row.get('num'):
                # use grid equation
                lines.append(f'#eqblock("{row["num"]}", $ {mt} $)')
            else:
                lines.append(f'$ {mt} $')
        return '\n'.join(lines)
    if t=='list':
        kind=b['kind']
        lines=[]
        for idx,it in enumerate(b['items']):
            if 'blocks' in it:
                content=render_blocks(it['blocks'],ctx)
            else:
                content=prose(it['nodes'],ctx)
            term=prose(it['term'],ctx) if it.get('term') else ''
            if kind.startswith('enumerate-alpha'):
                lines.append(f'- ({chr(97+idx)}) ' + content)
            elif kind.startswith('enumerate'):
                lines.append(f'+ ' + content)
            elif kind.startswith('description') or kind.startswith('itemize'):
                if term:
                    lines.append(f'- #strong[{term}] ' + content)
                else:
                    lines.append(f'- ' + content)
            else:
                lines.append(f'- ' + content)
        return '\n'.join(lines)
    if t=='quote':
        inner=render_blocks(b['blocks'],ctx)
        return '#quote-block[\n'+inner+'\n]'
    if t=='example':
        inner=render_blocks(b['blocks'],ctx)
        return '#example-block[\n'+inner+'\n]'
    if t=='center':
        inner=render_blocks(b['blocks'],ctx)
        return '#align(center)[\n'+inner+'\n]'
    if t=='problem':
        inner=render_blocks(b['blocks'],ctx)
        return f'#problem-block("{b.get("num","")}")[\n{inner}\n]'
    if t=='figure':
        num=b.get('num'); cap=prose(b['caption'],ctx)
        img_parts=[]
        for path,w,h in b['images']:
            img_parts.append(image_to_typst(ctx,path,w,h))
        imgs='\n'.join(img_parts)
        labs=b.get('labels',[])
        if any(k in labs for k in ('c2 fig phases','fig:2-phases')):
            imgs='#fig-pt-phase()'
        elif any(k in labs for k in ('c2 fig-paths','fig:2-paths')):
            imgs='#fig-pv-paths()'
        elif 'fig:3-cylinder' in labs:
            imgs='#fig-cylinder()'
        elif any(k in labs for k in ('c2 fig shear','fig:2-shear')):
            imgs='#fig-shear()'
        lhs=f'#figure-block("{num}", ['+imgs+'], ['+cap+'])' if num else '#figure-block(none, ['+imgs+'], ['+cap+'])'
        return lhs
    if t=='table':
        num=b.get('num'); cap=prose(b['caption'],ctx)
        rows_t=render_table_rows(b['rows'],ctx)
        if num:
            return f'#table-block("{num}", [\n{cap}\n], [\n{rows_t}\n])'
        return rows_t if not cap else f'#table-block(none, [\n{cap}\n], [\n{rows_t}\n])'
    if t=='bio':
        inner=render_blocks(b['blocks'],ctx)
        return '#bio-block[\n'+inner+'\n]'
    return ''

# tables
def render_table_rows(rows, ctx):
    if not rows: return ''
    ncol=max(len(r) for r in rows)
    cells=[]
    for r in rows:
        rr=list(r)+[[]]*(ncol-len(r))
        for c in rr:
            if contains_block(c) and any(x.kind=='block' for x in c):
                # render nested blocks
                bl=parse_blocks(c,ctx)
                txt=render_blocks(bl,ctx)
            else:
                txt=prose(c,ctx)
            cells.append('['+ (txt.strip() or '') +']')
    cols='(' + ', '.join(['1fr']*ncol) + ',)'
    return f'#table(columns: {cols}, align: center + horizon, stroke: 0.4pt + luma(170), inset: 4pt,\n  ' + ',\n  '.join(cells) + '\n)'

# ---------------------------------------------------------------------------
def load_cites():
    s=load_tm(os.path.join(TMSRC,'book.tm'))
    m=re.search(r'<bibitem\*\|(\d+)>', s)
    cites={}
    # iterate bibitem
    for mm in re.finditer(r'<bibitem\*\|(\d+)>\s*<label\|([^>]+)>', s):
        num=mm.group(1); key=mm.group(2).strip()
        if key.startswith('bib-'): key=key[4:]
        cites[key]=int(num)
    return cites

def load_cache():
    p=CACHE_PATH
    if os.path.exists(p):
        try: return json.load(open(p,encoding='utf-8'))
        except Exception: return {}
    return {}

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--file', default='c1.tm')
    ap.add_argument('--out', default='')
    ap.add_argument('--dump-missing', default='')
    ap.add_argument('--report', default='')
    args=ap.parse_args()
    tr=load_cache()
    cites=load_cites()
    ctx=Ctx(tr=tr, cites=cites)
    s=load_tm(os.path.join(TMSRC,args.file))
    nodes=expand(parse(get_body(s)), MACROS)
    blocks=parse_blocks(nodes,ctx)
    # chapter letter/number assign
    chapno=None
    if args.file.startswith('c') and args.file[1].isdigit():
        chapno=re.match(r'c(\d+)',args.file).group(1)
    elif args.file.startswith('a-'):
        order={'a-si':'A','a-constants':'B','a-symbols':'C','a-abbrev':'D','a-calculus':'E','a-state-funcs':'F','a-forces':'G','a-properties':'H','a-answers':'I'}
        chapno=order.get(args.file[:-3],'A')
    for b in blocks:
        if b['type']=='heading' and b['level'] in ('chapter','appendix'):
            b['num']=chapno
    number_blocks(blocks, ctx)
    text=render_blocks(blocks,ctx)
    if args.out:
        open(args.out,'w',encoding='utf-8').write(text+'\n')
    if args.dump_missing:
        json.dump(ctx.missing, open(args.dump_missing,'w',encoding='utf-8'), ensure_ascii=False, indent=0)
    if args.report:
        info={'blocks':len(blocks),'labels':len(ctx.labels),'missing':len(ctx.missing)}
        json.dump(info,open(args.report,'w',encoding='utf-8'),ensure_ascii=False)
    print(f'{args.file}: blocks={len(blocks)} labels={len(ctx.labels)} missing={len(ctx.missing)} out={len(text)}')
    unresolved=[k for k,v in ctx.labels.items() if v.get('num') in (None,'?')]
    if unresolved: print('unresolved labels',len(unresolved),unresolved[:10])

if __name__=='__main__':
    main()
