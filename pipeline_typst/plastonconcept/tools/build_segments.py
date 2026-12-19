# -*- coding: utf-8 -*-
"""Merge cleaned pages into logical paragraphs and build translation segments + caption jobs."""
import os, re, json

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "plastonconcept", "raw")
data = json.load(open(os.path.join(RAW, "pages_clean.json"), encoding="utf-8"))

HEAD_RE = re.compile(r'^\d+(?:\.\d+){1,2}\s*\n')
SENT_END = re.compile(r'[.!?:;]["”’)]?\s*$')

def dehyphen(t):
    """Process a single paragraph: fix hyphenated line breaks and join lines."""
    def f(m):
        a, b = m.group(1), m.group(2)
        if b[:1].isupper():
            return a + '-' + b
        if len(a) <= 4:
            return a + b
        return a + '-' + b
    t = re.sub(r'([A-Za-z]+)-\s*\n\s*([A-Za-z]+)', f, t)
    t = re.sub(r'\s*\n\s*', ' ', t)
    return t

def split_sentences(text, maxlen):
    if len(text) <= maxlen:
        return [text]
    # split at sentence-ending punctuation followed by space
    parts = re.split(r'(?<=[.!?])\s+(?=[A-Z0-9“"(\[])', text)
    chunks = []; cur = ''
    for p in parts:
        if not cur:
            cur = p
        elif len(cur) + 1 + len(p) <= maxlen:
            cur += ' ' + p
        else:
            chunks.append(cur); cur = p
    if cur: chunks.append(cur)
    # hard split overly long chunks
    out = []
    for c in chunks:
        while len(c) > maxlen * 1.4:
            cut = c.rfind(' ', 0, maxlen)
            if cut < maxlen * 0.5: cut = maxlen
            out.append(c[:cut].strip()); c = c[cut:].strip()
        if c: out.append(c)
    return out

segs_all = {}
meta_all = {}
caps_all = []
for ch_str, cd in data.items():
    ch = int(ch_str)
    pages = cd["pages"]
    blocks = []
    for pg in pages:
        b = pg["body_en"]
        paras = [re.sub(r'\s+', ' ', dehyphen(p)).strip() for p in re.split(r'\n\s*\n', b) if p.strip()]
        blocks.append((pg["page"], paras))
    # merge continuation paragraphs across page boundaries
    merged = []  # (text, page)
    for page, paras in blocks:
        if not paras: continue
        if merged:
            prev_text = merged[-1][0]
            first = paras[0]
            if (not SENT_END.search(prev_text)) and (not HEAD_RE.match(first)) and len(prev_text) > 20:
                merged[-1] = (prev_text + ' ' + first, merged[-1][1])
                paras = paras[1:]
        for p in paras:
            merged.append((p, page))
    # build segments: pack paragraphs up to ~1400 chars, each segment has text and kind info
    segs = []
    seg_meta = []  # new_para flag aligned with segs
    cur = []
    cur_len = 0
    next_new_para = True
    for text, page in merged:
        # don't split headings from following paragraph; include heading in following segment
        n = len(text)
        if cur and cur_len + n + 2 > 1100:
            segs.append('\n\n'.join(cur)); seg_meta.append({"new_para": next_new_para})
            cur = []; cur_len = 0; next_new_para = True
        if n > 1200:
            # split long paragraph at sentences
            pieces = split_sentences(text, 1000)
        else:
            pieces = [text]
        for pi, pc in enumerate(pieces):
            if cur and cur_len + len(pc) + 2 > 1100:
                segs.append('\n\n'.join(cur)); seg_meta.append({"new_para": next_new_para})
                cur = []; cur_len = 0; next_new_para = (pi == 0)
            cur.append(pc); cur_len += len(pc) + 2
    if cur:
        segs.append('\n\n'.join(cur)); seg_meta.append({"new_para": next_new_para})
    segs_all[ch] = segs
    meta_all[ch] = seg_meta
    # captions
    for pg in pages:
        for c in pg["caps"]:
            if "num" in c:
                caps_all.append({"num": c["num"], "caption_en": re.sub(r'\s+', ' ', c["caption_en"]).strip()})
    print(f"ch{ch}: blocks={len(merged)} segments={len(segs)} maxlen={max((len(s) for s in segs), default=0)} caps={sum(1 for pg in pages for c in pg['caps'] if 'num' in c)}")

os.makedirs(os.path.join(RAW, "segments"), exist_ok=True)
json.dump(segs_all, open(os.path.join(RAW, "segments.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
json.dump(meta_all, open(os.path.join(RAW, "segments_meta.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
json.dump(caps_all, open(os.path.join(RAW, "captions_en.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("total captions", len(caps_all), "unique", len(set(c['num'] for c in caps_all)))
