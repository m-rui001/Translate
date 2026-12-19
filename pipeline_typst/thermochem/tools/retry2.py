# -*- coding: utf-8 -*-
import json,os,sys,time,threading
from concurrent.futures import ThreadPoolExecutor, as_completed
sys.path.insert(0,os.path.dirname(__file__)); import translate as T
m=json.load(open(T.MISS,encoding='utf-8')); cache=json.load(open(T.CACHE,encoding='utf-8'))
pend=[s for s in m if s not in cache or not cache[s].strip()]
print('pending',len(pend),flush=True)
lock=threading.Lock()
def work(s):
    idx=str(m.index(s))
    for model in ['glm-5.3-flash','glm-5.3-flash','auto']:
        try:
            c=T.call_api(model,[(idx,s)],temperature=0.1,timeout=75)
            zh=T.parse_segs(c).get(idx)
            if zh and T.check(s,zh) is None:
                with lock: cache[s]=zh
                return True
        except Exception: time.sleep(0.5)
    return False
ok=0; bad=[]
with ThreadPoolExecutor(max_workers=30) as ex:
    futs={ex.submit(work,s):s for s in pend}
    for i,f in enumerate(as_completed(futs)):
        if f.result(): ok+=1
        else: bad.append(futs[f])
        if (i+1)%10==0 or i+1==len(futs):
            json.dump(cache,open(T.CACHE+'.tmp','w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(T.CACHE+'.tmp',T.CACHE)
            print(i+1,'ok',ok,'bad',len(bad),flush=True)
print('BAD',len(bad))
for s in bad[:10]: print(repr(s[:100]))
