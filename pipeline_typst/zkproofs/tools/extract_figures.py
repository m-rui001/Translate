"""Detect and crop figures from the PDF, using caption bboxes and vector/image graphics."""
import pymupdf, json, os, re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
PDF = os.path.join(ROOT, "work", "typst", "zkproofs", "raw", "ProofsArgsAndZK.pdf")
OUT = os.path.join(ROOT, "pipeline_typst", "zkproofs", "figures")
os.makedirs(OUT, exist_ok=True)

doc = pymupdf.open(PDF)
manifest = {}

for pno, page in enumerate(doc, 1):
    blocks = page.get_text("blocks")
    caps = []
    for b in blocks:
        t = b[4].strip()
        m = re.match(r"(Figure|Table)\s+(\d+\.\d+):", t)
        if m:
            caps.append((m.group(1), m.group(2), b[:4]))
    if not caps:
        continue
    gfx = []
    for d in page.get_drawings():
        r = d["rect"]
        if r.width > 1 or r.height > 1:
            gfx.append((r.x0, r.y0, r.x1, r.y1))
    for info in page.get_image_info(xrefs=True):
        r = pymupdf.Rect(info["bbox"])
        gfx.append((r.x0, r.y0, r.x1, r.y1))
    for typ, label, cb in caps:
        if typ != "Figure":
            continue
        cx0, cy0, cx1, cy1 = cb
        colx0, colx1 = cx0 - 8, cx1 + 8
        cand = []
        for g in gfx:
            gx0, gy0, gx1, gy1 = g
            if gy1 <= cy0 + 1.5 and gy1 >= cy0 - 360 and gx1 >= colx0 and gx0 <= colx1:
                ox = min(gx1, colx1) - max(gx0, colx0)
                if ox > 2:
                    cand.append(g)
        if not cand:
            print("NO GFX", pno, label)
            continue
        cand.sort(key=lambda g: g[3], reverse=True)
        sel = []
        cur_top = cy0
        for g in cand:
            if g[3] >= cur_top - 28:
                sel.append(g)
                cur_top = min(cur_top, g[1])
        if not sel:
            sel = [cand[0]]
        x0 = min(g[0] for g in sel)
        y0 = min(g[1] for g in sel)
        x1 = max(g[2] for g in sel)
        y1 = max(g[3] for g in sel)
        x0 = max(36, x0 - 4); x1 = min(page.rect.width - 36, x1 + 4)
        y0 = max(36, y0 - 6); y1 = min(y1 + 4, cy0 - 2)
        if x1 - x0 < 20 or y1 - y0 < 15:
            print("BAD", pno, label, [round(v, 1) for v in (x0, y0, x1, y1)])
            continue
        key = f"fig{label}"
        fn = os.path.join(OUT, key + ".png")
        clip = pymupdf.Rect(x0, y0, x1, y1)
        pix = page.get_pixmap(clip=clip, dpi=220)
        pix.save(fn)
        manifest[key] = {"page": pno, "bbox": [round(x0, 1), round(y0, 1), round(x1, 1), round(y1, 1)], "file": key + ".png"}
        print("CROP", key, pno, [round(v, 1) for v in (x0, y0, x1, y1)], pix.width, pix.height)

json.dump(manifest, open(os.path.join(OUT, "manifest.json"), "w"), indent=2)
