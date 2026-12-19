# -*- coding: utf-8 -*-
"""Fill missing translations in small batches with diagnostic logging."""
import json, re, sys, time, threading, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import translate as T
from concurrent.futures import ThreadPoolExecutor, as_completed

CACHE_PATH = T.TR / 'zh.json'


def get_missing():
    z = json.loads(CACHE_PATH.read_text(encoding='utf-8'))
    items = []
    for cid in range(17):
        d = json.loads((T.EXT / f'ch{cid:02d}.json').read_text(encoding='utf-8'))
        for sid, s in d['segments'].items():
            src = s['src'].strip()
            if not src:
                continue
            if sid in z and z[sid].get('src') == src and z[sid].get('zh'):
                continue
            plain = T.TOKEN_RE.sub('', re.sub(r'<[^>]+>', '', src))
            if not re.search(r'[A-Za-z]', plain):
                continue
            items.append((sid, src))
    return z, items


def main():
    workers = int(sys.argv[1]) if len(sys.argv) > 1 else 16
    rounds = int(sys.argv[2]) if len(sys.argv) > 2 else 6
    lock = threading.Lock()
    for rnd in range(rounds):
        z, items = get_missing()
        print(f'ROUND {rnd}: missing {len(items)}', flush=True)
        if not items:
            break
        srcmap = dict(items)
        batches = T.make_batches(items, max_chars=1500, max_n=5)
        stats = {'ok': 0, 'bad': 0}
        reasons = []

        def do(batch):
            out = {}
            why = {}
            for attempt in range(1):
                try:
                    content, _ = T.call_api('glm-5.3-flash', batch, temperature=0.25)
                    got = T.parse_segs(content, [sid for sid, _ in batch])
                    if not got:
                        why['_'] = 'parse empty: ' + content[:60].replace('\n', ' ')
                        time.sleep(1)
                        continue
                    for sid, src in batch:
                        zh = got.get(sid)
                        if not zh:
                            why[sid] = 'missing in response'
                            continue
                        r = T.check_zh(src, zh)
                        if r is None:
                            out[sid] = zh
                        else:
                            why[sid] = r
                    break
                except Exception as e:
                    why['_'] = str(e)[:80]
                    time.sleep(1)
            return out, why

        with ThreadPoolExecutor(max_workers=workers) as ex:
            futs = [ex.submit(do, b) for b in batches]
            for fut in as_completed(futs):
                out, why = fut.result()
                with lock:
                    for sid, zh in out.items():
                        z[sid] = {'src': srcmap[sid], 'zh': zh}
                        stats['ok'] += 1
                    for k, v in why.items():
                        if k != '_':
                            reasons.append((k, v))
                    if '_' in why and len(reasons) < 50:
                        reasons.append(('_', why['_']))
                    stats['bad'] += sum(1 for k in why if k != '_')
                    if (stats['ok'] + stats['bad']) % 10 < 6:
                        CACHE_PATH.write_text(json.dumps(z, ensure_ascii=False, indent=0), encoding='utf-8')
        CACHE_PATH.write_text(json.dumps(z, ensure_ascii=False, indent=0), encoding='utf-8')
        print(f'  ok={stats["ok"]} bad={stats["bad"]}', flush=True)
        # summarize reasons by type
        from collections import Counter
        rc = Counter(v.split(' ')[0] + (' tokens' if 'tokens' in v else '') for _, v in reasons)
        print('  reasons:', rc.most_common(5), flush=True)
        for k, v in reasons[:3]:
            if k != '_':
                print('   EX', k, v[:100], repr(srcmap.get(k, '')[:80]), flush=True)
    print('done')


if __name__ == '__main__':
    main()
