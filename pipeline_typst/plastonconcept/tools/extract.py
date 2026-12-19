# -*- coding: utf-8 -*-
"""Extract page text and cropped figure images from the Springer PDF."""
import os, re, json, sys
import pymupdf

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "plastonconcept", "raw")
PDF = os.path.join(RAW, "book.pdf")
PAGEDIR = os.path.join(RAW, "pages")
FIGDIR = os.path.join(RAW, "figures")
os.makedirs(PAGEDIR, exist_ok=True)
os.makedirs(FIGDIR, exist_ok=True)

doc = pymupdf.open(PDF)
N = len(doc)
FIG_RE = re.compile(r'^(Fig\.\s*\d+\.\d+)\s+')
TAB_RE = re.compile(r'^(Table\s*\d+\.\d+)\s*')

def expand(r, g):
    return pymupdf.Rect(r.x0 - g, r.y0 - g, r.x1 + g, r.y1 + g)

def cluster_rects(rects, gap=6.0):
    n = len(rects)
    if n == 0:
        return []
    parent = list(range(n))
    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a
    def union(a, b):
        ra, rb = find(a), find(b)
        if ra != rb:
            parent[rb] = ra
    ex = [expand(r, gap) for r in rects]
    for i in range(n):
        for j in range(i + 1, n):
            if ex[i].intersects(ex[j]):
                union(i, j)
    groups = {}
    for i in range(n):
        groups.setdefault(find(i), []).append(rects[i])
    out = []
    for g in groups.values():
        r = g[0]
        for q in g[1:]:
            r = r | q
        out.append(r)
    return out

def block_info(b):
    x0, y0, x1, y1, txt, bno, btype = b
    return pymupdf.Rect(x0, y0, x1, y1), txt.strip()

def page_graphics(p):
    W, H = p.rect.width, p.rect.height
    rects = []
    for im in p.get_image_info():
        r = pymupdf.Rect(im["bbox"])
        if r.width < 4 or r.height < 4:
            continue
        if r.y1 < 48 or r.y0 > H - 25:
            continue
        rects.append(r)
    for dr in p.get_drawings():
        r = dr["rect"]
        if r.width < 1 and r.height < 1:
            continue
        if r.height < 0.8 and r.width > 250:
            continue
        if r.width < 0.8 and r.height < 15:
            continue
        if r.y1 < 48 or r.y0 > H - 25:
            continue
        rects.append(r)
    return rects

def assign_box(cr, fig_caps, rects, label_blocks):
    """Return bounding box of graphics belonging to caption cr."""
    is_side = cr.width < 200
    chosen = []
    if is_side:
        # figure sits to the right of the side caption
        cand = [r for r in rects if r.x0 > cr.x1 - 10 and r.x1 > cr.x1 + 20]
        # assign each candidate by vertical distance to caption centers
        def vlast(r):
            cy = (r.y0 + r.y1) / 2
            return min(range(len(fig_caps)), key=lambda k: abs(cy - (fig_caps[k][0].y0 + fig_caps[k][0].y1) / 2))
        myidx = next(k for k, (c, _) in enumerate(fig_caps) if c == cr)
        chosen = [r for r in cand if vlast(r) == myidx]
        if not chosen:
            # fallback: rects vertically overlapping caption and to the right
            chosen = [r for r in cand if r.y1 > cr.y0 - 20 and r.y0 < cr.y1 + 120]
    else:
        # full-width caption: normally placed below the figure
        prev_bottom = 48.0
        for c, _ in fig_caps:
            if c.y1 < cr.y0 - 2:
                prev_bottom = max(prev_bottom, c.y1)
        chosen = [r for r in rects if r.y0 >= prev_bottom - 4 and r.y1 <= cr.y0 + 3 and r.x1 > cr.x0]
        if not chosen:
            nxt_top = 1e9
            for c, _ in fig_caps:
                if c.y0 > cr.y1 + 2:
                    nxt_top = min(nxt_top, c.y0)
            chosen = [r for r in rects if r.y0 >= cr.y1 - 4 and r.y1 <= nxt_top + 4 and r.x1 > cr.x0]
    cls = cluster_rects(chosen, gap=6.0)
    cls = [c for c in cls if c.width > 12 and c.height > 10]
    if not cls:
        return None
    def gap(c):
        dx = max(cr.x0 - c.x1, c.x0 - cr.x1, 0)
        dy = max(cr.y0 - c.y1, c.y0 - cr.y1, 0)
        if is_side:
            dy = 0
        return (dx * dx + dy * dy) ** 0.5
    cls.sort(key=gap)
    box = pymupdf.Rect(cls[0])
    # absorb nearby small label text blocks
    changed = True
    while changed:
        changed = False
        for br, tx in label_blocks:
            if expand(box, 9).intersects(br) and not box.contains(br):
                # avoid merging another caption
                if any(FIG_RE.match(tx) for _ in [0]):
                    continue
                nr = box | br
                if nr != box:
                    box = nr
                    changed = True
    return box

captions = []
for pn in range(1, N + 1):
    p = doc[pn - 1]
    W, H = p.rect.width, p.rect.height
    blocks = [block_info(b) for b in p.get_text("blocks")]
    rects = page_graphics(p)
    caps = []
    for r, tx in blocks:
        if r.y0 < 48:
            continue
        if FIG_RE.match(tx) or TAB_RE.match(tx):
            caps.append((r, tx))
    fig_caps = [(r, tx) for r, tx in caps if FIG_RE.match(tx)]
    tab_caps = [(r, tx) for r, tx in caps if TAB_RE.match(tx)]
    label_blocks = []
    for r, tx in blocks:
        if not tx or r.y0 < 48 or r.y1 > H - 25:
            continue
        if FIG_RE.match(tx) or TAB_RE.match(tx):
            continue
        if len(tx) < 110 and r.width < 300 and r.height < 45:
            if r.x0 < 60 and r.width > 280 and len(tx) > 80:
                continue
            label_blocks.append((r, tx))
    cap_records = []
    matched_boxes = {}
    for cr, ctx in fig_caps:
        num = re.match(r'Fig\.\s*(\d+\.\d+)', ctx).group(1)
        box = assign_box(cr, fig_caps, rects, label_blocks)
        rec = {"num": num, "caption_en": ctx, "page": pn, "file": None}
        if box is not None:
            cl = pymupdf.Rect(box)
            is_side = cr.width < 200
            pad = 3.0
            clip = pymupdf.Rect(cl.x0 - pad, cl.y0 - pad, cl.x1 + pad, cl.y1 + pad)
            clip = pymupdf.Rect(max(clip.x0, 0), max(clip.y0, 48), min(clip.x1, W), min(clip.y1, H - 27))
            if is_side:
                clip.x0 = min(max(clip.x0, cr.x1 + 1), clip.x1 - 10)
            else:
                clip.y1 = min(clip.y1, cr.y0 - 2)
            # ensure no other caption falls inside
            for ocr, octx in fig_caps:
                if ocr == cr:
                    continue
                if ocr.y0 > clip.y0 and ocr.y1 < clip.y1 and ocr.x0 >= clip.x0 and ocr.x1 <= clip.x1:
                    clip.y1 = min(clip.y1, ocr.y0 - 1)
            fn = f"fig_{num.replace('.', '_')}.png"
            if clip.width > 8 and clip.height > 8:
                pix = p.get_pixmap(clip=clip, dpi=220)
                pix.save(os.path.join(FIGDIR, fn))
                rec["file"] = fn
                rec["clip"] = [round(v, 1) for v in clip]
                rec["w_pt"] = round(clip.width, 1)
                rec["h_pt"] = round(clip.height, 1)
                matched_boxes[num] = clip
            else:
                print(f"WARN page {pn} empty clip {num}", file=sys.stderr)
        else:
            print(f"WARN page {pn} unmatched caption {ctx[:50]!r}", file=sys.stderr)
        cap_records.append(rec)
        captions.append(rec)
    tab_records = [{"caption_en": ctx, "page": pn, "bbox": list(cr)} for cr, ctx in tab_caps]
    body = []
    for r, tx in blocks:
        if not tx:
            continue
        if r.y0 < 48:
            continue
        if r.y1 > H - 26:
            continue
        if FIG_RE.match(tx) or TAB_RE.match(tx):
            continue
        inside = False
        for cl in matched_boxes.values():
            ctr = pymupdf.Point((r.x0 + r.x1) / 2, (r.y0 + r.y1) / 2)
            if cl.contains(ctr):
                inside = True
                break
        if inside:
            continue
        body.append((r, tx))
    body.sort(key=lambda z: (round(z[0].y0, 1), z[0].x0))
    body_text = "\n\n".join(tx for r, tx in body)
    with open(os.path.join(PAGEDIR, f"{pn:03d}.txt"), "w", encoding="utf-8") as f:
        f.write(f"=== PAGE {pn} ===\n")
        f.write(body_text + "\n")
        for rec in cap_records:
            f.write(f"\n[FIGURE {rec['num']}] {rec['caption_en']}\n")
        for rec in tab_records:
            f.write(f"\n[TABLE] {rec['caption_en']}\n")
    print(f"page {pn}: body_blocks={len(body)} figs={len(cap_records)}", flush=True)

with open(os.path.join(RAW, "figures.json"), "w", encoding="utf-8") as f:
    json.dump(captions, f, ensure_ascii=False, indent=1)
print("TOTAL captions", len(captions), "with files", sum(1 for c in captions if c["file"]))
