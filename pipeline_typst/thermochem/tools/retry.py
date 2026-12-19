# -*- coding: utf-8 -*-
import json,os,re,sys,time,threading
from concurrent.futures import ThreadPoolExecutor, as_completed
sys.path.insert(0,os.path.dirname(__file__))
import translate as T
MISS=T.MISS; CACHE=T.CACHE
m=json.load(open(MISS,encoding='utf-8'))
cache=json.load(open(CACHE,encoding='utf-8'))
pend=[s for s in m if s not in cache or not cache[s].strip()]
print('pending start',len(pend),flush=True)
lock=threading.Lock()
def work(args):
    idx,s=args
    for attempt in range(4):
        model=['glm-5.3-flash','glm-5.3-flash','auto','DeepSeek-V4.1-Flash'][attempt]
        try:
            content=T.call_api(model,[(str(idx),s)],temperature=0.15,timeout=90)
            got=T.parse_segs(content); zh=got.get(str(idx))
            if zh and T.check(s,zh) is None:
                with lock: cache[s]=zh
                return True
            # if tokens mismatch, try to repair by re-asking? leave
        except Exception as e:
            time.sleep(1)
    return False
# small batches of 3
batches=[]; cur=[]; size=0
for idx,s in enumerate(pend):
    if cur and (size+len(s)>1400 or len(cur)>=3):
        batches.append(cur); cur=[]; size=0
    cur.append((idx,s)); size+=len(s)
if cur: batches.append(cur)
print('batches',len(batches),flush=True)
def do_batch(b):
    res=[]
    for idx,s in b:
        res.append((s,work((idx,s))))
    return res
ok=0; bad=[]
with ThreadPoolExecutor(max_workers=24) as ex:
    futs=[ex.submit(do_batch,b) for b in batches]
    for i,f in enumerate(as_completed(futs)):
        for s,good in f.result():
            if good: ok+=1
            else: bad.append(s)
        if (i+1)%10==0 or i+1==len(batches):
            json.dump(cache,open(CACHE+'.tmp','w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(CACHE+'.tmp',CACHE)
            print(f'{i+1}/{len(batches)} ok={ok} bad={len(bad)}',flush=True)
json.dump(cache,open(CACHE+'.tmp','w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(CACHE+'.tmp',CACHE)
for s in bad[:20]: print('BAD',repr(s[:120]))
print('final bad',len(bad),flush=True)
