#!/usr/bin/env python3
"""Build the top-level review index for work/vector_review/<book>/."""
from __future__ import annotations
import html
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT / "work" / "vector_review"


def main():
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
<p>共 {len(rows)} 本书，{total_img} 张候选图，已转换 <b>{total_conv}</b> 张。点书名进入逐图对比页；每本书的审核目录里原图与 <code>&lt;stem&gt;.svg</code> 放在一起。尚未替换书内图片，等待审核。</p>
<table><thead><tr><th>书目</th><th>候选</th><th>已转换</th><th>跳过</th></tr></thead><tbody>
{tr}
</tbody></table>
"""
    (BASE / "index.html").write_text(doc, encoding="utf-8")
    print(f"books={len(rows)} candidates={total_img} converted={total_conv} -> {BASE / 'index.html'}")


if __name__ == "__main__":
    main()
