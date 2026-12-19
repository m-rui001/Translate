# -*- coding: utf-8 -*-
"""Batch translate missing Typst prose templates from TeXmacs book using hc API (auxiliary)."""
import os, re, sys, json, time, threading, argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import requests

ROOT=os.path.abspath(os.path.join(os.path.dirname(__file__),'..','..','..'))
TRDIR=os.path.join(ROOT,'work','typst','thermochem','translated')
MISS=os.path.join(TRDIR,'missing.json')
CACHE=os.path.join(TRDIR,'zh.json')
API_BASE='https://api.hcnsec.cn/v1/chat/completions'
API_KEY='sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH'
MODELS=['glm-5.3-flash','glm-5.3-flash','glm-5.3-flash','DeepSeek-V4.1-Flash']
SYSTEM="""你是 Howard DeVoe《热力学与化学》（Thermodynamics and Chemistry，第二版）的资深中文译者，精通物理化学与化学热力学。请把用户给出的英文段落逐条译成准确、自然、流畅的简体中文，符合中文科技教材的表达习惯，避免翻译腔。

严格遵守：
1. 每条输入以 <seg id="..."> 开头、以 </seg> 结尾，按同样顺序输出；只输出这些 <seg> 块，不要解释、不要 markdown 代码围栏、不要额外文字。
2. 原样保留所有占位符 ⟦0⟧、⟦1⟧ 等（方括号与数字均不得改动），不得翻译、删除、重复或移动占位符；占位符代表公式、图表编号、脚注等。
3. 标题、图题、表题、题目、脚注、列表项都要完整翻译，不增删、不省略、不概括。中文标点用全角（占位符附近的括号按中文习惯处理）。
4. 化学热力学术语统一：thermodynamic system 热力学系统；surroundings 环境；boundary 边界；open/closed/isolated system 敞开/封闭/隔离系统；state function 状态函数；extensive/intensive property 广延性质/强度性质；phase 相；equilibrium 平衡；reversible 可逆；spontaneous 自发；first/second/third law 热力学第一/第二/第三定律；internal energy 内能；enthalpy 焓；entropy 熵；Helmholtz energy 亥姆霍兹能；Gibbs energy 吉布斯能；heat capacity 热容；molar quantity 摩尔量；chemical potential 化学势；activity 活度；activity coefficient 活度系数；fugacity 逸度；partial molar quantity 偏摩尔量；standard state 标准态；ideal gas 理想气体；virial equation 维里方程；compressibility factor 压缩因子；partial pressure 分压；mole fraction 摩尔分数；molality 质量摩尔浓度；osmotic pressure 渗透压；electrolyte 电解质；galvanic cell 原电池；electrode potential 电极电势；Nernst equation 能斯特方程；phase rule 相律；phase diagram 相图；critical point 临界点；triple point 三相点；chemical equilibrium 化学平衡；equilibrium constant 平衡常数；reaction quotient 反应商；Le Châtelier's principle 勒夏特列原理。
5. 人名、地名、化学式、单位符号、数学变量保持原文或标准写法；化学式（如 H2O、CO2）不要转成中文。物理量符号如 T、p、V、n、S、G 保持原样。
6. 保留数学含义和句间逻辑，忠实原文；遇到原文明显笔误时按语义译顺，不额外加注。
7. 只输出译文。"""

def make_batches(items, max_chars=2400, max_n=10):
    batches=[]; cur=[]; size=0
    for sid,src in items:
        extra=len(src)+40
        if cur and (size+extra>max_chars or len(cur)>=max_n):
            batches.append(cur); cur=[]; size=0
        cur.append((sid,src)); size+=extra
    if cur: batches.append(cur)
    return batches

def parse_segs(text):
    out={}
    text=text.strip()
    text=re.sub(r'^```[a-zA-Z]*\s*','',text)
    text=re.sub(r'\s*```$','',text)
    for m in re.finditer(r'<seg\s+id="([^"]+)"\s*>\s*(.*?)\s*</seg>', text, re.S):
        out[m.group(1)]=m.group(2).strip()
    return out

TOK=re.compile(r'⟦\d+⟧')
def check(src,zh):
    if not zh or not zh.strip(): return 'empty'
    st=sorted(TOK.findall(src)); zt=sorted(TOK.findall(zh))
    if st!=zt: return f'tokens {st[:8]} vs {zt[:8]}'
    plain=TOK.sub('',src)
    if re.search(r'[A-Za-z]{3,}',plain) and not re.search(r'[\u4e00-\u9fff]',zh):
        if len(re.findall(r'\b(?:the|and|of|to|in|is|are|with|for|that|this|from|we|you|can|be|by|as|on|at|or|an|a)\b',plain,re.I))>=2:
            return 'no CJK'
    return None

def call_api(model,batch,temperature=0.25,timeout=110):
    user='\n'.join(f'<seg id="{sid}">{src}</seg>' for sid,src in batch)
    payload={'model':model,'messages':[{'role':'system','content':SYSTEM},{'role':'user','content':user}],
             'max_tokens':8000,'temperature':temperature,'reasoning_effort':'low'}
    r=requests.post(API_BASE,headers={'Authorization':'Bearer '+API_KEY,'Content-Type':'application/json'},json=payload,timeout=timeout)
    r.raise_for_status(); d=r.json()
    return d['choices'][0]['message'].get('content') or ''

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--workers',type=int,default=18)
    ap.add_argument('--limit',type=int,default=0)
    args=ap.parse_args()
    missing=json.load(open(MISS,encoding='utf-8'))
    cache=json.load(open(CACHE,encoding='utf-8')) if os.path.exists(CACHE) else {}
    items=[]
    for i,s in enumerate(missing):
        if s in cache and cache[s].strip(): continue
        items.append((str(i),s))
    print(f'missing={len(missing)} cached={len(cache)} pending={len(items)}',flush=True)
    if args.limit: items=items[:args.limit]
    batches=make_batches(items)
    print(f'batches={len(batches)}',flush=True)
    lock=threading.Lock(); stats={'ok':0,'fail':0}; failed=[]
    def process(batch):
        for attempt in range(3):
            model=MODELS[attempt%len(MODELS)]
            try:
                content=call_api(model,batch,temperature=0.25 if attempt==0 else 0.1)
                got=parse_segs(content)
            except Exception as e:
                got={}; err=str(e)
                time.sleep(1+attempt)
                continue
            res={}; todo=[]
            for sid,src in batch:
                zh=got.get(sid)
                if zh and check(src,zh) is None: res[sid]=zh
                else: todo.append((sid,src))
            if not todo: return res,[]
            # retry leftovers individually or smaller next loop
            if attempt==2: return res,todo
            batch=[x for x in batch if x[0] in {t[0] for t in todo}]
        return {},{}
    done=0; t0=time.time()
    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs={ex.submit(process,b):b for b in batches}
        for fut in as_completed(futs):
            res,todo=fut.result()
            with lock:
                for sid,zh in res.items():
                    idx=int(sid); cache[missing[idx]]=zh; stats['ok']+=1
                for sid,src in todo:
                    failed.append((sid,src)); stats['fail']+=1
                done+=1
                if done%5==0 or done==len(batches):
                    tmp=CACHE+'.tmp'; json.dump(cache,open(tmp,'w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(tmp,CACHE)
                    print(f'[{done}/{len(batches)}] ok={stats["ok"]} fail={stats["fail"]} elapsed={time.time()-t0:.0f}s',flush=True)
    # retry failed individually
    for sid,src in failed:
        ok=False
        for attempt in range(3):
            try:
                content=call_api(MODELS[attempt%len(MODELS)],[(sid,src)],temperature=0.1)
                got=parse_segs(content); zh=got.get(sid)
                if zh and check(src,zh) is None:
                    cache[missing[int(sid)]]=zh; ok=True; break
            except Exception: time.sleep(1)
        if not ok: print('STILL FAILED',sid,repr(src[:80]),flush=True)
    tmp=CACHE+'.tmp'; json.dump(cache,open(tmp,'w',encoding='utf-8'),ensure_ascii=False,indent=0); os.replace(tmp,CACHE)
    print('DONE',stats,flush=True)

if __name__=='__main__': main()
