"""Turn a heading-delimited HTML ebook into the pipeline's chapter JSON format.

Project Gutenberg Australia publishes its titles as HTML rather than the
plain-text files gutenberg.org serves. Those pages put the chapter headings in
``<h2>`` tags (often just a bare number) and wrap paragraphs in ``<p>``,
``<pre>`` for tables and verse, and ``<blockquote>`` for quotations. This
extractor walks the body in document order, starts a chapter at each numbered
or Roman-numeral heading, carries a preceding ``PART``/``BOOK``/``VOLUME``
heading into the chapter title, and ignores everything before the first
chapter (title page, contents) and after the last (``THE END``, footer).

Inline ``<i>``/``<em>`` becomes the pipeline's ``⟦i⟧…⟦/i⟧`` marker; ``<pre>``
keeps its line breaks inside a single paragraph block; all whitespace is
otherwise folded. It is deliberately dependency-light: BeautifulSoup with the
stdlib ``html.parser`` backend.

Usage:
    python pipeline_gutenberg/extract_html.py --book wiganpier
"""
from __future__ import annotations

import argparse
import glob
import json
import os
import re
import sys

from bs4 import BeautifulSoup, NavigableString, Tag

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

CHAPTER_RE = re.compile(r"^(?:CHAPTER\s+)?(?:\d+|[IVXLCDM]+)\.?$", re.I)
PART_RE = re.compile(r"^(?:PART|BOOK|VOLUME)\s+\S.*$", re.I)
WS = re.compile(r"[ \t\r\n\u00a0]+")


def inline(el) -> str:
    """Text of an element with italics marked and <br> turned into newlines."""
    if isinstance(el, NavigableString):
        return str(el)
    if not isinstance(el, Tag):
        return ""
    if el.name in ("script", "style"):
        return ""
    inner = "".join(inline(c) for c in el.children)
    if el.name in ("i", "em"):
        s = inner.strip()
        return f"⟦i⟧{s}⟦/i⟧" if s else ""
    if el.name == "br":
        return "\n"
    return inner


def p_text(el) -> str:
    return WS.sub(" ", inline(el)).strip()


def pre_text(el) -> str:
    """Keep a <pre> block's line structure, dropping blank lines."""
    raw = inline(el).replace("\r", "")
    lines = [WS.sub(" ", ln).strip() for ln in raw.split("\n")]
    return "\n".join(ln for ln in lines if ln)


def block_for(el: Tag) -> list[dict]:
    if el.name == "p":
        t = p_text(el)
        return [{"type": "p", "text": t}] if t else []
    if el.name == "pre":
        t = pre_text(el)
        return [{"type": "p", "text": t}] if t else []
    if el.name == "blockquote":
        ps = el.find_all("p", recursive=False)
        if ps:
            out: list[dict] = []
            for p in ps:
                out.extend(block_for(p))
            return out
        t = p_text(el)
        return [{"type": "p", "text": t}] if t else []
    return []


def extract(html: str) -> list[tuple[str, list[dict]]]:
    soup = BeautifulSoup(html, "html.parser")
    body = soup.body or soup

    chapters: list[tuple[str, list[dict]]] = []
    part = ""
    cur_title: str | None = None
    cur_blocks: list[dict] = []  # type: ignore[assignment]

    def flush() -> None:
        nonlocal cur_title, cur_blocks
        if cur_title is not None:
            chapters.append((cur_title, cur_blocks))
        cur_title, cur_blocks = None, []

    for el in body.children:
        if not isinstance(el, Tag):
            continue
        if el.name in ("h1", "h2", "h3", "h4"):
            text = WS.sub(" ", el.get_text(" ", strip=True)).strip()
            if not text:
                continue
            if PART_RE.match(text):
                flush()
                part = text
                continue
            if CHAPTER_RE.match(text):
                flush()
                cur_title = f"{part} {text}" if part else text
                cur_blocks = [{"type": "head", "text": cur_title}]
                continue
            # Any other heading (Contents, THE END) ends the running chapter.
            flush()
            continue
        if cur_title is not None:
            cur_blocks.extend(block_for(el))
    flush()
    return chapters


def run(book: str) -> dict:
    import books_meta
    meta = books_meta.BOOKS[book]
    src = os.path.join(ROOT, "work", "work_gutenberg", "src", book + ".html")
    out = os.path.join(ROOT, "work", "work_gutenberg", book, "src")
    os.makedirs(out, exist_ok=True)

    html = open(src, encoding="utf-8", errors="replace").read()
    chapters = extract(html)

    for old in glob.glob(os.path.join(out, "c*.json")):
        os.remove(old)
    index, kept = [], 0
    for title, blocks in chapters:
        paras = [b for b in blocks if b["type"] == "p" and b["text"].strip()]
        if not paras:
            continue
        kept += 1
        cid = f"c{kept:03d}"
        chars = sum(len(b["text"]) for b in blocks)
        json.dump({"id": cid, "title": title, "blocks": blocks},
                  open(os.path.join(out, cid + ".json"), "w", encoding="utf-8"),
                  ensure_ascii=False, indent=1)
        index.append({"id": cid, "title": title, "paras": len(paras), "chars": chars})

    json.dump({"book": book, "lang": meta["lang"], "structure": "html-headings",
               "title_zh": meta["title_zh"], "chapters": index},
              open(os.path.join(out, "index.json"), "w", encoding="utf-8"),
              ensure_ascii=False, indent=2)
    total = sum(x["chars"] for x in index)
    return {"book": book, "chapters": kept, "chars": total, "out": out,
            "index": index}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--book", required=True)
    a = ap.parse_args()
    sys.stdout.reconfigure(encoding="utf-8")
    r = run(a.book)
    print(f"{r['book']:16s} ch={r['chapters']:3d} chars={r['chars']:,}")
    for c in r["index"]:
        print(f"  {c['id']} {c['title']:20s} paras={c['paras']:3d} chars={c['chars']:7,}")


if __name__ == "__main__":
    main()
