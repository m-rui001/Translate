# -*- coding: utf-8 -*-
"""QA: scan compiled PDF for layout/text/bookmark/font issues and render QA pages."""
import os, re, sys, json
import pymupdf

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
PDF = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, "out", "细菌基因组：树与网络（坟头草译）.pdf")
OUT = os.path.join(ROOT, "work", "typst", "bacterialgenomes", "qa")
os.makedirs(OUT, exist_ok=True)

doc = pymupdf.open(PDF)
print("PDF:", PDF)
print("pages:", len(doc))
toc = doc.get_toc()
print("bookmarks:", len(toc))
for t in toc[:40]:
    print("  toc", t)

alltext = []
for i, page in enumerate(doc):
    alltext.append(page.get_text())
text = "\n".join(alltext)
print("chars:", len(text), "CJK:", len(re.findall(r"[\u4e00-\u9fff]", text)))

checks = {
    "placeholder_待译": r"\[待译\]",
    "placeholder_脚注缺失": r"脚注\d+缺失",
    "braces": r"\{\{|\}\}",
    "第?": r"第\?",
    "?节": r"\?节",
    "图?": r"图\?",
    "页?": r"页\?",
    "blank_sub": r'""_\(',
    "at_ref": r"@ref",
    "TODO": r"TODO",
    "h_neg_1em": r"#h\(-1em\)",
    "latex_cmd": r"\\[A-Za-z]+",
    "question_ascii": r"\?",
    "single_dollar_odd": None,
}
for name, pat in checks.items():
    if pat is None:
        continue
    ms = re.findall(pat, text)
    print(f"scan {name}: {len(ms)}", ms[:5])

# per-page ASCII '?' excluding URLs
qpages = [(i+1, m.group(0)) for i, t in enumerate(alltext) for m in re.finditer(r"\?", t)]
if qpages:
    print("ascii ? pages:", sorted(set(p for p, _ in qpages))[:20], "count", len(qpages))

# fonts
fonts = set()
for page in doc:
    for f in page.get_fonts(full=True):
        fonts.add((f[3], f[4]))
print("fonts:")
for f in sorted(fonts):
    print("  ", f)

# locate representative pages
def find_page(s, start=1, exact=False):
    for i in range(start - 1, len(doc)):
        t = alltext[i]
        if (s in t) if not exact else (s in t[:200]):
            return i + 1
    return None

pages = {}
pages["cover"] = 1
pages["toc"] = find_page("目　录")
pages["list_figs"] = find_page("插图与表格目录", start=3)
pages["author"] = find_page("作者简介", start=3)
pages["preface"] = find_page("前言", start=4)
for ch in ["第1章", "第2章", "第3章", "第4章", "第5章", "后记"]:
    p = find_page(ch, start=5)
    if p:
        pages[ch] = p
        if ch in ("第1章", "第4章"):
            pages[ch + "_next"] = p + 1
for cap in ["图 2.1", "图 3.6", "图 5.1", "图 5.3", "图 5.13", "表 3.1", "参考文献选目", "索引"]:
    p = find_page(cap, start=4)
    if p:
        pages[cap] = p
print("representative pages:", json.dumps(pages, ensure_ascii=False))

# render selected pages
render = []
for k, p in pages.items():
    if p and p not in render:
        render.append(p)
# add equation candidate pages
for kw in ["固定概率", "ATP", "DNA 序列的成本"]:
    p = find_page(kw, start=4)
    if p and p not in render:
        render.append(p)
for p in sorted(render):
    pix = doc[p - 1].get_pixmap(dpi=110)
    pix.save(os.path.join(OUT, f"p{p:03d}.png"))
print("rendered", len(render), "pages to", OUT)
