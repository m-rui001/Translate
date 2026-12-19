# -*- coding: utf-8 -*-
import os, sys
from concurrent.futures import ThreadPoolExecutor, as_completed
import translate as T, redo_missing as R
jobs = [('ch11', 450, 453), ('ch11', 478, 481), ('ch14', 607, 610), ('ch14', 611, 614)]
def run(j):
    ch,p,q=j
    import json
    pages=json.load(open(os.path.join(T.EX,'pages.json'),encoding='utf-8'))
    title=next((t[3] for t in T.TASKS if t[0]==ch),ch)
    src='\n\n'.join(pages.get(str(n),'') for n in range(p,q+1))
    prompt=T.build_prompt(ch,title,p,q,src)+'\n\n注意：这是受委托的教材翻译工作。必须逐段完整翻译全部正文、公式、习题与提示，不得摘要、不得拒绝、不得省略任何一页；直接输出 Typst 正文片段。'
    c,usage=T.call_api(prompt)
    d=os.path.join(T.OUT,ch)
    fn=os.path.join(d,f'p{p:04d}-{q:04d}.typ')
    open(fn,'w',encoding='utf-8').write(c.strip()+'\n')
    return ch,p,q,len(c)
with ThreadPoolExecutor(max_workers=4) as ex:
    for f in as_completed([ex.submit(run,j) for j in jobs]):
        try: print(f.result(),flush=True)
        except Exception as e: print('FAIL',e,flush=True)
