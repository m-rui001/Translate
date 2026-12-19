# -*- coding: utf-8 -*-
"""Extract structured content from the Springer EPUB of Emerging Battery Technologies."""
import os, re, json, shutil, glob
from bs4 import BeautifulSoup, NavigableString, Tag
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EPUB = os.path.join(ROOT, "work", "typst", "batterytech", "raw", "epub", "OEBPS")
HTML = os.path.join(EPUB, "html")
OUT = os.path.join(ROOT, "work", "typst", "batterytech", "extracted")
FIG = os.path.join(ROOT, "pipeline_typst", "batterytech", "figures")
os.makedirs(OUT, exist_ok=True)
os.makedirs(FIG, exist_ok=True)

def squash(s):
    s = s.replace("\u00a0", " ").replace("\u200b", "")
    s = re.sub(r"\s+", " ", s)
    return s

def img_src_to_path(src):
    return os.path.normpath(os.path.join(HTML, src))

def copy_img(src, outname):
    p = img_src_to_path(src)
    ext = os.path.splitext(p)[1].lower()
    dst = os.path.join(FIG, outname + ".png")
    if ext == ".gif" or ext == ".jpg" or ext == ".jpeg":
        im = Image.open(p)
        if im.mode in ("RGBA", "LA", "P"):
            im = im.convert("RGBA")
            bg = Image.new("RGB", im.size, (255, 255, 255))
            bg.paste(im, mask=im.split()[-1])
            im = bg
        im.save(dst, "PNG")
    else:
        shutil.copyfile(p, dst)
    return outname + ".png"

class Ctx:
    def __init__(self):
        self.tokens = {}
        self.n = 0
    def add(self, kind, content, **kw):
        self.n += 1
        tid = f"t{self.n}"
        d = {"kind": kind, "content": content}
        d.update(kw)
        self.tokens[tid] = d
        return f"⟦{tid}⟧"

def inline_node(ch, ctx):
    cls = ch.get("class") or []
    name = ch.name
    if "CitationRef" in cls:
        return squash(ch.get_text(" ", strip=True))
    if name == "sup" and ch.find("a", attrs={"epub:type": "noteref"}) is not None:
        a = ch.find("a", attrs={"epub:type": "noteref"})
        return ctx.add("fn", squash(a.get_text(strip=True)))
    if name == "sub":
        return ctx.add("sub", squash(ch.get_text()))
    if name == "sup":
        return ctx.add("sup", squash(ch.get_text()))
    if name == "i":
        return "_" + inline(ch, ctx) + "_"
    if name in ("b", "strong"):
        return "**" + inline(ch, ctx) + "**"
    if name == "br":
        return " "
    if name == "math":
        alt = ch.get("alttext") or ch.get_text()
        alt = re.sub(r"^\$\$|\$\$$", "", alt.strip()).strip()
        return ctx.add("math", alt)
    if name == "img":
        return ctx.add("img", ch.get("src"))
    if name == "a":
        return inline(ch, ctx)
    return inline(ch, ctx)

def inline(el, ctx, skip_license=False):
    """Convert inline HTML to text with token placeholders."""
    if isinstance(el, NavigableString):
        return squash(str(el))
    if not isinstance(el, Tag):
        return ""
    # If root itself is a special inline element (called from process_inline_container)
    if el.name in ("sup", "sub", "i", "b", "strong", "math", "img") or (
        "CitationRef" in (el.get("class") or [])
    ):
        pass  # handled below through generic loop only for children; special root handled by inline_node
    out = []
    for ch in el.children:
        if isinstance(ch, NavigableString):
            out.append(squash(str(ch)))
            continue
        if not isinstance(ch, Tag):
            continue
        out.append(inline_node(ch, ctx))
    s = "".join(out)
    s = re.sub(r"\s+", " ", s)
    return s.strip()

def clean_caption(capel, ctx):
    """Return (num, text)."""
    if capel is None:
        return "", ""
    cnum = capel.find(class_="CaptionNumber")
    num = squash(cnum.get_text(" ", strip=True)) if cnum else ""
    # clone caption content without number
    cc = capel.find(class_="CaptionContent")
    if cc is None:
        cc = capel
    parts = []
    for ch in cc.children:
        if isinstance(ch, Tag) and "CaptionNumber" in (ch.get("class") or []):
            continue
        if isinstance(ch, NavigableString):
            parts.append(squash(str(ch)))
        elif isinstance(ch, Tag):
            parts.append(inline(ch, ctx))
    txt = squash(" ".join(parts))
    txt = re.sub(r"^(Fig\.|Figure|Table)\s+\d+\.\d+\s*", "", txt).strip()
    txt = txt.lstrip(":;., ").strip()
    return num, txt

def parse_table(path, tabnum, ctx):
    soup = BeautifulSoup(open(path, encoding="utf-8").read(), "html.parser")
    tabdiv = soup.find("div", class_="Table")
    capel = tabdiv.find(class_="Caption") if tabdiv else soup.find("caption")
    # caption
    cnum = ""
    ctext = ""
    if capel:
        cn = capel.find(class_="CaptionNumber")
        cnum = squash(cn.get_text(" ", strip=True)) if cn else ""
        cc = capel.find(class_="CaptionContent") or capel
        parts = []
        for ch in cc.children:
            if isinstance(ch, Tag) and "CaptionNumber" in (ch.get("class") or []):
                continue
            if isinstance(ch, NavigableString):
                parts.append(squash(str(ch)))
            elif isinstance(ch, Tag):
                parts.append(inline(ch, ctx))
        ctext = squash(" ".join(parts))
        ctext = re.sub(r"^Table\s+\d+\.\d+\s*", "", ctext).strip().lstrip(":;., ").strip()
    tbl = soup.find("table")
    if tbl is None:
        # image table
        img = soup.find("img")
        out = {"num": tabnum, "caption_num": cnum, "caption": ctext, "kind": "image"}
        if img:
            out["image"] = copy_img(img.get("src"), "tab" + tabnum)
            out["alt"] = img.get("alt", "")
        return out
    rows = []
    ncols = len(tbl.find_all("col")) or 0
    for tr in tbl.find_all("tr"):
        cells = []
        for c in tr.find_all(["td", "th"], recursive=False):
            txt = inline(c, ctx)
            txt = re.sub(r"\s+", " ", txt).strip()
            cell = {
                "text": txt,
                "header": c.name == "th",
                "colspan": int(c.get("colspan") or 1),
                "rowspan": int(c.get("rowspan") or 1),
            }
            cells.append(cell)
        if cells:
            rows.append(cells)
    # extra notes after table
    notes = []
    for p in soup.find_all("p"):
        # skip caption and table-cell paragraphs
        if p.find_parent("caption") or p.find_parent(class_="Caption") or p.find_parent("table"):
            continue
        t = inline(p, ctx)
        if t:
            notes.append(t)
    if ncols == 0 and rows:
        ncols = max(sum(c["colspan"] for c in r) for r in rows)
    # resolve image tokens used in this table
    blob = json.dumps([rows, notes, ctext], ensure_ascii=False)
    k = 0
    for tid in sorted(set(re.findall(r"⟦(t\d+)⟧", blob)), key=lambda x: int(x[1:])):
        tok = ctx.tokens.get(tid)
        if tok and tok.get("kind") == "img" and not tok.get("resolved"):
            k += 1
            fn = copy_img(tok["content"], f"tab{tabnum}_{k}".replace(".", "_"))
            tok["content"] = fn
            tok["resolved"] = True
    return {"num": tabnum, "caption_num": cnum, "caption": ctext, "kind": "html",
            "ncols": ncols, "rows": rows, "notes": notes}

def parse_chapter(i):
    path = os.path.join(HTML, f"978-3-031-48359-2_Chapter_{i}.xhtml")
    soup = BeautifulSoup(open(path, encoding="utf-8").read(), "html.parser")
    h1 = soup.find("h1", class_="ChapterTitle")
    raw_title = squash(h1.get_text(" ", strip=True)) if h1 else ""
    m = re.match(r"(\d+)\.\s*(.*)", raw_title)
    authors = []
    an = soup.find("div", class_="AuthorNames")
    if an:
        for sp in an.find_all("span", class_="Author"):
            nm = sp.find("span", class_="AuthorName")
            if nm:
                authors.append(squash(nm.get_text(" ", strip=True)))
    affs = []
    af = soup.find("aside", class_="Affiliations")
    if af:
        for d in af.find_all(class_="AffiliationText"):
            affs.append(squash(d.get_text(" ", strip=True)))
    keywords = [squash(k.get_text(" ", strip=True)) for k in soup.find_all("span", class_="Keyword")]
    ctx = Ctx()
    blocks = []
    footnotes = []
    refs = []
    tables = {}

    def emit(typ, **kw):
        b = {"id": f"b{len(blocks)+1}", "type": typ}
        b.update(kw)
        blocks.append(b)
        return b

    def add_para_from_inline(text):
        text = re.sub(r"\s+", " ", text).strip()
        if text:
            emit("para", text=text)

    def process_inline_container(el):
        buf = []
        def flush():
            if buf:
                s = "".join(buf)
                add_para_from_inline(s)
                buf.clear()
        for ch in el.children:
            if isinstance(ch, NavigableString):
                buf.append(squash(str(ch)))
                continue
            if not isinstance(ch, Tag):
                continue
            cls = ch.get("class") or []
            if ch.name == "figure" and "Figure" in cls:
                flush(); handle_figure(ch); continue
            if ch.name == "div" and "Table" in cls:
                flush(); handle_table(ch); continue
            if ch.name == "div" and ("UnorderedList" in cls or "OrderedList" in cls):
                flush(); handle_list(ch); continue
            if ch.name == "div" and "Equation" in cls:
                flush(); handle_equation(ch); continue
            if ch.name == "div" and ("MediaObject" in cls):
                # image inside para? treat as figure-less image: skip/copy later
                img = ch.find("img")
                if img:
                    flush()
                    fn = copy_img(img.get("src"), f"inline{i}_{len(blocks)}")
                    emit("inlinefigure", image=fn, alt=img.get("alt", ""))
                continue
            buf.append(inline_node(ch, ctx))
        flush()

    def handle_figure(fig):
        capel = fig.find("figcaption") or fig.find(class_="Caption")
        num, cap = clean_caption(capel, ctx)
        num = num.replace("Fig.", "").strip()
        imgs = fig.find_all("img")
        files = []
        for k, im in enumerate(imgs):
            src = im.get("src")
            if not src:
                continue
            if len(imgs) == 1:
                nm = f"fig{num}"
            else:
                nm = f"fig{num}_{chr(97+k)}"
            fn = copy_img(src, nm)
            files.append(fn)
        emit("figure", num=num, caption=cap, images=files, alt=[im.get("alt", "") for im in imgs])

    def handle_table(tdiv):
        capel = tdiv.find(class_="Caption")
        num, cap = "", ""
        cnum_el = capel.find(class_="CaptionNumber") if capel else None
        num = squash(cnum_el.get_text(" ", strip=True)).replace("Table", "").strip() if cnum_el else ""
        cc = capel.find(class_="CaptionContent") if capel else None
        if cc:
            parts = []
            for ch in cc.children:
                if isinstance(ch, Tag) and "CaptionNumber" in (ch.get("class") or []):
                    continue
                if isinstance(ch, NavigableString):
                    parts.append(squash(str(ch)))
                elif isinstance(ch, Tag):
                    parts.append(inline(ch, ctx))
            cap = squash(" ".join(parts))
            cap = re.sub(r"^Table\s+\d+\.\d+\s*", "", cap).strip().lstrip(":;., ").strip()
        a = tdiv.find("a", href=re.compile(r"Table_.*\.xhtml"))
        if a:
            tf = os.path.join(HTML, a.get("href"))
            tdata = parse_table(tf, num, ctx)
        else:
            tbl = tdiv.find("table")
            tdata = {"num": num, "caption": cap, "kind": "html" if tbl else "missing",
                     "ncols": 0, "rows": [], "notes": []}
            if tbl:
                # inline table parse
                for tr in tbl.find_all("tr"):
                    cs = []
                    for c in tr.find_all(["td", "th"], recursive=False):
                        cs.append({"text": re.sub(r"\s+", " ", inline(c, ctx)).strip(),
                                   "header": c.name == "th",
                                   "colspan": int(c.get("colspan") or 1),
                                   "rowspan": int(c.get("rowspan") or 1)})
                    if cs: tdata["rows"].append(cs)
                tdata["ncols"] = max((sum(c["colspan"] for c in r) for r in tdata["rows"]), default=0)
        # ensure caption fallback
        if not tdata.get("caption"):
            tdata["caption"] = cap
        tdata["caption"] = tdata.get("caption") or cap
        tables[num] = tdata
        emit("table", num=num, caption=tdata.get("caption", ""), tkind=tdata.get("kind", "html"))

    def handle_list(ldiv):
        ordered = "OrderedList" in (ldiv.get("class") or [])
        items = []
        for li in ldiv.find_all("li", recursive=False):
            # each item may contain paragraphs; collect texts
            texts = []
            def collect_el(el):
                buf = []
                def flush():
                    s = re.sub(r"\s+", " ", "".join(buf)).strip()
                    if s: texts.append(s)
                    buf.clear()
                for ch in el.children:
                    if isinstance(ch, NavigableString):
                        buf.append(squash(str(ch))); continue
                    if not isinstance(ch, Tag): continue
                    cls = ch.get("class") or []
                    if ch.name == "p" or ("ItemContent" in cls):
                        if "ItemContent" in cls:
                            flush(); collect_el(ch); continue
                        flush(); buf.append(inline(ch, ctx)); flush(); continue
                    if ch.name == "div" and "ItemNumber" in cls:
                        continue
                    if ch.name == "div" and "ClearBoth" in cls:
                        continue
                    if ch.name == "div" and ("UnorderedList" in cls or "OrderedList" in cls):
                        flush(); collect_el(ch); continue
                    if ch.name == "figure":
                        flush(); handle_figure(ch); continue
                    buf.append(inline_node(ch, ctx))
                flush()
            collect_el(li)
            if texts:
                items.append(texts)
        if items:
            emit("list", ordered=ordered, items=items)

    def handle_equation(eq):
        numel = eq.find(class_="EquationNumber")
        num = ""
        if numel:
            num = squash(numel.get_text(" ", strip=True)).strip("() ")
        m = eq.find("math")
        latex = None
        if m is not None:
            alt = m.get("alttext") or m.get_text()
            latex = re.sub(r"^\$\$|\$\$$", "", alt.strip()).strip()
        img = eq.find("img")
        imgfile = None
        if img is not None and img.get("src"):
            imgfile = copy_img(img.get("src"), f"eq{i}_{num or len(blocks)}".replace(".", "_"))
        emit("equation", num=num, latex=latex, image=imgfile)

    def walk(el):
        for ch in el.children:
            if not isinstance(ch, Tag):
                continue
            cls = ch.get("class") or []
            name = ch.name
            if name == "h2" and "Heading" in cls:
                txt = squash(ch.get_text(" ", strip=True))
                if txt in ("Keywords", "References"):
                    continue
                numel = ch.find(class_="HeadingNumber")
                num = squash(numel.get_text(" ", strip=True)).strip() if numel else ""
                title = txt[len(num):].strip() if num and txt.startswith(num) else txt
                # rebuild title excluding number span
                if numel:
                    dup = ch.__copy__()
                    for x in dup.find_all(class_="HeadingNumber"): x.decompose()
                    title = squash(dup.get_text(" ", strip=True))
                emit("heading", level=2, num=num, text=title)
            elif name in ("h3", "h4") and "Heading" in cls:
                lvl = 3 if name == "h3" else 4
                numel = ch.find(class_="HeadingNumber")
                num = squash(numel.get_text(" ", strip=True)).strip() if numel else ""
                if numel:
                    dup = ch.__copy__()
                    for x in dup.find_all(class_="HeadingNumber"): x.decompose()
                    title = squash(dup.get_text(" ", strip=True))
                else:
                    title = squash(ch.get_text(" ", strip=True))
                emit("heading", level=lvl, num=num, text=title)
            elif name == "section":
                walk(ch)
            elif name == "p" and ("Para" in cls or "SimplePara" in cls):
                process_inline_container(ch)
            elif name == "div" and any(c in cls for c in ("Para", "UnorderedList", "OrderedList")):
                process_inline_container(ch)
            elif name == "div" and "FormalPara" in cls:
                hd = ch.find(class_="Heading", recursive=False)
                if hd is not None:
                    title = squash(hd.get_text(" ", strip=True))
                    emit("heading", level=4, num="", text=title)
                for sub in ch.children:
                    if isinstance(sub, Tag) and sub is not hd:
                        if sub.name == "div" and "Heading" in (sub.get("class") or []):
                            continue
                        if sub.name in ("p", "div") and any(c in (sub.get("class") or []) for c in ("Para", "UnorderedList", "OrderedList")):
                            process_inline_container(sub)
                        elif sub.name == "section":
                            walk(sub)
            elif name == "div" and "Acknowledgments" in cls:
                hd = ch.find(class_="Heading", recursive=False)
                emit("heading", level=2, num="", text="Acknowledgments")
                for p in ch.find_all("p"):
                    process_inline_container(p)
            elif name == "figure" and "Figure" in cls:
                handle_figure(ch)
            elif name == "div" and "Table" in cls:
                handle_table(ch)
            elif name == "div" and "Equation" in cls:
                handle_equation(ch)
            elif name == "div" and "UnorderedList" in cls:
                handle_list(ch)
            elif name == "div" and "OrderedList" in cls:
                handle_list(ch)
            elif name == "div" and "License" in cls:
                continue
            elif name == "aside" and "Bibliography" in cls:
                for li in ch.find_all("li", class_="Citation"):
                    ne = li.find(class_="CitationNumber")
                    ce = li.find(class_="CitationContent")
                    if ce is None:
                        continue
                    n = squash(ne.get_text(strip=True)).strip(".") if ne else str(len(refs)+1)
                    # text with links preserved
                    txt = ce.get_text(" ", strip=True)
                    txt = squash(txt)
                    refs.append({"n": n, "text": txt})
            elif name == "aside" and "FootnoteSection" in cls:
                for fdiv in ch.find_all(class_="Footnote"):
                    fn_no = fdiv.find(class_="FootnoteNumber")
                    fc = fdiv.find(class_="FootnoteContent")
                    if fc is None:
                        continue
                    no = squash(fn_no.get_text(strip=True)) if fn_no else str(len(footnotes)+1)
                    footnotes.append({"n": no, "text": inline(fc, ctx)})
            elif name == "div" and "ClearBoth" in cls:
                continue
            elif name == "aside" and "Affiliations" in cls:
                continue
            else:
                # fallback recurse if container
                if name in ("div", "section"):
                    walk(ch)

    ft = soup.find("div", class_="Fulltext")
    if ft is not None:
        walk(ft)
    data = {
        "num": i,
        "title": m.group(2) if m else raw_title,
        "authors": authors,
        "affiliations": affs,
        "keywords": keywords,
        "blocks": blocks,
        "footnotes": footnotes,
        "references": refs,
        "tables": tables,
        "tokens": ctx.tokens,
    }
    return data

def main():
    all_data = {}
    for i in range(1, 19):
        d = parse_chapter(i)
        all_data[i] = d
        json.dump(d, open(os.path.join(OUT, f"ch{i:02d}.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        nfig = sum(1 for b in d["blocks"] if b["type"] == "figure")
        ntab = sum(1 for b in d["blocks"] if b["type"] == "table")
        neq = sum(1 for b in d["blocks"] if b["type"] == "equation")
        npara = sum(1 for b in d["blocks"] if b["type"] == "para")
        print(f"ch{i:02d}: blocks={len(d['blocks']):3d} para={npara:3d} fig={nfig:2d} tab={ntab:2d} eq={neq:2d} refs={len(d['references']):3d} fn={len(d['footnotes'])} tokens={len(d['tokens'])}")
    print("done")

if __name__ == "__main__":
    main()
