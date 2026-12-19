# -*- coding: utf-8 -*-
import pymupdf, re, os, json
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
RAW = os.path.join(ROOT, "work", "typst", "meteo")
FIG = os.path.join(ROOT, "pipeline_typst", "meteo", "figures")
os.makedirs(FIG, exist_ok=True)
d = pymupdf.open(os.path.join(RAW, "raw", "source.pdf"))
mapping = {}
for pno in range(len(d)):
    p = d[pno]
    caps = []
    for b in p.get_text("dict")["blocks"]:
        if b["type"] != 0: continue
        txt = "\n".join("".join(sp["text"] for sp in l["spans"]) for l in b["lines"])
        fonts = set(sp["font"] for l in b["lines"] for sp in l["spans"])
        if "CMSSBX10" not in fonts: continue
        m = re.match(r"\s*Figure\s+(\d+\.\d+)", txt)
        if m: caps.append((m.group(1), pymupdf.Rect(b["bbox"]), "fig"))
        m = re.match(r"\s*Table\s+(\d+\.\d+)", txt)
        if m: caps.append((m.group(1), pymupdf.Rect(b["bbox"]), "tab"))
    if not caps: continue
    # collect graphics rects
    grects = []
    for dr in p.get_drawings():
        r = dr["rect"]
        if r.width > 0.5 or r.height > 0.5:
            grects.append(pymupdf.Rect(r.x0, r.y0, r.x1, r.y1))
    for im in p.get_image_info():
        grects.append(pymupdf.Rect(im["bbox"]))
    if not grects: continue
    caps.sort(key=lambda c: c[1].y0)
    for i, (num, crect, kind) in enumerate(caps):
        if kind != "fig": continue
        prev_bottom = caps[i-1][1].y1 if i > 0 else 0
        next_top = caps[i+1][1].y0 if i+1 < len(caps) else p.rect.y1
        # elements above the caption, after previous caption
        above = [r for r in grects if r.y0 >= prev_bottom - 2 and r.y1 <= crect.y0 + 2]
        if above:
            box = pymupdf.Rect(above[0])
            for r in above[1:]: box |= r
            box.y1 = min(box.y1, crect.y0 - 2)
        else:
            below = [r for r in grects if r.y0 >= crect.y1 - 2 and r.y1 <= next_top + 2]
            if not below:
                print("NO GRAPH", pno+1, num); continue
            box = pymupdf.Rect(below[0])
            for r in below[1:]: box |= r
            box.y0 = max(box.y0, crect.y1 + 2)
        box = pymupdf.Rect(box.x0 - 6, box.y0 - 6, box.x1 + 6, box.y1 + 6)
        box &= p.rect
        pix = p.get_pixmap(dpi=220, clip=box)
        fn = f"fig{num}.png"
        pix.save(os.path.join(FIG, fn))
        mapping[num] = {"page": pno+1, "file": fn, "w": pix.width, "h": pix.height, "rect": [round(v,1) for v in box]}
        print("FIG", num, "page", pno+1, "size", pix.width, pix.height, "rect", [round(v) for v in box])
json.dump(mapping, open(os.path.join(FIG, "mapping.json"), "w"), indent=1)
print("total figures", len(mapping))
