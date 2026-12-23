#!/usr/bin/env python3
"""扫描 work/vector_review/<book>/，生成 report.json 与逐书/总览 index.html。

审核目录约定（每本书一个文件夹）：
    <book>/<stem>.png                原图（硬链接或拷贝；扩展名按原图）
    <book>/<stem>.svg                AI 手写 CeTZ 代码编译出的矢量图
    <book>/<stem>.typ                对应的 CeTZ 源代码
两者齐全才算 converted；缺一个记为 pending。

用法：
    python -X utf8 pipeline_typst/tools/vector_review_build.py [--book <name> ...]
不指定 --book 时处理 work/vector_review 下全部书目并刷新总览 index.html。
"""
from __future__ import annotations

import argparse
import html
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT / "work" / "vector_review"
IMG_EXTS = {".png", ".jpg", ".jpeg", ".webp", ".bmp", ".tif", ".tiff"}


def build_book(book: str) -> tuple[int, int]:
    d = BASE / book
    origs = sorted(
        p for p in d.iterdir()
        if p.is_file() and p.suffix.lower() in IMG_EXTS
    ) if d.is_dir() else []
    records = []
    for p in origs:
        new_svg = d / f"{p.stem}.svg"
        new_typ = d / f"{p.stem}.typ"
        rec = {
            "original": p.name,
            "new": new_svg.name,
            "source": str(p).replace("\\", "/"),
        }
        if new_svg.exists() and new_typ.exists():
            rec["status"] = "converted"
            rec["method"] = "cetz-ai"
            rec["code"] = new_typ.name
        else:
            rec["status"] = "skipped"
            rec["reason"] = "pending"
        records.append(rec)
    (d / "report.json").write_text(
        json.dumps(records, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    write_index(book, d, records)
    conv = sum(1 for r in records if r["status"] == "converted")
    return len(records), conv


def write_index(book: str, d: Path, records: list[dict]):
    conv = [r for r in records if r["status"] == "converted"]
    rows = []
    for r in conv:
        src = html.escape(r["original"])
        dst = html.escape(r["new"])
        code = html.escape(r["code"])
        rows.append(
            f'<div class="pair"><div class="cap">{src} '
            f'<span>CeTZ 重绘 · {r["new"]} · <a href="{code}">源码</a></span></div>'
            f'<div class="imgs"><figure><img src="{src}"><figcaption>原图</figcaption></figure>'
            f'<figure><img src="{dst}"><figcaption>新图 (SVG，AI 手写 CeTZ)</figcaption></figure></div></div>'
        )
    pending = len(records) - len(conv)
    doc = f"""<!doctype html><meta charset="utf-8"><title>{html.escape(book)} vector review</title>
<style>
body{{font:14px/1.5 system-ui,sans-serif;margin:20px;background:#f6f6f4;color:#222}}
.pair{{background:#fff;border:1px solid #ddd;border-radius:6px;margin:14px 0;padding:10px}}
.cap{{font-weight:600;margin-bottom:6px}} .cap span{{font-weight:400;color:#666;margin-left:8px}}
.imgs{{display:flex;gap:14px;align-items:flex-start;flex-wrap:wrap}}
figure{{margin:0}} figure img{{max-width:46vw;max-height:70vh;border:1px solid #eee}}
figcaption{{font-size:12px;color:#888;margin-top:4px}}
</style>
<h1>{html.escape(book)} · 位图 → CeTZ 矢量图审核</h1>
<p>共 {len(records)} 张候选图，已重绘 <b>{len(conv)}</b> 张，待处理 {pending} 张。
原图与 <code>&lt;stem&gt;.svg</code> 同目录；点“源码”可查看 AI 手写的 <code>&lt;stem&gt;.typ</code> 代码。</p>
{''.join(rows)}
"""
    (d / "index.html").write_text(doc, encoding="utf-8")


def build_all_index():
    rows = []
    total_img = total_conv = 0
    for d in sorted(p for p in BASE.iterdir() if p.is_dir() and not p.name.startswith("_")):
        rp = d / "report.json"
        if not rp.exists():
            continue
        recs = json.loads(rp.read_text(encoding="utf-8"))
        conv = sum(1 for r in recs if r.get("status") == "converted")
        total_img += len(recs)
        total_conv += conv
        rows.append((d.name, len(recs), conv))
    rows.sort(key=lambda x: (-x[2], x[0]))
    tr = "\n".join(
        f'<tr><td><a href="{html.escape(b)}/index.html">{html.escape(b)}</a></td>'
        f'<td>{n}</td><td>{c}</td><td>{n-c}</td></tr>'
        for b, n, c in rows
    )
    doc = f"""<!doctype html><meta charset="utf-8"><title>位图 → 矢量图审核总览</title>
<style>
body{{font:14px/1.5 system-ui,sans-serif;margin:24px;background:#f6f6f4;color:#222}}
table{{border-collapse:collapse;background:#fff}} th,td{{border:1px solid #ddd;padding:6px 12px;text-align:left}}
th{{background:#f0f0ed}} a{{color:#1558b0}}
</style>
<h1>位图 → 矢量图审核总览</h1>
<p>共 {len(rows)} 本书，{total_img} 张候选图，已重绘 <b>{total_conv}</b> 张。点书名进入逐图对比页；每本书的审核目录里原图与 <code>&lt;stem&gt;.svg</code>、<code>&lt;stem&gt;.typ</code> 放在一起。尚未替换书内图片，等待审核。</p>
<table><thead><tr><th>书目</th><th>候选</th><th>已重绘</th><th>待处理</th></tr></thead><tbody>
{tr}
</tbody></table>
"""
    (BASE / "index.html").write_text(doc, encoding="utf-8")
    print(f"books={len(rows)} candidates={total_img} converted={total_conv} -> {BASE / 'index.html'}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--book", action="append", default=[])
    args = ap.parse_args()
    books = args.book or sorted(
        p.name for p in BASE.iterdir() if p.is_dir() and not p.name.startswith("_")
    )
    for b in books:
        n, c = build_book(b)
        print(f"{b}: candidates={n} converted={c}")
    if not args.book:
        build_all_index()


if __name__ == "__main__":
    main()
