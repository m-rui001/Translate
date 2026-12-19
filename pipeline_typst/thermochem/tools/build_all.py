# -*- coding: utf-8 -*-
import os, sys, json, re, glob
sys.path.insert(0, os.path.dirname(__file__))
import convert as C
from tmparse import load_tm, parse, get_body
from macros import expand

def parse_file(fn, ctx):
    s=load_tm(os.path.join(C.TMSRC,fn))
    ns=expand(parse(get_body(s)), C.MACROS)
    return C.parse_blocks(ns, ctx)

def chapter_letter(fn):
    m={'a-si':'A','a-constants':'B','a-symbols':'C','a-abbrev':'D','a-calculus':'E','a-state-funcs':'F','a-forces':'G','a-properties':'H','a-answers':'I'}
    return m.get(fn[:-3],'A')

def write_references(path):
    from tmparse import load_tm, parse
    from macros import expand
    import re
    s=load_tm(os.path.join(C.TMSRC,'book.tm'))
    m=re.search(r'<\\bibliography\|[^>]*>(.*?)</bibliography>', s, re.S)
    body=m.group(1)
    positions=[(mm.start(),mm.end(),int(mm.group(1))) for mm in re.finditer(r'<bibitem\*\|(\d+)>', body)]
    def rec(ns,out):
        for n in ns:
            if n.kind=='text':
                t=n.text
                for a,b in [('\\V','—'),('\\U','–'),('\\P','“'),('\\Q','”'),('\\ ',' '),('\\;',''),('\x9e','đ')]:
                    t=t.replace(a,b)
                out.append(t)
            elif n.kind=='sym':
                out.append(C.sym_text(n.name))
            elif n.kind in ('tag','block'):
                name=n.name; args=n.args or []
                if name in ('label','index','subindex'): pass
                elif name in ('newblock','nbsp','no-break'): out.append(' ')
                elif name in ('with','localize','quote','em','strong','specific','font'):
                    rec(args[-1] if args else (n.body or []),out)
                elif name=='hlink':
                    rec(args[0],out)
                    if len(args)>1:
                        u=C.clean_text_nodes(args[1])
                        if u and u not in ''.join(out): out.append(' ('+u+')')
                elif name=='math':
                    out.append(' '+C.MathConv().m(args[0])+' ')
                elif name=='verbatim': out.append(C.clean_text_nodes(args[0]))
                elif name=='TeXmacs': out.append('TeXmacs')
                elif name in ('sout','strike-through'): rec(args[0],out)
                else:
                    for a in args: rec(a,out)
                    if n.body: rec(n.body,out)
    entries=[]
    for idx,(st,en,num) in enumerate(positions):
        end=positions[idx+1][0] if idx+1<len(positions) else body.rfind('</bib-list>')
        ns=expand(parse(body[en:end]), C.MACROS)
        ns=[x for x in ns if not (x.kind in ('tag','block') and x.name=='label')]
        out=[]; rec(ns,out)
        txt=re.sub(r'\s+',' ',''.join(out)).strip().replace('{','').replace('}','')
        entries.append((num,txt))
    with open(path,'w',encoding='utf-8') as f:
        f.write('#import "../template.typ": *\n\n= 参考文献\n\n#refs-block[\n')
        for num,txt in entries:
            f.write(f'  #bib-entry({num})[{C.esc_text(txt)}]\n')
        f.write(']\n')

def main():
    tr=C.load_cache()
    cites=C.load_cites()
    ctx=C.Ctx(tr=tr, cites=cites)
    groups=[]  # (chapter_id, blocks)
    # front matter
    b0=parse_file('c0.tm',ctx)
    groups.append(('0',b0))
    for i in range(1,15):
        bs=parse_file(f'c{i}.tm',ctx)
        if os.path.exists(os.path.join(C.TMSRC,f'c{i}-problems.tm')):
            bs+=parse_file(f'c{i}-problems.tm',ctx)
        groups.append((str(i),bs))
    apps=['a-si.tm','a-constants.tm','a-symbols.tm','a-abbrev.tm','a-calculus.tm','a-state-funcs.tm','a-forces.tm','a-properties.tm','a-answers.tm']
    for fn in apps:
        bs=parse_file(fn,ctx)
        groups.append((chapter_letter(fn),bs))
    # 第一遍：全书统一编号并登记全部标签（保证前向引用可解析）
    for chap,bs in groups:
        for b in bs:
            if b['type']=='heading' and b['level'] in ('chapter','appendix'):
                b['num']=chap
        C.number_blocks(bs,ctx)
    # 构建编号集合，用于把误译的“第 N 页”改为对应的节/图/表/式
    sets={'sec':set(),'fig':set(),'tab':set(),'eq':set(),'prob':set()}
    for k,v in ctx.labels.items():
        kd=v.get('kind'); num=v.get('num')
        if num in (None,'?'): continue
        if kd in ('chapter','section','subsection','subsubsection'): sets['sec'].add(num)
        elif kd=='fig': sets['fig'].add(num)
        elif kd=='tab': sets['tab'].add(num)
        elif kd=='eq': sets['eq'].add(num)
        elif kd=='problem': sets['prob'].add(num)
    def fix_refs(txt):
        # 将误置于数学外的元素符号与紧随的上下标数学合并（如 M$^(z)$ -> $M^(z)$）
        txt=re.sub(r'([A-Za-z0-9])\$((?:\^|_)[^$]*)\$', lambda m: '$'+m.group(1)+m.group(2)+'$', txt)
        # 合并重复单位：“图 N（图 N）”“第 N 页图 N”等
        txt=re.sub(r'(图|表|式)\s*([0-9A-H][0-9A-Za-z.]*)\s*[（(]\s*(?:第\s*\2\s*页|(?:图|表|式)\s*\2)\s*[)）]', lambda m: (m.group(1)+' '+m.group(2)) if m.group(1)!='式' else '式 ('+m.group(2)+')', txt)
        txt=re.sub(r'第\s*([0-9A-H][0-9A-Za-z.]*)\s*页\s*(图|表|式)[\s　]*\(?\1\)?', lambda m: (m.group(2)+' '+m.group(1)) if m.group(2)!='式' else '式 ('+m.group(1)+')', txt)
        def rep(m):
            n=m.group(1)
            if n in sets['sec']: return '第 '+n+' 节'
            if n in sets['fig']: return '图 '+n
            if n in sets['tab']: return '表 '+n
            if n in sets['eq']: return '式 ('+n+')'
            if n in sets['prob']: return '习题 '+n
            return '第 '+n+' 页'
        txt=re.sub(r'第\s*([0-9A-H][0-9A-Za-z.]*)\s*页', rep, txt)
        return txt
    # 第二遍：渲染
    pieces=[]
    stats={}
    for chap,bs in groups:
        txt=fix_refs(C.render_blocks(bs,ctx))
        pieces.append((chap,txt,bs))
        stats[chap]={'blocks':len(bs),'chars':len(txt)}
    # write final chapter files with imports
    chapdir=os.path.join(C.OUTDIR,'chapters'); os.makedirs(chapdir,exist_ok=True)
    names={'0':'ch00','A':'appA','B':'appB','C':'appC','D':'appD','E':'appE','F':'appF','G':'appG','H':'appH','I':'appI'}
    for chap,txt,bs in pieces:
        nm=names.get(chap, f'ch{int(chap):02d}' if chap.isdigit() else f'app{chap}')
        hdr='#import "../template.typ": *\n#import "../figures.typ": *\n\n'
        open(os.path.join(chapdir,nm+'.typ'),'w',encoding='utf-8').write(hdr+txt+'\n')
    # references
    write_references(os.path.join(chapdir,'references.typ'))
    # dump missing templates
    os.makedirs(os.path.join(C.ROOT,'work','typst','thermochem','translated'),exist_ok=True)
    json.dump(ctx.missing, open(os.path.join(C.ROOT,'work','typst','thermochem','translated','missing.json'),'w',encoding='utf-8'), ensure_ascii=False, indent=0)
    # dump preview combined + individual files
    outdir=os.path.join(C.ROOT,'work','typst','thermochem','scratch','preview')
    os.makedirs(outdir,exist_ok=True)
    names={'0':'ch00','A':'appA','B':'appB','C':'appC','D':'appD','E':'appE','F':'appF','G':'appG','H':'appH','I':'appI'}
    combined=[]
    for chap,txt,bs in pieces:
        nm=names.get(chap, f'ch{int(chap):02d}' if chap.isdigit() else f'app{chap}')
        combined.append(f'// ===== {nm} =====\n'+txt)
        open(os.path.join(outdir,nm+'.typ'),'w',encoding='utf-8').write(txt+'\n')
    open(os.path.join(outdir,'all.typ'),'w',encoding='utf-8').write('\n\n'.join(combined)+'\n')
    info={'stats':stats,'missing':len(ctx.missing),'labels':len(ctx.labels)}
    json.dump(info,open(os.path.join(C.ROOT,'work','typst','thermochem','scratch','preview','info.json'),'w',encoding='utf-8'),ensure_ascii=False,indent=1)
    unresolved=[k for k,v in ctx.labels.items() if v.get('num') in (None,'?')]
    print(json.dumps(info,ensure_ascii=False)[:500])
    print('unresolved',len(unresolved),unresolved[:20])
if __name__=='__main__': main()
