#!/usr/bin/env python3
"""Vectorize suitable raster figures for review.

Output layout (originals and candidates together):
    work/vector_review/<book>/<original.png>
    work/vector_review/<book>/<stem>.svg
    work/vector_review/<book>/report.json
    work/vector_review/<book>/index.html

The book PDFs are NOT touched; approval happens after visual review.
"""
from __future__ import annotations

import argparse
import hashlib
import html
import io
import json
import math
import os
import re
import shutil
import subprocess
import sys
import time
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path

import numpy as np
import vtracer
from PIL import Image, ImageFilter
from skimage.metrics import structural_similarity as ssim

ROOT = Path(__file__).resolve().parents[2]
REVIEW_ROOT = ROOT / "work" / "vector_review"
IMG_EXTS = {".png", ".jpg", ".jpeg", ".webp", ".bmp", ".tif", ".tiff"}


def is_grayscale(a: np.ndarray) -> bool:
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    spread = np.maximum(np.maximum(np.abs(r - g), np.abs(g - b)), np.abs(r - b))
    return float(np.mean(spread < 12)) > 0.97


def image_features(path: Path) -> dict:
    """Cheap image statistics used to reject photographs/gradients."""
    with Image.open(path) as im:
        im = im.convert("RGB")
        w, h = im.size
        # Analyze a bounded preview; keeps 20k-file scans fast.
        scale = min(1.0, 420.0 / max(w, h))
        small = im.resize((max(1, round(w * scale)), max(1, round(h * scale))), Image.Resampling.LANCZOS)
        a = np.asarray(small, dtype=np.float32)

    gray = a.mean(axis=2)
    q = (a // 24).astype(np.int32)
    codes = q[..., 0] * 1000000 + q[..., 1] * 1000 + q[..., 2]
    unique_q = int(np.unique(codes).shape[0])
    white = float(np.mean(gray > 235))
    near_white = float(np.mean(gray > 215))
    dark = float(np.mean(gray < 128))
    sat = float(np.mean(np.max(a, axis=2) - np.min(a, axis=2)))
    gray_span = float(np.mean(np.max(a, axis=2) - np.min(a, axis=2)))
    # Flat blocks: diagrams/line art are mostly uniform; photos are textured.
    bw = 8
    hh, ww = (gray.shape[0] // bw) * bw, (gray.shape[1] // bw) * bw
    if hh and ww:
        blocks = gray[:hh, :ww].reshape(hh // bw, bw, ww // bw, bw).transpose(0, 2, 1, 3).reshape(-1, bw * bw)
        block_mean = blocks.mean(axis=1)
        block_std = blocks.std(axis=1)
        flat_frac = float(np.mean(block_std < 5.0))
        white_blocks = float(np.mean(block_mean > 235))
    else:
        flat_frac = white_blocks = 0.0
    # Downsample edge/noise proxy
    gx = np.abs(np.diff(gray, axis=1)).mean() if gray.shape[1] > 1 else 0.0
    gy = np.abs(np.diff(gray, axis=0)).mean() if gray.shape[0] > 1 else 0.0
    edge = float((gx + gy) / 2)
    return {
        "width": w,
        "height": h,
        "unique_q": unique_q,
        "white": white,
        "near_white": near_white,
        "dark": dark,
        "sat": sat,
        "gray_span": gray_span,
        "flat_frac": flat_frac,
        "white_blocks": white_blocks,
        "edge": edge,
        "gray": is_grayscale(a),
    }


def suitable(f: dict) -> tuple[bool, str]:
    """Conservative filter: line art, diagrams, flat-color charts; not photos."""
    w, h = f["width"], f["height"]
    if max(w, h) < 50 or min(w, h) < 16:
        return False, "tiny"
    if max(w, h) > 4000:
        return False, "too_large"
    # Photographic images: little paper white / large color range / textured blocks.
    photoish = (
        f["white"] < 0.32
        and f["unique_q"] > 170
        and f["flat_frac"] < 0.45
    ) or (
        f["sat"] > 28
        and f["unique_q"] > 220
        and f["flat_frac"] < 0.55
    ) or (
        f["unique_q"] > 420
        and f["white"] < 0.55
    ) or (
        # Photos often sit on white paper too: rich colors + textured blocks.
        f["unique_q"] > 300
        and f["flat_frac"] < 0.58
    ) or (
        f["edge"] > 8
        and f["unique_q"] > 160
        and f["flat_frac"] < 0.50
    )
    if photoish:
        return False, "photo_like"
    # Diagram / line art / chart on a light page.
    if f["gray"] and f["white"] >= 0.25 and f["unique_q"] <= 240:
        return True, "mono_line_art" if f["white"] >= 0.45 else "mono_ink"
    if f["white"] >= 0.38 and f["unique_q"] <= 420:
        return True, "color_diagram"
    if f["near_white"] >= 0.55 and f["unique_q"] <= 260:
        return True, "color_chart"
    return False, "low_flatness_or_too_rich"


def svg_dimensions(svg: str) -> tuple[int, int] | None:
    m = re.search(r'<svg[^>]*\bwidth="([0-9.]+)(?:px)?"[^>]*\bheight="([0-9.]+)', svg)
    if m:
        return int(float(m.group(1))), int(float(m.group(2)))
    return None


def add_white_bg(svg: str) -> str:
    if "<rect" in svg[:3000] and "width=\"100%\"" in svg[:3000]:
        return svg
    m = re.search(r"<svg[^>]*>", svg)
    if not m:
        return svg
    return svg[:m.end()] + '\n<rect width="100%" height="100%" fill="#ffffff"/>' + svg[m.end():]


def normalize_svg_size(svg: str, orig_w: int, orig_h: int) -> str:
    """Keep original intrinsic size, but preserve the upscaled vector coordinates."""
    m = re.search(r'<svg[^>]*>', svg)
    if not m:
        return svg
    tag = m.group(0)
    wm = re.search(r'\bwidth="([0-9.]+)', tag)
    hm = re.search(r'\bheight="([0-9.]+)', tag)
    if not (wm and hm):
        return svg
    uw, uh = float(wm.group(1)), float(hm.group(1))
    newtag = tag
    newtag = re.sub(r'\bwidth="[^"]+"', f'width="{orig_w}"', newtag, count=1)
    newtag = re.sub(r'\bheight="[^"]+"', f'height="{orig_h}"', newtag, count=1)
    if 'viewBox=' in newtag:
        newtag = re.sub(r'\bviewBox="[^"]+"', f'viewBox="0 0 {uw:g} {uh:g}"', newtag, count=1)
    else:
        newtag = newtag[:-1] + f' viewBox="0 0 {uw:g} {uh:g}">'
    return svg[:m.start()] + newtag + svg[m.end():]


def render_svg(svg: str, w: int, h: int) -> np.ndarray:
    import resvg_py
    png = resvg_py.svg_to_bytes(svg_string=svg, width=w, height=h, background="#ffffff")
    im = Image.open(io.BytesIO(png)).convert("RGB")
    return np.asarray(im)


def evaluate_svg(svg: str, orig: Image.Image) -> dict:
    w, h = orig.size
    scale = min(1.0, 520.0 / max(w, h))
    ew, eh = max(1, round(w * scale)), max(1, round(h * scale))
    img = render_svg(svg, ew, eh)
    base = orig.convert("RGB")
    if scale < 1.0:
        base = base.resize((ew, eh), Image.Resampling.LANCZOS)
    arr = np.asarray(base)
    if arr.shape != img.shape:
        img = np.asarray(Image.fromarray(img).resize((ew, eh), Image.Resampling.LANCZOS))
    s = float(ssim(arr, img, channel_axis=2, data_range=255))
    mae = float(np.abs(arr.astype(np.float32) - img.astype(np.float32)).mean())
    ga = arr.mean(axis=2) < 180
    gb = img.mean(axis=2) < 180
    inter = np.logical_and(ga, gb).sum()
    union = np.logical_or(ga, gb).sum()
    iou = float(inter / union) if union else 1.0
    return {"ssim": round(s, 4), "mae": round(mae, 2), "ink_iou": round(iou, 4)}


def prepare_input(src: Path, mode: str, scratch: Path) -> Path:
    """Denoise and upsample small text-bearing charts before tracing.

    VTracer needs enough pixels to keep thin glyph strokes; a 2x upsample
    markedly improves chart labels while the SVG is normalized back to the
    original intrinsic dimensions.
    """
    with Image.open(src) as im:
        im = im.convert("RGB")
        w, h = im.size
        max_side = max(w, h)
        scale = 1.5 if max_side <= 1800 else 1.0
        if mode == "mono":
            g = im.convert("L")
            g = g.filter(ImageFilter.MedianFilter(3))
            if scale != 1.0:
                g = g.resize((round(w * scale), round(h * scale)), Image.Resampling.LANCZOS)
            out = scratch / (src.stem + "_" + src.suffix.lstrip(".") + "_mono.png")
            g.save(out)
            return out
        f = im.filter(ImageFilter.MedianFilter(3))
        if scale != 1.0:
            f = f.resize((round(w * scale), round(h * scale)), Image.Resampling.LANCZOS)
        out = scratch / (src.stem + "_" + src.suffix.lstrip(".") + "_color.png")
        f.save(out)
        return out


def trace_candidates(src: Path, mode: str, scratch: Path) -> list[tuple[str, str, str]]:
    """Return (label, svg_text, method) candidates."""
    inp = prepare_input(src, mode, scratch)
    cands: list[tuple[str, str, str]] = []
    out_file = scratch / (src.stem + "_" + src.suffix.lstrip(".") + "_tmp.svg")

    configs: list[tuple[str, vtracer.Config]] = []
    if mode == "mono":
        configs.append(("vtracer-bw", vtracer.Config.bw()))
        # A slightly gentler binary tracing for anti-aliased grey line art.
        configs.append(("vtracer-mono-spline", vtracer.Config(
            hierarchical="stacked", mode="spline", filter_speckle=2,
            corner_threshold=60, length_threshold=4.0, max_iterations=10,
            splice_threshold=45, path_precision=2, binary_threshold=160,
        )))
    else:
        configs.append(("vtracer-poster", vtracer.Config.poster()))
        configs.append(("vtracer-color32", vtracer.Config(
            hierarchical="stacked", mode="spline", filter_speckle=4,
            color_precision=6, layer_difference=16, corner_threshold=60,
            length_threshold=4.0, max_iterations=10, splice_threshold=45,
            path_precision=2, max_colors=32,
        )))
        configs.append(("vtracer-color16", vtracer.Config(
            hierarchical="stacked", mode="spline", filter_speckle=6,
            color_precision=5, layer_difference=24, corner_threshold=60,
            length_threshold=4.0, max_iterations=10, splice_threshold=45,
            path_precision=2, max_colors=16,
        )))
    for label, cfg in configs:
        try:
            vtracer.convert_file(str(inp), str(out_file), cfg)
            svg = out_file.read_text(encoding="utf-8")
            svg = add_white_bg(svg)
            cands.append((label, svg, label))
            if mode == "mono" and label == "vtracer-bw":
                # Fast path: most line art is faithful with bw; only try potrace if poor.
                with Image.open(src) as _im:
                    _orig = _im.convert("RGB")
                try:
                    _m = evaluate_svg(svg, _orig)
                    if _m["ssim"] >= 0.90:
                        continue
                except Exception:
                    pass
        except Exception:
            continue
    # Optional fallback: potrace only when vtracer bw was weak (pure-binary line art).
    if mode == "mono":
        _first = next((c for c in cands if c[0] == "vtracer-bw"), None)
        _need_potrace = _first is None
        if _first is not None:
            try:
                with Image.open(src) as _im:
                    _m = evaluate_svg(_first[1], _im.convert("RGB"))
                _need_potrace = not (_m["ssim"] >= 0.90)
            except Exception:
                _need_potrace = True
    if mode == "mono" and _need_potrace:
        try:
            import potrace
            from PIL import ImageOps
            im = Image.open(inp).convert("L")
            # Potrace traces dark pixels; downsample huge images for speed only if needed.
            bmp = potrace.Bitmap(im)
            path = bmp.trace(turdsize=4, alphamax=1.0, opticurve=True, opttolerance=0.2)
            parts = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{im.width}" height="{im.height}" viewBox="0 0 {im.width} {im.height}">',
                     '<rect width="100%" height="100%" fill="#ffffff"/>']
            for curve in path:
                d = []
                for seg in curve:
                    if seg.is_corner:
                        d.append(f"L{seg.c.x:.2f},{seg.c.y:.2f} L{seg.end_point.x:.2f},{seg.end_point.y:.2f}")
                    else:
                        d.append(f"C{seg.c1.x:.2f},{seg.c1.y:.2f} {seg.c2.x:.2f},{seg.c2.y:.2f} {seg.end_point.x:.2f},{seg.end_point.y:.2f}")
                if d:
                    parts.append(f'<path d="M{curve.start_point.x:.2f},{curve.start_point.y:.2f} ' + " ".join(d) + ' Z" fill="#000000"/>')
            parts.append("</svg>")
            cands.append(("potrace", "\n".join(parts), "potrace"))
        except Exception:
            pass
    return cands


def _bw_cfg():
    cfg = vtracer.Config.bw()
    cfg.filter_speckle = 1
    return cfg


def choose_best(src: Path, mode: str, scratch: Path) -> tuple[dict | None, str]:
    with Image.open(src) as im:
        orig = im.convert("RGB")
    inp = prepare_input(src, mode, scratch)
    out_file = scratch / f"{src.stem}_{src.suffix.lstrip('.')}_tmp.svg"
    if mode == "mono":
        label = "vtracer-mono"
        cfg = vtracer.Config(
            hierarchical="stacked", mode="spline", filter_speckle=1,
            corner_threshold=60, length_threshold=4.0, max_iterations=10,
            splice_threshold=45, path_precision=2, binary_threshold=160)
    else:
        label = "vtracer-color24"
        cfg = vtracer.Config(
            hierarchical="stacked", mode="spline", filter_speckle=1,
            color_precision=6, layer_difference=12, corner_threshold=45,
            length_threshold=2.5, max_iterations=10, splice_threshold=45,
            path_precision=2, max_colors=24)
    try:
        vtracer.convert_file(str(inp), str(out_file), cfg)
        svg = add_white_bg(out_file.read_text(encoding="utf-8"))
        svg = normalize_svg_size(svg, orig.width, orig.height)
        metrics = evaluate_svg(svg, orig)
        size = len(svg.encode("utf-8"))
        if size > 2_500_000:
            return None, f"{label}:too_big:{size}"
        rec = {"method": label, "config": label, "svg_bytes": size, **metrics,
               "score": round(metrics["ssim"] + 0.04 * metrics["ink_iou"], 4), "svg": svg}
        return rec, ""
    except Exception as e:
        return None, f"{label}:{e}"


def link_or_copy(src: Path, dst: Path):
    if dst.exists():
        return
    try:
        os.link(src, dst)
    except OSError:
        shutil.copy2(src, dst)


def convert_one(src: Path, review_dir: Path, scratch: Path, force: bool = False, new_name: str | None = None) -> dict:
    stem = src.stem
    if new_name is None:
        new_name = f"{stem}.svg"
    dst_svg = review_dir / new_name
    feat = image_features(src)
    ok, why = suitable(feat)
    rec = {
        "original": src.name,
        "new": new_name,
        "status": "skipped",
        "reason": why,
        "features": {k: (round(v, 3) if isinstance(v, float) else v) for k, v in feat.items()},
    }
    if not ok:
        for stale in (dst_svg, review_dir / src.name):
            if stale.exists():
                stale.unlink()
        return rec
    if dst_svg.exists() and not force:
        # Reuse an already generated candidate; still copy the original for review.
        if not (review_dir / src.name).exists():
            link_or_copy(src, review_dir / src.name)
        rec["status"] = "converted"
        rec["reason"] = "cached"
        return rec

    mode = "mono" if feat["gray"] else "color"
    best, err = choose_best(src, mode, scratch)
    if best is None:
        rec["reason"] = "trace_failed:" + err
        return rec
    # Quality thresholds: mono needs crisp ink overlap; color needs perceptual similarity.
    if mode == "mono":
        pass_quality = best["ssim"] >= 0.88 and best["ink_iou"] >= 0.50
    else:
        pass_quality = best["ssim"] >= 0.87 and best["mae"] <= 22
    if not pass_quality:
        for stale in (dst_svg, review_dir / src.name):
            if stale.exists():
                stale.unlink()
        rec["reason"] = f"low_quality:{best['config']}:ssim={best['ssim']},iou={best['ink_iou']}"
        rec["metrics"] = {k: v for k, v in best.items() if k != "svg"}
        return rec

    svg = best["svg"]
    dst_svg.write_text(svg, encoding="utf-8")
    link_or_copy(src, review_dir / src.name)
    rec.update({
        "status": "converted",
        "reason": "",
        "mode": mode,
        "method": best["method"],
        "config": best["config"],
        "svg_bytes": best["svg_bytes"],
        "ssim": best["ssim"],
        "mae": best["mae"],
        "ink_iou": best["ink_iou"],
        "score": best["score"],
    })
    return rec


def figure_dirs(book: str, args) -> list[Path]:
    proj = ROOT / "pipeline_typst" / book
    dirs = [p for p in proj.glob("**/figures") if p.is_dir()]
    if not dirs and (proj / "figures").is_dir():
        dirs = [proj / "figures"]
    return sorted(set(dirs))


def valid_report(book: str) -> bool:
    rp = REVIEW_ROOT / book / "report.json"
    if not rp.exists():
        return False
    try:
        recs = json.loads(rp.read_text(encoding="utf-8"))
    except Exception:
        return False
    if not recs:
        return False
    if any(r.get("status") == "converted" for r in recs):
        return not any(str(r.get("reason", "")).startswith(("error:", "trace_failed:")) for r in recs)
    return not any(str(r.get("reason", "")).startswith(("error:", "trace_failed:")) for r in recs)


def write_index(book: str, review_dir: Path, records: list[dict]):
    conv = [r for r in records if r.get("status") == "converted"]
    rows = []
    for r in conv:
        src = html.escape(r["original"])
        dst = html.escape(r["new"])
        m = f"SSIM {r.get('ssim', '-')} · IoU {r.get('ink_iou', '-')} · {r.get('config', '-')} · {r.get('svg_bytes', 0)/1024:.1f} KB"
        rows.append(
            f'<div class="pair"><div class="cap">{src} <span>{m}</span></div>'
            f'<div class="imgs"><figure><img src="{src}"><figcaption>原图</figcaption></figure>'
            f'<figure><img src="{dst}"><figcaption>新图 (SVG)</figcaption></figure></div></div>'
        )
    doc = f"""<!doctype html><meta charset="utf-8"><title>{html.escape(book)} vector review</title>
<style>
body{{font:14px/1.5 system-ui,sans-serif;margin:20px;background:#f6f6f4;color:#222}}
h1{{font-size:20px}} .meta{{color:#666;margin-bottom:16px}}
.pair{{background:#fff;border:1px solid #ddd;border-radius:8px;padding:12px;margin:14px 0}}
.cap{{font-weight:600;margin-bottom:8px}} .cap span{{font-weight:400;color:#777;font-size:12px;margin-left:8px}}
.imgs{{display:grid;grid-template-columns:1fr 1fr;gap:12px;align-items:start}}
figure{{margin:0;background:#fafafa;border:1px solid #eee;padding:8px;text-align:center}}
figure img{{max-width:100%;max-height:520px;height:auto}} figcaption{{font-size:12px;color:#888;margin-top:6px}}
</style><h1>{html.escape(book)}：位图 → 矢量图审核</h1>
<div class="meta">共 {len(records)} 张图，已转换 {len(conv)} 张；原图与 <code>&lt;stem&gt;.svg</code> 同目录。尚未替换书内图片。</div>
{''.join(rows)}
"""
    (review_dir / "index.html").write_text(doc, encoding="utf-8")


def _worker_run(task):
    src, review_dir, scratch, force, new_name = task
    try:
        return convert_one(src, review_dir, scratch, force, new_name)
    except Exception as e:
        return {"original": src.name, "new": new_name, "status": "skipped", "reason": f"error:{e}"}


def process_book(book: str, args) -> dict:
    dirs = figure_dirs(book, args)
    out_book = REVIEW_ROOT / book
    out_book.mkdir(parents=True, exist_ok=True)
    files: list[Path] = []
    for d in dirs:
        for p in sorted(d.iterdir()):
            if p.is_file() and p.suffix.lower() in IMG_EXTS:
                files.append(p)
    if getattr(args, "limit", 0):
        files = files[:args.limit]
    if not files:
        return {"book": book, "images": 0, "converted": 0, "review_dir": str(out_book)}
    scratch = REVIEW_ROOT / "_scratch" / book
    scratch.mkdir(parents=True, exist_ok=True)
    records = []
    t0 = time.time()
    from collections import Counter
    stem_counts = Counter(p.stem for p in files)
    def new_name_for(p: Path) -> str:
        if stem_counts[p.stem] > 1:
            return f"{p.stem}_{p.suffix.lstrip('.').lower()}.svg"
        return f"{p.stem}.svg"
    nw = min(max(1, args.workers), len(files))
    if nw <= 1:
        records = [_worker_run((p, out_book, scratch, args.force, new_name_for(p))) for p in files]
        for p, rec in zip(files, records):
            rec["source"] = str(p.relative_to(ROOT)).replace("\\", "/")
    else:
        with ProcessPoolExecutor(max_workers=nw) as ex:
            futs = {ex.submit(_worker_run, (p, out_book, scratch, args.force, new_name_for(p))): p for p in files}
            for fut in as_completed(futs):
                p = futs[fut]
                try:
                    rec = fut.result()
                except Exception as e:
                    rec = {"original": p.name, "new": new_name_for(p), "status": "skipped", "reason": f"error:{e}"}
                rec["source"] = str(p.relative_to(ROOT)).replace("\\", "/")
                records.append(rec)
    order = {p.name: i for i, p in enumerate(files)}
    records.sort(key=lambda r: order.get(r["original"], 0))
    (out_book / "report.json").write_text(json.dumps(records, ensure_ascii=False, indent=2), encoding="utf-8")
    write_index(book, out_book, records)
    # Clean scratch (safe because output is in review dir)
    shutil.rmtree(scratch, ignore_errors=True)
    conv = sum(1 for r in records if r.get("status") == "converted")
    print(f"{book}: {conv}/{len(records)} converted in {time.time()-t0:.1f}s -> {out_book}", flush=True)
    return {"book": book, "images": len(records), "converted": conv, "seconds": round(time.time()-t0, 1), "review_dir": str(out_book)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--book", action="append", default=[], help="book project name (repeatable)")
    ap.add_argument("--all", action="store_true", help="all projects with figures")
    ap.add_argument("--workers", type=int, default=4)
    ap.add_argument("--limit", type=int, default=0, help="sample first N images per book")
    ap.add_argument("--force", action="store_true")
    ap.add_argument("--skip-done", action="store_true", help="skip books with a complete report.json")
    ap.add_argument("--list", action="store_true", help="list books with figure counts")
    args = ap.parse_args()
    books = args.book[:]
    if args.all:
        books = sorted(p.name for p in (ROOT / "pipeline_typst").iterdir()
                       if p.is_dir() and any(d.name == "figures" for d in p.glob("**/figures")))
    if args.list:
        rows = []
        for b in sorted(p.name for p in (ROOT / "pipeline_typst").iterdir() if p.is_dir()):
            n = sum(1 for d in figure_dirs(b, args) for p in d.iterdir()
                    if p.is_file() and p.suffix.lower() in IMG_EXTS)
            if n:
                rows.append((n, b))
        for n, b in sorted(rows, reverse=True):
            print(f"{n:5d} {b}")
        return
    if not books:
        ap.error("--book or --all required")
    REVIEW_ROOT.mkdir(parents=True, exist_ok=True)
    for b in books:
        if args.skip_done and valid_report(b):
            print(f"SKIP {b} (done)", flush=True)
            continue
        process_book(b, args)


if __name__ == "__main__":
    main()
