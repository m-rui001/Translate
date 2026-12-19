# -*- coding: utf-8 -*-
"""Extract structured text, footnotes, captions and figures from the OBP PDF of
Bacterial Genomes: Trees and Networks into JSON for translation."""
import json, os, re, sys
import pymupdf

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
RAW = os.path.join(ROOT, "work", "typst", "bacterialgenomes", "raw", "obp.0446.pdf")
OUTDIR = os.path.join(ROOT, "work", "typst", "bacterialgenomes", "extracted")
FIGDIR = os.path.join(HERE, "figures")
os.makedirs(OUTDIR, exist_ok=True)
os.makedirs(FIGDIR, exist_ok=True)


def clean(s):
    s = s.replace("\ufeff", "").replace("\xa0", " ")
    s = re.sub(r"[ \t]+", " ", s)
    return s.strip()


def block_lines(block, fn_nums=None):
    """Extract lines from a block, keeping superscript footnote refs as {{n}},
    subscripts as _{...}, and other superscripts as ^{...}."""
    fn_nums = fn_nums or set()
    lines = []
    for ln in block["lines"]:
        spans = [sp for sp in ln["spans"] if sp["text"].strip()]
        if not spans:
            continue
        parts = []  # (kind, text)
        tail = ""
        for sp in spans:
            t = clean(sp["text"])
            if not t:
                continue
            small = sp["size"] <= 6.6
            sup = bool(sp["flags"] & 1)
            sub = bool(sp["flags"] & 2) and small and not sup
            if small and sup:
                tok = t.strip()
                toks = [x for x in re.split(r"[;,\s]+", tok) if x]
                all_fn = bool(toks) and all(x.isdigit() and int(x) in fn_nums for x in toks)
                is_exp = bool(re.search(r"10\s*$", tail))
                if all_fn and not is_exp:
                    for x in toks:
                        parts.append(("fn", x))
                elif tok in ("th", "st", "nd", "rd"):
                    parts.append(("ord", tok))
                else:
                    parts.append(("sup", tok))
            elif sub:
                parts.append(("sub", t.replace(" ", "")))
            else:
                parts.append(("n", t))
                tail = (tail + " " + t)[-20:]
        s = ""
        for kind, t in parts:
            if kind == "fn":
                s += "{{" + t + "}}"
            elif kind == "ord":
                s += t
            elif kind == "sup":
                s += "^(" + t + ")"
            elif kind == "sub":
                s += "_(" + t + ")"
            else:
                if not s:
                    s = t
                elif t[0] in ".,;:)]}%!?—–/" or s.endswith(("^(", "_(")) or s.endswith(("/", "—", "–")):
                    s += t
                else:
                    s += " " + t
        lines.append(clean(s))
    return lines


def join_lines(lines, sup_markers=None):
    """Join PDF wrapped lines into a paragraph; de-hyphenate words."""
    txt = ""
    for ln in lines:
        ln = ln.strip()
        if not ln:
            continue
        if not txt:
            txt = ln
            continue
        if txt.endswith("-") and len(txt) > 1 and ln[0].islower():
            txt = txt[:-1] + ln
        elif txt.endswith(("—", "–", "/")):
            txt = txt + ln
        elif ln.startswith(("^", "_", "{{")) or txt.endswith(("/", "—", "–", ",")):
            txt += ln
        else:
            txt += " " + ln
    return clean(txt)


def parse_footnotes(blocks):
    notes = []
    cur = None
    for b in blocks:
        for ln in block_lines(b):
            m = re.match(r"^(\d{1,3})\s*(.*)$", ln)
            if m:
                num, rest = int(m.group(1)), m.group(2).strip()
                standalone = rest == ""
                rest_ok = bool(re.match(r"^[A-Z“\"‘]|https?://|see |cf\.|e\.g\.|For |The |This |In |On |A |An |[a-z]+\s+[a-z]", rest))
                prevnum = cur["num"] if cur else 0
                if 1 <= num <= 160 and num > prevnum and (standalone or rest_ok):
                    if cur:
                        notes.append(cur)
                    cur = {"num": num, "text": rest}
                    continue
            if cur is not None:
                cur["text"] = join_lines([cur["text"], ln])
    if cur:
        notes.append(cur)
    for n in notes:
        n["text"] = clean(n["text"])
    return notes


def extract():
    doc = pymupdf.open(RAW)
    pages = {}
    fig_pages = {}
    for pno in range(1, len(doc) + 1):
        page = doc[pno - 1]
        d = page.get_text("dict")
        blocks = [b for b in d["blocks"] if b["type"] == 0 and b.get("lines")]
        kept = []
        for b in blocks:
            x0, y0, x1, y1 = b["bbox"]
            if y1 < 62 or x1 < 55 or x0 > 460:
                continue  # running header / page number / vertical header
            sizes = [sp["size"] for ln in b["lines"] for sp in ln["spans"] if sp["text"].strip()]
            if not sizes:
                continue
            kept.append((b, max(sizes), min(sizes), x0, y0, x1, y1))
        # footnotes & captions are blocks with max size <= 8.5
        small = [k for k in kept if k[1] <= 8.5]
        fnote_blocks = []
        captions = []
        for b, mx, mn, x0, y0, x1, y1 in small:
            txt = join_lines(block_lines(b))
            if re.match(r"^(Fig\.|Figure|Table)\s*\d+\.\d+", txt):
                m = re.match(r"^(Fig\.|Figure|Table)\s*(\d+\.\d+)\.?\s*(.*)$", txt)
                captions.append({"kind": "table" if m.group(1) == "Table" else "fig",
                                 "num": m.group(2), "raw": txt, "text": m.group(3)})
            else:
                fnote_blocks.append(b)
        footnotes = parse_footnotes(fnote_blocks)
        # reconstruct caption continuation blocks (separate small blocks not starting Fig.)
        # (handled by merging captions on same page below)
        fn_nums = {f["num"] for f in footnotes}
        items = []
        for b, mx, mn, x0, y0, x1, y1 in kept:
            if mx <= 8.5:
                continue  # small blocks handled separately
            lines = block_lines(b, fn_nums)
            txt = join_lines(lines)
            if not txt:
                continue
            if mx >= 13.5:
                items.append({"type": "heading", "level": 1 if mx >= 20 else 2, "text": txt})
            elif mx <= 9.5 and re.match(r"^\d+\.\d+\.", txt):
                items.append({"type": "heading", "level": 2, "text": txt})
            else:
                items.append({"type": "para", "text": txt})
        # merge captions that were split into continuation small blocks
        # (caption raw text already includes only the first block; append dangling small blocks)
        small_used = set()
        for cap in captions:
            pass
        # figure images
        imgs = page.get_images(full=True)
        if imgs:
            fig_pages[pno] = [{"xref": im[0], "w": im[2], "h": im[3]} for im in imgs]
            # save figure image (cover and figure pages)
            for im in imgs:
                xref = im[0]
                name = None
                if pno == 1:
                    name = "cover"
                else:
                    for c in captions:
                        if c["kind"] == "fig":
                            name = "fig" + c["num"]
                if name and not os.path.exists(os.path.join(FIGDIR, name + ".png")):
                    pix = pymupdf.Pixmap(doc, xref)
                    if pix.n > 4:
                        pix = pymupdf.Pixmap(pymupdf.csRGB, pix)
                    pix.save(os.path.join(FIGDIR, name + ".png"))
        pages[pno] = {"items": items, "footnotes": footnotes, "captions": captions,
                      "images": fig_pages.get(pno, [])}
    json.dump(pages, open(os.path.join(OUTDIR, "structured.json"), "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    print("pages", len(pages))
    # diagnostics: captions and footnote counts
    caps = []
    for p, v in pages.items():
        for c in v["captions"]:
            caps.append((p, c["kind"], c["num"], c["text"][:50]))
    print("captions", len(caps))
    for c in caps:
        print(c)
    print("footnotes", sum(len(v["footnotes"]) for v in pages.values()))



if __name__ == "__main__":
    extract()
