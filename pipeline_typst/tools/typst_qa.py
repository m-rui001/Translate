# -*- coding: utf-8 -*-
"""Typst 成书体检：源级版式契约检查 + PDF 文本残留扫描 + 抽样页渲染。

用法：python -X utf8 pipeline_typst/tools/typst_qa.py [--render]
输出 work/typst/_qa/report.txt 与（--render 时）每本书的抽样页 PNG。
"""
from __future__ import annotations

import argparse
import glob
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "out"
PROJECTS = ROOT / "pipeline_typst"

BAD_SOURCE = [
    (re.compile(r"leading:\s*1\.[3-9]\d*em"), "leading>1.3em"),
    (re.compile(r'""_\('), "empty-base-sub"),
    (re.compile(r'""\^\('), "empty-base-sup"),
    (re.compile(r"#h\(-1em\)"), "h(-1em)"),
    (re.compile(r'font:\s*\(?"Noto Serif SC"'), "font-chinese-first"),
]

BAD_PDF = [
    (re.compile(r"第\?|[?？]节|\?页|图\?|表\?|式\?"), "unresolved-ref"),
    (re.compile(r"\[\[|\]\]"), "bracket-marker"),
    (re.compile(r"@(?:eq|fig|sec|tbl):"), "typst-ref-leak"),
    (re.compile(r'""_\('), "empty-base-sub"),
    (re.compile(r"\\ref\b|\\cite\b|\\begin\{"), "latex-leak"),
    (re.compile(r"\bTODO\b"), "TODO"),
    (re.compile(r"\bFigure \d"), "english-caption"),
]


def scan_sources() -> list[str]:
    rows: list[str] = []
    for d in sorted(PROJECTS.iterdir()):
        if not d.is_dir() or d.name == "tools":
            continue
        typ = list(d.glob("*.typ")) + list(d.glob("chapters/*.typ"))
        if not typ:
            continue
        hits: list[str] = []
        for p in typ:
            try:
                s = p.read_text(encoding="utf-8", errors="ignore")
            except OSError:
                continue
            for rx, name in BAD_SOURCE:
                n = len(rx.findall(s))
                if n:
                    hits.append(f"{name}×{n}@{p.relative_to(PROJECTS)}")
        if hits:
            rows.append(f"[SRC] {d.name}: " + "; ".join(hits))
    return rows


def scan_pdfs() -> list[str]:
    import pymupdf

    rows: list[str] = []
    for pdf in sorted(OUT.glob("*.pdf")):
        try:
            doc = pymupdf.open(pdf)
        except Exception as exc:  # noqa: BLE001
            rows.append(f"[PDF] {pdf.name}: open-failed {exc}")
            continue
        text = "\n".join(page.get_text() for page in doc)
        hits = [f"{name}×{len(rx.findall(text))}" for rx, name in BAD_PDF if rx.search(text)]
        toc = len(doc.get_toc())
        rows.append(
            f"[PDF] {pdf.name}: pages={doc.page_count} toc={toc}"
            + ("; " + ", ".join(hits) if hits else "")
        )
        doc.close()
    return rows


def render_samples(book: str, pdf: Path) -> list[Path]:
    import pymupdf

    qa = ROOT / "work" / "typst" / "_qa" / book
    qa.mkdir(parents=True, exist_ok=True)
    doc = pymupdf.open(pdf)
    n = doc.page_count
    picks = sorted({0, min(1, n - 1), n // 4, n // 2, (3 * n) // 4, n - 1})
    saved: list[Path] = []
    for idx in picks:
        out = qa / f"p{idx + 1:04d}.png"
        doc[idx].get_pixmap(dpi=90).save(out)
        saved.append(out)
    doc.close()
    return saved


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--render", action="store_true", help="渲染每本书抽样页到 work/typst/_qa/")
    args = ap.parse_args()

    lines = [*scan_sources(), *scan_pdfs()]
    qa_dir = ROOT / "work" / "typst" / "_qa"
    qa_dir.mkdir(parents=True, exist_ok=True)
    (qa_dir / "report.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))

    if args.render:
        for pdf in sorted(OUT.glob("*.pdf")):
            slug = re.sub(r"[^\w\u4e00-\u9fff]+", "_", pdf.stem)
            saved = render_samples(slug, pdf)
            print(f"rendered {len(saved)} -> {saved[0].parent}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
