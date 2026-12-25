#!/usr/bin/env python3
"""为严格审核生成「原图 / CeTZ 重绘」上下对照图。

用法：
    python -X utf8 pipeline_typst/tools/vector_audit_cmp.py <stem> [<stem> ...] [--book <book>]
    python -X utf8 pipeline_typst/tools/vector_audit_cmp.py --all [--book <book>]
输出：work/scratch/audit/<stem>_cmp.png（multiphaseprocesses）或
      work/scratch/audit/<book>/<stem>_cmp.png（其他书），上：原图；下：当前 <stem>.typ 渲染。
"""
from __future__ import annotations

import argparse
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
BOOK = "multiphaseprocesses"
FIG = ROOT / "pipeline_typst" / BOOK / "figures"
OUT = ROOT / "work" / "scratch" / "audit"
OUT.mkdir(parents=True, exist_ok=True)
BOOK_DIR = FIG.parent
IMG_EXTS = ("png", "jpg", "jpeg", "webp", "bmp")


def _find_orig(stem: str) -> Path | None:
    for ext in IMG_EXTS:
        p = FIG / f"{stem}.{ext}"
        if p.exists():
            return p
    return None


def build(stem: str) -> tuple[str, bool, str]:
    orig = _find_orig(stem)
    typ = FIG / f"{stem}.typ"
    svg = FIG / f"{stem}.svg"
    if not orig or not typ.exists():
        return stem, False, "missing original/typ"
    # 1) 重编 SVG（确保 typ 与 svg 一致）
    r = subprocess.run(
        ["typst", "compile", "--format", "svg", "--root", str(BOOK_DIR), str(typ), str(svg)],
        capture_output=True, text=True, encoding="utf-8", errors="replace",
    )
    if r.returncode != 0:
        return stem, False, "compile ERR: " + (r.stderr or "")[:300]
    # 2) 渲染 PNG 预览
    png = OUT / f"{stem}_preview.png"
    r = subprocess.run(
        ["typst", "compile", "--format", "png", "--ppi", "180", "--root", str(BOOK_DIR), str(typ), str(png)],
        capture_output=True, text=True, encoding="utf-8", errors="replace",
    )
    if r.returncode != 0:
        return stem, False, "png ERR: " + (r.stderr or "")[:300]
    # 3) 拼上下对照图（等宽、顶部标注）
    o = Image.open(orig).convert("RGB")
    n = Image.open(png).convert("RGB")
    w = min(1200, max(o.width, 600))
    oh = round(o.height * w / o.width)
    nh = round(n.height * w / n.width)
    o2 = o.resize((w, oh), Image.Resampling.LANCZOS)
    n2 = n.resize((w, nh), Image.Resampling.LANCZOS)
    bar = 22
    cmp = Image.new("RGB", (w, oh + nh + bar * 2 + 8), "white")
    d = ImageDraw.Draw(cmp)
    d.rectangle([0, 0, w, bar], fill=(228, 238, 250))
    d.text((6, 5), f"ORIGINAL  {stem}.{orig.suffix.lstrip('.')}  {o.width}x{o.height}", fill=(20, 40, 90))
    cmp.paste(o2, (0, bar))
    y2 = bar + oh + 4
    d.rectangle([0, y2, w, y2 + bar], fill=(228, 246, 232))
    d.text((6, y2 + 5), f"REDRAW (CeTZ)  {stem}.typ", fill=(20, 80, 40))
    cmp.paste(n2, (0, y2 + bar))
    cmp.save(OUT / f"{stem}_cmp.png")
    return stem, True, f"ok {o.width}x{o.height}"


def main():
    global BOOK, FIG, OUT, BOOK_DIR
    ap = argparse.ArgumentParser()
    ap.add_argument("stems", nargs="*")
    ap.add_argument("--all", action="store_true")
    ap.add_argument("--book", default=BOOK)
    args = ap.parse_args()
    BOOK = args.book
    FIG = ROOT / "pipeline_typst" / BOOK / "figures"
    BOOK_DIR = FIG.parent
    OUT = (ROOT / "work" / "scratch" / "audit") if BOOK == "multiphaseprocesses" else (ROOT / "work" / "scratch" / "audit" / BOOK)
    OUT.mkdir(parents=True, exist_ok=True)
    stems = args.stems
    if args.all or not stems:
        stems = sorted(p.stem for p in FIG.glob("*.typ"))
    ok = fail = 0
    with ThreadPoolExecutor(max_workers=6) as ex:
        for stem, good, msg in ex.map(build, stems):
            if good:
                ok += 1
            else:
                fail += 1
                print(f"[FAIL] {stem}: {msg}")
    print(f"built {ok + fail}: ok={ok} fail={fail} -> {OUT}")
    return 0 if fail == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
