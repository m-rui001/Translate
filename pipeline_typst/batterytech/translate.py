# -*- coding: utf-8 -*-
"""Translate extracted units to Chinese via hcnsec auxiliary models (cached, resumable)."""
import os, re, json, time, sys, threading, argparse, urllib.request, urllib.error, random, subprocess
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EX = os.path.join(ROOT, "work", "typst", "batterytech", "extracted")
TR = os.path.join(ROOT, "work", "typst", "batterytech", "translated")
CHUNKS = os.path.join(TR, "chunks")
os.makedirs(CHUNKS, exist_ok=True)
API = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"

SYSTEM = r"""你是电池与储能技术领域的资深学术译者，正在把英文专著《Emerging Battery Technologies to Boost the Clean Energy Transition》(Springer, 2024, CC BY 4.0) 逐段译成简体中文 Typst 书稿。请把用户给出的每个文本块准确、完整地译成自然流畅的学术中文。

【输出格式】严格按输入顺序输出。每个输入块以单独一行的 `<<<ID>>>` 标记开头，下一行是该块的完整中文译文（单行，不要换行，不要解释，不要代码围栏，不要重复英文原文）。块的数量、顺序与 ID 必须与输入完全一致。

【必须原样保留】
1. 形如 ⟦t12⟧ 的占位符必须原样保留（数字与两侧符号不变），不得翻译、删除、挪位或改编号；它们表示上下标、化学式下标、图片或行内公式位置。例如 `H⟦t3⟧O`、`Li⟦t5⟧`、`CO⟦t7⟧` 中保留占位符。
2. 斜体标记 `_..._` 与粗体标记 `**...**` 必须保留，只翻译其中的文字；单个拉丁字母变量如 `_P_`、`_E_`、`_x_`、`_t_` 保持不变；不要新增或删除标记。例如 `_t_⟦t7⟧` 保持原样。
3. 文献引用编号原样保留半角方括号与数字，如 `[12]`、`[7–9]`、`[1, 3, 5]`，不要改为全角括号，不要翻译或改动编号。
4. 数字、年份、百分比、单位（kWh、MW、€/kWh、°C、S cm⟦t2⟧ 等）与英文缩写（LIB、SEI、NIB、EV、BEV、BESS、LCA、LCOS、CAPEX、OPEX、KPI、MCDA、RFB、MAB、PEO、LLZO、NCM、LFP、NMC 等）保持原样；化学式、材料名、公司名、产品名、模型名、标准名保留原文。
5. 正文中的图/表/章节引用：Fig. 1.1 → 图 1.1，Fig. 1.1a → 图 1.1a，Table 2.1 → 表 2.1，Sect. 1.2 → 第 1.2 节，Chapter 3 → 第 3 章，Eq. (1) → 式（1）；文献编号 `[n]` 不变。表题、图题中若没有前缀编号，直接翻译题目本身。

【翻译要求】
- 完整翻译，不增删内容，不概括、不漏句；长句可按中文表达拆分重组，但必须保留全部信息、限定语、逻辑关系与引文编号。
- 学术中文，术语准确、前后统一。常用术语：mobility 出行/移动出行；e-mobility 电动出行；micro-mobility 微出行；battery 电池；cell 单体电池/电芯（按语境）；battery pack 电池包；electrode 电极；cathode 正极；anode 负极；electrolyte 电解质；separator 隔膜；current collector 集流体；solid electrolyte interphase (SEI) 固体电解质界面（膜）；cycle life 循环寿命；energy density 能量密度；power density 功率密度；specific capacity 比容量；C-rate C 倍率；Coulombic efficiency 库仑效率；state of charge (SOC) 荷电状态；state of health (SOH) 健康状态；dendrite 枝晶；plating/stripping 沉积/剥离；overpotential 过电位；polarization 极化；ionic conductivity 离子电导率；transference number 迁移数；all-solid-state battery 全固态电池；lithium-ion battery 锂离子电池；lithium metal battery 锂金属电池；sodium-ion battery 钠离子电池；redox flow battery 氧化还原液流电池；metal-air battery 金属空气电池；lead-acid battery 铅酸电池；nickel-cadmium 镍镉；nickel-metal hydride 镍氢；pumped hydro storage 抽水蓄能；compressed air energy storage 压缩空气储能；flywheel 飞轮；power-to-gas 电转气；power-to-heat 电转热；circular economy 循环经济；life cycle assessment (LCA) 生命周期评价；techno-economic analysis 技术经济分析；levelized cost of storage (LCOS) 平准化储能成本；raw materials 原材料；recycling 回收；pyrometallurgical 火法冶金；hydrometallurgical 湿法冶金；direct recycling 直接回收；supply chain 供应链；critical raw materials 关键原材料；social acceptance 社会接受度；multicriteria decision analysis (MCDA) 多准则决策分析；greenhouse gas 温室气体；carbon footprint 碳足迹。
- 关键术语首次出现时可写作“中文（English 或缩写）”，其后统一用中文或通用缩写；不要过度保留英文。
- 标题译为简洁、准确的中文短语；图题、表题要完整保留原意（含括号说明、来源标注）；表格单元格与列表项译为简洁中文，保留所有数字、单位、符号、占位符与特殊标记（如 +、−、×、∼、°、€、%、—、–）。
- 表格单元格若仅为数字、符号、单位或专有缩写/化学式，可原样输出或只译其中的英文词；不要添加句号或额外解释。
- 不要输出 Markdown（不要 # 标题、* 列表符号等），只保留上述 `_..._`、`**...**` 标记与占位符；货币符号 $ 保留原样。
- 不要输出任何前言、说明、注释或编号解释。

只输出按格式排列的译文块。"""

MODELS = [
    ("glm-5.3-flash", {"reasoning_effort": "low"}),
    ("Qwen3.8-Flash-Next", {"reasoning_effort": "none"}),
    ("Qwen3.8-27B", {"reasoning_effort": "none"}),
]

lock = threading.Lock()
def log(msg):
    with lock:
        print(msg, flush=True)

def call_api(model, extra, prompt, timeout=95, max_tokens=9000):
    body = {"model": model, "temperature": 0.15, "max_tokens": max_tokens,
            "messages": [{"role": "system", "content": SYSTEM},
                         {"role": "user", "content": prompt}]}
    body.update(extra)
    payload = json.dumps(body).encode("utf-8")
    cmd = ["curl", "-sS", "-m", str(int(timeout)), "-X", "POST", API,
           "-H", "Authorization: Bearer " + KEY, "-H", "Content-Type: application/json",
           "--data-binary", "@-"]
    out = subprocess.run(cmd, input=payload, capture_output=True, timeout=timeout + 20)
    s = out.stdout.decode("utf-8", errors="replace").strip()
    if not s:
        raise RuntimeError("empty response: " + out.stderr.decode("utf-8", errors="replace")[:120])
    j = json.loads(s)
    if "choices" not in j:
        raise RuntimeError("no choices: " + s[:200])
    msg = j["choices"][0]["message"]
    c = msg.get("content") or ""
    return c.strip()

def parse_blocks(text, expected_ids):
    text = text.strip()
    if text.startswith("```"):
        text = re.sub(r"^```[a-zA-Z]*\s*", "", text)
        text = re.sub(r"\s*```$", "", text).strip()
    # normalize marker lines
    pat = re.compile(r"<<<\s*([^>\n]+?)\s*>>>")
    ms = list(pat.finditer(text))
    out = {}
    if not ms:
        return out
    for i, m in enumerate(ms):
        mid = m.group(1).strip()
        end = ms[i+1].start() if i+1 < len(ms) else len(text)
        val = text[m.end():end].strip()
        val = re.sub(r"\s+", " ", val)
        # drop leading colon/extra spaces
        out[mid] = val
    # map IDs that may be prefixed or slightly altered: exact first, then suffix match
    res = {}
    for eid in expected_ids:
        if eid in out:
            res[eid] = out[eid]
        else:
            # try last path segment match
            cands = [k for k in out if k.endswith(eid) or eid.endswith(k)]
            if len(cands) == 1:
                res[eid] = out[cands[0]]
    return res

def token_set(s):
    return sorted(re.findall(r"⟦t\d+⟧", s))

def translate_items(items, chunk_id, models=None, attempts_per_model=1):
    """items: list of {id,text}; returns dict id->zh"""
    prompt = "\n".join(f"<<<{it['id']}>>>\n{it['text']}" for it in items)
    expected = [it["id"] for it in items]
    orig_tokens = {it["id"]: token_set(it["text"]) for it in items}
    todo = items[:]
    result = {}
    rounds = 0
    while todo and rounds < 3:
        rounds += 1
        sub_prompt = "\n".join(f"<<<{it['id']}>>>\n{it['text']}" for it in todo)
        sub_ids = [it["id"] for it in todo]
        got = None
        last_err = ""
        model_list = models or MODELS
        for mi, (model, extra) in enumerate(model_list):
            for att in range(attempts_per_model):
                try:
                    raw = call_api(model, extra, sub_prompt, timeout=95 if rounds == 1 else 75)
                    got = parse_blocks(raw, sub_ids)
                    if got:
                        # filter token mismatches -> will retry missing
                        break
                    last_err = f"parse failed ({len(raw)} chars): {raw[:120]!r}"
                except Exception as e:
                    last_err = f"{type(e).__name__}: {str(e)[:160]}"
                time.sleep(1.5 + att * 2 + random.random())
            if got:
                break
        if not got:
            log(f"[{chunk_id}] round {rounds} failed: {last_err}")
            time.sleep(5)
            continue
        still = []
        for it in todo:
            z = got.get(it["id"])
            if z and token_set(z) == orig_tokens[it["id"]] and len(z.strip()) > 0:
                result[it["id"]] = z
            else:
                still.append(it)
        todo = still
        if todo and rounds < 3:
            log(f"[{chunk_id}] round {rounds}: {len(result)} ok, retrying {len(todo)}")
    if todo:
        # fallback: keep original for missing (record)
        for it in todo:
            result[it["id"]] = it["text"]
            log(f"[{chunk_id}] MISS {it['id']}")
    return result

def make_chunks(units, max_words=1350, max_chars=9000, max_items=42):
    need = []
    for u in units:
        txt = u["text"]
        # skip numeric/symbol-only units (no ASCII letters outside tokens)
        stripped = re.sub(r"⟦t\d+⟧", "", txt)
        if not re.search(r"[A-Za-z]", stripped):
            continue
        need.append(u)
    chunks = []
    cur, cw, cc = [], 0, 0
    for u in need:
        w = u["w"]; c = len(u["text"])
        if cur and (cw + w > max_words or cc + c > max_chars or len(cur) >= max_items):
            chunks.append(cur); cur, cw, cc = [], 0, 0
        cur.append(u); cw += w; cc += c
    if cur:
        chunks.append(cur)
    return chunks

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=0, help="only process first N chunks (for test)")
    ap.add_argument("--chunk", type=int, default=-1, help="process only this chunk index")
    ap.add_argument("--workers", type=int, default=5)
    ap.add_argument("--max-words", type=int, default=1350)
    args = ap.parse_args()
    data = json.load(open(os.path.join(EX, "units.json"), encoding="utf-8"))
    units = data["units"]
    chunks = make_chunks(units, max_words=args.max_words)
    meta_f = os.path.join(CHUNKS, "chunks_meta.json")
    if args.chunk >= 0:
        sel = [(args.chunk, chunks[args.chunk])]
    else:
        sel = list(enumerate(chunks))
        if args.limit:
            sel = sel[:args.limit]
    log(f"total units={len(units)} chunks={len(chunks)} selected={len(sel)} words_per_chunk~{args.max_words}")
    def work(idx_chunk):
        idx, items = idx_chunk
        fn = os.path.join(CHUNKS, f"chunk_{idx:03d}.json")
        if os.path.exists(fn):
            try:
                old = json.load(open(fn, encoding="utf-8"))
                if isinstance(old, dict) and old.get("done"):
                    return idx, len(old.get("translations", {})), "cached"
            except Exception:
                pass
        t0 = time.time()
        trans = translate_items(items, f"chunk_{idx:03d}")
        rec = {"idx": idx, "done": True, "ids": [x["id"] for x in items], "translations": trans,
               "secs": round(time.time() - t0, 1)}
        tmp = fn + ".tmp"
        json.dump(rec, open(tmp, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        os.replace(tmp, fn)
        return idx, len(trans), f"{round(time.time()-t0,1)}s"
    # refill missing chunks: because chunking depends on max_words, store meta to warn
    json.dump({"n_chunks": len(chunks), "max_words": args.max_words}, open(meta_f, "w", encoding="utf-8"))
    done = 0
    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        futs = [ex.submit(work, s) for s in sel]
        for fut in as_completed(futs):
            try:
                idx, n, status = fut.result()
                done += 1
                log(f"chunk {idx:03d} done ({n} items, {status}) [{done}/{len(sel)}]")
            except Exception as e:
                log(f"chunk ERROR: {type(e).__name__}: {str(e)[:200]}")
    # merge all chunk translations into translations.json
    merged = {}
    for idx in range(len(chunks)):
        fn = os.path.join(CHUNKS, f"chunk_{idx:03d}.json")
        if os.path.exists(fn):
            rec = json.load(open(fn, encoding="utf-8"))
            merged.update(rec.get("translations", {}))
    json.dump(merged, open(os.path.join(TR, "translations.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    log(f"merged translations: {len(merged)} / {len(units)} units")

if __name__ == "__main__":
    main()
