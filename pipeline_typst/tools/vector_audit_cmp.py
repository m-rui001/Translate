#!/usr/bin/env python3
"""为严格审核生成「原图 / CeTZ 重绘」上下对照图。

用法：
    python -X utf8 pipeline_typst/tools/vector_audit_cmp.py <stem> [<stem> ...]
    python -X utf8 pipeline_typst/tools/vector_audit_cmp.py --all
输出：work/scratch/audit/<stem>_cmp.png（上：原图；下：当前 <stem>.typ 渲染）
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
# 成品与原始位图都在书内 figures/ 目录（不再复制到 work/vector_review）
FIG = ROOT / "pipeline_typst" / BOOK / "figures"
OUT = ROOT / "work" / "scratch" / "audit"
OUT.mkdir(parents=True, exist_ok=True)


def build(stem: str) -> tuple[str, bool, str]:
    orig = FIG / f"{stem}.png"
    typ = FIG / f"{stem}.typ"
    svg = FIG / f"{stem}.svg"
    if not orig.exists() or not typ.exists():
        return stem, False, "missing original/typ"
    # 1) 重编 SVG（确保 typ 与 svg 一致）
    r = subprocess.run(
        ["typst", "compile", "--format", "svg", str(typ), str(svg)],
        capture_output=True, text=True, encoding="utf-8", errors="replace",
    )
    if r.returncode != 0:
        return stem, False, "compile ERR: " + (r.stderr or "")[:300]
    # 2) 渲染 PNG 预览
    png = OUT / f"{stem}_preview.png"
    r = subprocess.run(
        ["typst", "compile", "--format", "png", "--ppi", "180", str(typ), str(png)],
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
    d.text((6, 5), f"ORIGINAL  {stem}.png  {o.width}x{o.height}", fill=(20, 40, 90))
    cmp.paste(o2, (0, bar))
    y2 = bar + oh + 4
    d.rectangle([0, y2, w, y2 + bar], fill=(228, 246, 232))
    d.text((6, y2 + 5), f"REDRAW (CeTZ)  {stem}.typ", fill=(20, 80, 40))
    cmp.paste(n2, (0, y2 + bar))
    cmp.save(OUT / f"{stem}_cmp.png")
    return stem, True, f"ok {o.width}x{o.height}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("stems", nargs="*")
    ap.add_argument("--all", action="store_true")
    args = ap.parse_args()
    if args.all:
        stems = sorted(p.name[:-4] for p in FIG.glob("*.typ"))
    else:
        stems = args.stems
    bad = []
    with ThreadPoolExecutor(max_workers=8) as ex:
        for stem, ok, msg in ex.map(build, stems):
            if not ok:
                bad.append((stem, msg))
    print(f"built {len(stems) - len(bad)}/{len(stems)} -> {OUT}")
    for s, m in bad:
        print("BAD", s, m)


if __name__ == "__main__":
    main()
