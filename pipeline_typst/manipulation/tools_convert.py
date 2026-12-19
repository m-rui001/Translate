# -*- coding: utf-8 -*-
import re,sys,os,json,subprocess,tempfile

ROOT=os.path.dirname(os.path.abspath(__file__))
FIGDIR=os.path.join(ROOT,'figures')

def esc_typst_string(s):
    return s.replace('\\','\\\\').replace('"','\\"').replace('\n',' ')

def replace_macro_2arg(s, macro):
    out=[]; i=0; pat='\\'+macro
    while True:
        j=s.find(pat,i)
        if j<0:
            out.append(s[i:]); break
        out.append(s[i:j])
        k=j+len(pat)
        # skip whitespace
        while k<len(s) and s[k].isspace(): k+=1
        args=[]
        ok=True
        for _ in range(2):
            if k>=len(s) or s[k]!='{': ok=False; break
            depth=0; start=k+1
            while k<len(s):
                if s[k]=='{': depth+=1
                elif s[k]=='}':
                    depth-=1
                    if depth==0: break
                k+=1
            if k>=len(s): ok=False; break
            args.append(s[start:k]); k+=1
            while k<len(s) and s[k].isspace(): k+=1
        if ok:
            out.append('\\frac{\\partial '+args[0]+'}{\\partial '+args[1]+'}')
            i=k
        else:
            out.append(pat); i=j+len(pat)
    return ''.join(out)

def wrap_block_envs(s):
    block_envs=('equation','align','align*','gather','gather*','multline','multline*','eqnarray','eqnarray*')
    out=[]; i=0; n=len(s); in_disp=False; in_inline=False
    while i<n:
        if not in_disp and not in_inline and s.startswith('$$',i):
            out.append('$$'); i+=2; in_disp=True; continue
        if in_disp and s.startswith('$$',i):
            out.append('$$'); i+=2; in_disp=False; continue
        if not in_disp and not in_inline and s[i]=='$':
            out.append('$'); i+=1; in_inline=True; continue
        if in_inline and s[i]=='$' and (i==0 or s[i-1]!='\\'):
            out.append('$'); i+=1; in_inline=False; continue
        if not in_disp and not in_inline and s.startswith('\\begin{',i):
            j=s.find('}',i+7); env=s[i+7:j] if j>0 else ''
            if env in block_envs:
                endmark='\\end{'+env+'}'
                k=s.find(endmark,i)
                if k>=0:
                    end=k+len(endmark)
                    out.append('$$'+s[i:end]+'$$')
                    i=end; continue
        out.append(s[i]); i+=1
    return ''.join(out)

def preprocess_math(s):
    s=wrap_block_envs(s)
    s=re.sub(r'\{\\bf\s+([^{}]+)\}', r'{\\mathbf{\1}}', s)
    s=replace_macro_2arg(s,'pd')
    s=s.replace('\\subjto','\\text{s.t.}')
    s=re.sub(r'\\bq(?![A-Za-z])', r'{\\mathbf{q}}', s)
    s=re.sub(r'\\bu(?![A-Za-z])', r'{\\mathbf{u}}', s)
    s=re.sub(r'\\bx(?![A-Za-z])', r'{\\mathbf{x}}', s)
    s=re.sub(r'\\bC(?![A-Za-z])', r'{\\mathbf{C}}', s)
    s=re.sub(r'\\rank(?![A-Za-z])', r'\\operatorname{rank}', s)
    s=re.sub(r'\\argmin(?![A-Za-z])', r'\\operatorname{argmin}', s)
    s=re.sub(r'\\Re(?![A-Za-z])', r'\\mathbb{R}', s)
    s=s.replace('\\cup','∪').replace('\\cap','∩')
    s=s.replace('\\mathrel{{+}{=}}','+=')
    s=s.replace('\\nonumber','')
    s=re.sub(r'\\label\{[^}]*\}','',s)
    # references to labelled equations: leave a readable marker
    s=re.sub(r'\\eqref\{([^}]*)\}', lambda m:'(REF:'+m.group(1)+')', s)
    s=re.sub(r'\\ref\{([^}]*)\}', lambda m:'(REF:'+m.group(1)+')', s)
    return s

def md_inline_to_typst(text, workdir):
    text=preprocess_math(text)
    with tempfile.NamedTemporaryFile('w',encoding='utf-8',suffix='.md',delete=False,dir=workdir) as f:
        f.write(text); p=f.name
    try:
        out=subprocess.run(['pandoc','-f','markdown-smart','-t','typst',p],capture_output=True,text=True,encoding='utf-8')
        res=out.stdout.strip()
        res=re.sub(r'^=+\s*|\n+$','',res).strip()
        return res
    finally:
        os.unlink(p)

def convert(inp, outp, refmap=None):
    text=open(inp,encoding='utf-8').read()
    # Normalize CRLF
    text=text.replace('\r\n','\n')
    text=preprocess_math(text)
    # Structures collected for post-processing
    repl={}
    cnt=[0]
    def newtok(kind):
        cnt[0]+=1; t='ZZ%s%dZZ'%(kind,cnt[0]); return t

    # line-level markers
    lines=text.split('\n')
    out_lines=[]
    i=0
    while i<len(lines):
        line=lines[i]
        s=line.strip()
        m=re.match(r'^\[(EXAMPLE|EXERCISE)\s+title="(.*)"\]$', s)
        if m:
            tok=newtok('START'); end=newtok('END')
            kind=m.group(1); title=m.group(2)
            repl[tok]=('#example-box(title: "%s")[' if kind=='EXAMPLE' else '#exercise-box(title: "%s")[')%esc_typst_string(title)
            repl[end]=']'
            out_lines.append(''); out_lines.append(tok); out_lines.append('')
            i+=1
            # find matching end line
            depth=1; j=i; inner=[]
            while j<len(lines):
                sj=lines[j].strip()
                if re.match(r'^\[(EXAMPLE|EXERCISE)\s+title=".*"\]$',sj): depth+=1
                if sj in ('[/EXAMPLE]','[/EXERCISE]'):
                    depth-=1
                    if depth==0: break
                inner.append(lines[j]); j+=1
            out_lines.extend(inner)
            out_lines.append(''); out_lines.append(end); out_lines.append('')
            i=j+1
            continue
        m=re.match(r'^\[DETAILS\s+summary="(.*)"\]$', s)
        if m:
            tok=newtok('DSTART'); end=newtok('DEND')
            repl[tok]='#details-box(summary: "%s")['%esc_typst_string(m.group(1))
            repl[end]=']'
            out_lines.append(''); out_lines.append(tok); out_lines.append('')
            i+=1
            depth=1; inner=[]
            while i<len(lines):
                si=lines[i].strip()
                if re.match(r'^\[DETAILS\s+summary=".*"\]$',si): depth+=1
                if si=='[/DETAILS]':
                    depth-=1
                    if depth==0: break
                inner.append(lines[i]); i+=1
            out_lines.extend(inner)
            out_lines.append(''); out_lines.append(end); out_lines.append('')
            i+=1
            continue
        m=re.match(r'^\[TODO\]\s*(.*)$', s)
        if m:
            tok=newtok('TODO')
            conv=md_inline_to_typst(m.group(1), ROOT)
            repl[tok]='#todo-note[%s]'%conv
            out_lines.append(''); out_lines.append(tok); out_lines.append('')
            i+=1; continue
        m=re.match(r'^\[SYS\s+name="([^"]*)"\s+in="([^"]*)"\s+out="([^"]*)"\]$', s)
        if m:
            tok=newtok('SYS')
            name=m.group(1)
            ins=[x.strip() for x in m.group(2).split(';') if x.strip()]
            outs=[x.strip() for x in m.group(3).split(';') if x.strip()]
            def tup(xs): return '('+', '.join('"%s"'%esc_typst_string(x) for x in xs)+','*(1 if len(xs)==1 else 0)+')'
            # simpler robust ties
            def tuple_typst(xs):
                if len(xs)==0: return '()'
                if len(xs)==1: return '("%s",)'%esc_typst_string(xs[0])
                return '('+', '.join('"%s"'%esc_typst_string(x) for x in xs)+')'
            repl[tok]='#sysbox("%s", inputs: %s, outputs: %s)'%(esc_typst_string(name),tuple_typst(ins),tuple_typst(outs))
            out_lines.append(''); out_lines.append(tok); out_lines.append('')
            i+=1; continue
        m=re.match(r'^\[FIGURE\s+src="([^"]*)"\s+width="([^"]*)"\s+cap="([^"]*)"\]$', s)
        if m:
            src,width,cap=m.group(1),m.group(2),m.group(3)
            base=os.path.basename(src.split('?')[0]) if src else ''
            if not src or src.startswith('IFRAME') or src.startswith('VIDEO'):
                # leave for manual handling if unhandled
                out_lines.append(s); i+=1; continue
            alt=cap.replace(']',']')
            attr=('{width=%s}'%width) if width else ''
            out_lines.append('')
            out_lines.append('![%s](figures/%s)%s'%(alt,base,attr))
            out_lines.append('')
            i+=1; continue
        m=re.match(r'^\[(IFRAME|VIDEO)\s+src="([^"]*)"\s+cap="([^"]*)"\]$', s)
        if m:
            tok=newtok('MEDIA')
            kind,src,cap=m.group(1),m.group(2),m.group(3)
            cap_typ=md_inline_to_typst(cap, ROOT) if cap.strip() else ''
            if kind=='VIDEO':
                base=os.path.basename(src.split('?')[0])
                # map known poster URL
                if 'plate_pickup_thumb' in src: base='plate_pickup_thumb_00001.jpg'
                cap_part=('\n  caption: [%s],'%cap_typ) if cap_typ else ''
                repl[tok]='#figure(align(center)[#image("figures/%s", width: 58%%)],%s)'%(base,cap_part)
            else:
                url=src
                # map interactive local demo to absolute site URL
                if url.startswith('data/'): url='https://manipulation.mit.edu/'+url
                label='在线交互演示'
                cap_part=('\n  caption: [%s],'%cap_typ) if cap_typ else ''
                repl[tok]='#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("%s")[▶ %s（在浏览器中打开）]]],%s)'%(url,label,cap_part)
            out_lines.append(''); out_lines.append(tok); out_lines.append('')
            i+=1; continue
        out_lines.append(line); i+=1
    text='\n'.join(out_lines)

    # write temp md and run pandoc
    tmp=os.path.join(ROOT,'.tmp_convert.md')
    open(tmp,'w',encoding='utf-8').write(text)
    p=subprocess.run(['pandoc','-f','markdown-smart','-t','typst',tmp],capture_output=True,text=True,encoding='utf-8')
    os.unlink(tmp)
    if p.returncode!=0:
        print(p.stderr,file=sys.stderr); raise SystemExit(1)
    if p.stderr.strip():
        sys.stderr.write(p.stderr)
    typ=p.stdout
    def _fix_img(m):
        path=m.group(1)
        if path.startswith(('data/','figures/','http://','https://')):
            base=os.path.basename(path.split('?')[0])
            return 'image("figures/%s"'%base
        return m.group(0)
    typ=re.sub(r'image\("([^"]+)"', _fix_img, typ)
    typ=re.sub(r'\bsect\b','inter',typ)
    # remove standalone label lines produced by pandoc
    typ=re.sub(r'(?m)^<[^>\n]+>\s*$','',typ)
    typ=re.sub(r'\n{3,}','\n\n',typ)
    # replace placeholders
    for tok,val in repl.items():
        typ=typ.replace(tok,val)
    typ=re.sub(r'#link\(<[^>]+>\)\[([^\]]*)\]', r'\1', typ)
    # citations [[Key]] or [[A+B]]
    def cite_repl(m):
        keys=m.group(1).split('+')
        nums=[]
        for k in keys:
            k=k.strip()
            if refmap and k in refmap: nums.append(str(refmap[k]))
            else: nums.append('?'+k)
        return '['+', '.join(nums)+']'
    typ=re.sub(r'\\\[\\\[([A-Za-z0-9_+]+)\\\]\\\]',cite_repl,typ)
    typ=re.sub(r'\[\[([A-Za-z0-9_+]+)\]\]',cite_repl,typ)
    # reference markers from \ref
    typ=re.sub(r'\(REF:([^)]+)\)',lambda m:'（式）',typ)
    typ='#import "template.typ": *\n\n'+typ
    open(outp,'w',encoding='utf-8').write(typ)
    return len(typ)

if __name__=='__main__':
    refmap={}
    if os.path.exists(os.path.join(ROOT,'refmap.json')):
        refmap=json.load(open(os.path.join(ROOT,'refmap.json'),encoding='utf-8'))
    inp=sys.argv[1]; outp=sys.argv[2]
    n=convert(inp,outp,refmap)
    print('wrote',outp,n)
