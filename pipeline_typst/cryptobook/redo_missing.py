# -*- coding: utf-8 -*-
import os, re, json, sys, time
from concurrent.futures import ThreadPoolExecutor, as_completed
import translate as T

def missing():
    jobs=[]
    for ch,a,b,title in T.TASKS:
        if ch=='ch01': continue
        d=os.path.join(T.OUT,ch)
        covered=set()
        if os.path.isdir(d):
            for fn in os.listdir(d):
                m=re.match(r'p(\d+)-(\d+)\.typ$',fn)
                if m and os.path.getsize(os.path.join(d,fn))>300:
                    covered.update(range(int(m.group(1)),int(m.group(2))+1))
        p=a
        while p<=b:
            if p in covered: p+=1; continue
            q=p
            while q+1<=b and (q+1) not in covered and q+1-p+1<=4: q+=1
            jobs.append((ch,title,p,q)); p=q+1
    return jobs

def run(job):
    ch,title,p,q=job
    pages=json.load(open(os.path.join(T.EX,'pages.json'),encoding='utf-8'))
    src='\n\n'.join(pages.get(str(n),'') for n in range(p,q+1))
    prompt=T.build_prompt(ch,title,p,q,src)+'\n\n注意：这是受委托的教材翻译工作。必须逐段完整翻译全部正文、公式、习题与提示，不得摘要、不得拒绝、不得省略任何一页；直接输出 Typst 正文片段。'
    c,usage=T.call_api(prompt)
    d=os.path.join(T.OUT,ch); os.makedirs(d,exist_ok=True)
    fn=os.path.join(d,f'p{p:04d}-{q:04d}.typ')
    open(fn,'w',encoding='utf-8').write(c.strip()+'\n')
    return ch,p,q,len(c)

if __name__=='__main__':
    js=missing()
    print('jobs',len(js),flush=True)
    with ThreadPoolExecutor(max_workers=8) as ex:
        futs=[ex.submit(run,j) for j in js]
        for i,f in enumerate(as_completed(futs),1):
            try:
                print(i,f.result(),flush=True)
            except Exception as e:
                print('FAIL',e,flush=True)
