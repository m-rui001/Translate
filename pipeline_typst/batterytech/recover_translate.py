# -*- coding: utf-8 -*-
import os, re, json, glob, time, sys, subprocess, threading
from concurrent.futures import ThreadPoolExecutor, as_completed
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import translate

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EX = os.path.join(ROOT, "work", "typst", "batterytech", "extracted")
TR = os.path.join(ROOT, "work", "typst", "batterytech", "translated")
OUT = os.path.join(TR, "bee")
os.makedirs(OUT, exist_ok=True)
API = "https://api.beeaicloud.com/v1/chat/completions"
KEY = "sk-zXNviXhKHHua"  # replaced below by full key

def load_key():
    d = json.load(open("C:/Users/hp/.pi/agent/models.json", encoding="utf-8"))
    return d["providers"]["beeaicloud"]["apiKey"]

def call(model, prompt, timeout=90, max_tokens=7000):
    body = {"model": model, "temperature": 0.15, "max_tokens": max_tokens,
            "messages": [{"role": "system", "content": translate.SYSTEM},
                         {"role": "user", "content": prompt}]}
    payload = json.dumps(body).encode("utf-8")
    cmd = ["curl", "-sS", "-m", str(int(timeout)), "-X", "POST", API,
           "-H", "Authorization: Bearer " + load_key(), "-H", "Content-Type: application/json",
           "--data-binary", "@-"]
    out = subprocess.run(cmd, input=payload, capture_output=True, timeout=timeout + 20)
    s = out.stdout.decode("utf-8", errors="replace").strip()
    if not s:
        raise RuntimeError("empty " + out.stderr.decode("utf-8", errors="replace")[:100])
    j = json.loads(s)
    if "choices" not in j:
        raise RuntimeError("nochoices " + s[:160])
    return (j["choices"][0]["message"].get("content") or "").strip()

def main():
    units = json.load(open(os.path.join(EX, "units.json"), encoding="utf-8"))["units"]
    trans = {}
    for f in sorted(glob.glob(os.path.join(TR, "chunks", "chunk_*.json"))):
        try: trans.update(json.load(open(f, encoding="utf-8")).get("translations", {}))
        except Exception: pass
    for f in sorted(glob.glob(os.path.join(OUT, "batch_*.json"))):
        try: trans.update(json.load(open(f, encoding="utf-8")))
        except Exception: pass
    need = []
    for u in units:
        if u["id"] in trans and trans[u["id"]].strip():
            continue
        if not re.search(r"[A-Za-z]", re.sub(r"⟦t\d+⟧", "", u["text"])):
            continue
        need.append(u)
    print(f"existing={len(trans)} need={len(need)}", flush=True)
    batches = []
    cur = []; cw = 0; cc = 0
    for u in need:
        w = u["w"]; c = len(u["text"])
        if cur and (cw + w > 2600 or cc + c > 18000 or len(cur) >= 90):
            batches.append(cur); cur = []; cw = 0; cc = 0
        cur.append(u); cw += w; cc += c
    if cur:
        batches.append(cur)
    print(f"batches={len(batches)}", flush=True)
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
        for attempt in range(6):
            for model, to in [("deepseek-flash", 150), ("gpt-6-luna", 150)]:
                try:
                    raw = call(model, prompt, timeout=to, max_tokens=12000)
                    got = translate.parse_blocks(raw, ids)
                    for it in items:
                        z = got.get(it["id"], "")
                        if z.strip():
                            res[it["id"]] = re.sub(r"\s+", " ", z).strip()
                    if len(res) >= len(items):
                        break
                except Exception as e:
                    msg = str(e)
                    print(f"[batch {idx}] {model} err {type(e).__name__}: {msg[:80]}", flush=True)
                    if "per-minute" in msg:
                        print(f"[batch {idx}] sleeping 62s for rate limit", flush=True)
                        time.sleep(62)
            if len(res) >= len(items):
                break
            time.sleep(5)
        tmp = fn + ".tmp"
        json.dump(res, open(tmp, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        os.replace(tmp, fn)
        time.sleep(8)
        return idx, len(res), round(time.time() - t0, 1)
    done = 0
    with ThreadPoolExecutor(max_workers=1) as ex:
        futs = [ex.submit(work, i, b) for i, b in enumerate(batches)]
        for fut in as_completed(futs):
            try:
                idx, n, sec = fut.result()
                done += 1
                if n < len(batches[idx]) or done % 5 == 0 or done == len(batches):
                    print(f"batch {idx:03d} {n}/{len(batches[idx])} {sec}s [{done}/{len(batches)}]", flush=True)
            except Exception as e:
                print("ERR", type(e).__name__, str(e)[:120], flush=True)
    merged = {}
    for f in sorted(glob.glob(os.path.join(TR, "chunks", "chunk_*.json"))):
        try: merged.update(json.load(open(f, encoding="utf-8")).get("translations", {}))
        except Exception: pass
    for f in sorted(glob.glob(os.path.join(OUT, "batch_*.json"))):
        try: merged.update(json.load(open(f, encoding="utf-8")))
        except Exception: pass
    json.dump(merged, open(os.path.join(TR, "translations.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    still = [u["id"] for u in need if u["id"] not in merged]
    print(f"MERGED {len(merged)} still={len(still)} {still[:15]}", flush=True)

if __name__ == "__main__":
    main()
