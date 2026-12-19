# -*- coding: utf-8 -*-
import os, re, json, sys
from concurrent.futures import ThreadPoolExecutor, as_completed
import translate as T
OUT = T.OUT
pages = json.load(open(os.path.join(T.EX, 'pages.json'), encoding='utf-8'))
targets = sys.argv[1:] or [t[0] for t in T.TASKS if t[0] != 'ch01']
jobs = []
for ch, a, b, title in T.TASKS:
    if ch not in targets: continue
    d = os.path.join(OUT, ch); os.makedirs(d, exist_ok=True)
    covered = set()
    for fn in os.listdir(d):
        m = re.match(r'p(\d+)-(\d+)\.typ$', fn)
        if m and os.path.getsize(os.path.join(d, fn)) > 300:
            covered.update(range(int(m.group(1)), int(m.group(2))+1))
    p = a
    while p <= b:
        if p in covered:
            p += 1; continue
        q = p
        while q + 1 <= b and (q + 1) not in covered and q + 1 - p + 1 <= 8:
            q += 1
        jobs.append((ch, title, p, q)); p = q + 1
print('remaining jobs', len(jobs), flush=True)
def run(job):
    ch, title, p, q = job
    d = os.path.join(OUT, ch); os.makedirs(d, exist_ok=True)
    fn = os.path.join(d, f'p{p:04d}-{q:04d}.typ')
    src = '\n\n'.join(pages.get(str(n), '') for n in range(p, q+1))
    prompt = T.build_prompt(ch, title, p, q, src)
    c, usage = T.call_api(prompt)
    open(fn, 'w', encoding='utf-8').write(c.strip() + '\n')
    return (ch, p, q, len(c))
with ThreadPoolExecutor(max_workers=36) as ex:
    futs = [ex.submit(run, j) for j in jobs]
    for i, f in enumerate(as_completed(futs), 1):
        try:
            ch, p, q, n = f.result(); print(f'[{i}/{len(jobs)}] {ch} p{p}-{q}: {n}', flush=True)
        except Exception as e:
            print('FAIL', e, flush=True)
