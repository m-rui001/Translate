# -*- coding: utf-8 -*-
import os, re, json, glob, time, sys, subprocess, threading
from concurrent.futures import ThreadPoolExecutor, as_completed
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import translate

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EX = os.path.join(ROOT, "work", "typst", "batterytech", "extracted")
TR = os.path.join(ROOT, "work", "typst", "batterytech", "translated")
OUT = os.path.join(TR, "finish")
os.makedirs(OUT, exist_ok=True)

def main():
    units = json.load(open(os.path.join(EX, "units.json"), encoding="utf-8"))["units"]
    trans = {}
    for f in sorted(glob.glob(os.path.join(TR, "chunks", "chunk_*.json"))):
        try:
            trans.update(json.load(open(f, encoding="utf-8")).get("translations", {}))
        except Exception:
            pass
    if os.path.exists(os.path.join(TR, "translations.json")):
        try:
            trans.update(json.load(open(os.path.join(TR, "translations.json"), encoding="utf-8")))
        except Exception:
            pass
    for f in sorted(glob.glob(os.path.join(OUT, "batch_*.json"))):
        try:
            trans.update(json.load(open(f, encoding="utf-8")))
        except Exception:
            pass
    need = []
    for u in units:
        if u["id"] in trans and trans[u["id"]].strip():
            continue
        if not re.search(r"[A-Za-z]", re.sub(r"⟦t\d+⟧", "", u["text"])):
            continue
        need.append(u)
    print(f"existing={len(trans)} need={len(need)}", flush=True)
    # chunk missing units
    batches = []
    cur = []; cw = 0; cc = 0
    for u in need:
        w = u["w"]; c = len(u["text"])
        if cur and (cw + w > 450 or cc + c > 3500 or len(cur) >= 20):
            batches.append(cur); cur = []; cw = 0; cc = 0
        cur.append(u); cw += w; cc += c
    if cur:
        batches.append(cur)
    print(f"batches={len(batches)}", flush=True)
    lock = threading.Lock()
    def work(idx, items):
        fn = os.path.join(OUT, f"batch_{idx:03d}.json")
        if os.path.exists(fn):
            try:
                old = json.load(open(fn, encoding="utf-8"))
                if all(it["id"] in old for it in items):
                    return idx, len(old), 0
            except Exception:
                pass
        prompt = "\n".join(f"<<<{it['id']}>>>\n{it['text']}" for it in items)
        ids = [it["id"] for it in items]
        t0 = time.time()
        res = {}
        # primary model
        for model, extra, to in [("glm-5.3-flash", {"reasoning_effort": "low"}, 55),
                                 ("glm-5.3-flash", {"reasoning_effort": "low"}, 55),
                                 ("Qwen3.8-Flash-Next", {"reasoning_effort": "none"}, 65)]:
            try:
                raw = translate.call_api(model, extra, prompt, timeout=to, max_tokens=6000)
                got = translate.parse_blocks(raw, ids)
                for it in items:
                    z = got.get(it["id"], "")
                    if z.strip():
                        res[it["id"]] = re.sub(r"\s+", " ", z).strip()
                if len(res) >= len(items):
                    break
            except Exception as e:
                print(f"[batch {idx}] {model} err {type(e).__name__}: {str(e)[:80]}", flush=True)
        tmp = fn + ".tmp"
        json.dump(res, open(tmp, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        os.replace(tmp, fn)
        return idx, len(res), round(time.time() - t0, 1)
    done = 0
    with ThreadPoolExecutor(max_workers=6) as ex:
        futs = [ex.submit(work, i, b) for i, b in enumerate(batches)]
        for fut in as_completed(futs):
            try:
                idx, n, sec = fut.result()
                done += 1
                if n < len(batches[idx]):
                    print(f"batch {idx:03d} partial {n}/{len(batches[idx])} {sec}s [{done}/{len(batches)}]", flush=True)
                elif done % 5 == 0 or done == len(batches):
                    print(f"batch {idx:03d} ok {n} {sec}s [{done}/{len(batches)}]", flush=True)
            except Exception as e:
                print("batch ERROR", type(e).__name__, str(e)[:120], flush=True)
    # merge all
    merged = {}
    for f in sorted(glob.glob(os.path.join(TR, "chunks", "chunk_*.json"))):
        try: merged.update(json.load(open(f, encoding="utf-8")).get("translations", {}))
        except Exception: pass
    for f in sorted(glob.glob(os.path.join(OUT, "batch_*.json"))):
        try: merged.update(json.load(open(f, encoding="utf-8")))
        except Exception: pass
    json.dump(merged, open(os.path.join(TR, "translations.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    still = [u["id"] for u in need if u["id"] not in merged]
    print(f"MERGED {len(merged)} still_missing={len(still)} {still[:20]}", flush=True)

if __name__ == "__main__":
    main()
