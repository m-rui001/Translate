# -*- coding: utf-8 -*-
import json,os,sys,time,threading,re
from concurrent.futures import ThreadPoolExecutor, as_completed
sys.path.insert(0,os.path.dirname(__file__)); import translate as T
m=json.load(open(T.MISS,encoding='utf-8')); cache=json.load(open(T.CACHE,encoding='utf-8'))
pend=[s for s in m if s not in cache or not cache[s].strip()]
print('pending',len(pend),flush=True)
lock=threading.Lock()
def extract(c,idx):
    got=T.parse_segs(c)
    if got.get(idx): return got[idx]
    c=c.strip(); c=re.sub(r'^```[a-zA-Z]*\s*','',c); c=re.sub(r'\s*```$','',c)
    c=re.sub(r'^<seg[^>]*>\s*','',c); c=re.sub(r'\s*</seg>$','',c)
    return c.strip()
def work(pair):
    idx,s=pair
    for model in ['glm-5.3-flash','glm-5.3-flash','auto']:
        try:
            c=T.call_api(model,[(idx,s)],temperature=0.1,timeout=80)
            zh=extract(c,idx)
            if zh and T.check(s,zh) is None:
                with lock: cache[s]=zh
                return True
        except Exception as e: time.sleep(0.5)
    return False
ok=0; bad=[]
pairs=list(enumerate(pend)) if False else [(str(i),s) for i,s in enumerate(pend)]
with ThreadPoolExecutor(max_workers=30) as ex:
    futs={ex.submit(work,p):p[1] for p in pairs}
    for i,f in enumerate(as_completed(futs)):
        if f.result(): ok+=1
        else: bad.append(futs[f])
        if (i+1)%10==0 or i+1==len(futs):
            with lock:
                tmp=T.CACHE+'.tmp'; json.dump(dict(cache),open(tmp,'w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(tmp,T.CACHE)
            print(i+1,'ok',ok,'bad',len(bad),flush=True)
with lock:
    tmp=T.CACHE+'.tmp'; json.dump(dict(cache),open(tmp,'w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(tmp,T.CACHE)
print('BAD',len(bad))
for s in bad[:10]: print(repr(s[:120]))
