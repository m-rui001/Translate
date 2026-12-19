"""Translate one PDF page image into Chinese Typst with an hc vision model."""
import base64, json, sys, urllib.request, os

BASE = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"

PROMPT = """You are translating Justin Thaler's monograph "Proofs, Arguments, and Zero-Knowledge" into Chinese Typst 0.15.
You receive ONE page image (and optionally its raw pdftotext text). Translate the page faithfully into Typst markup for a Chinese book.

Requirements:
1. Output ONLY Typst body content for this page, no code fences, no explanations, no page number, no running header.
2. All prose in natural, idiomatic, technically precise Chinese. Keep key technical terms with English in parentheses on first occurrence only if helpful.
3. ALL mathematics must be valid Typst math: inline $...$ and display $ ... $. Do not use Unicode math approximations (use alpha, beta, sum_(i=1)^n, cal(F), bb(F), frak, etc.). Subscripts/superscripts properly braced. Display equations preserved as in the image.
4. Preserve theorem/lemma/definition/proposition/corollary/claim/fact/protocol/remark environments with their numbering EXACTLY as printed in the page image (e.g. "**定理 2.3（...）.**" or a custom `#theorem[...]`-free bold label). Use bold labels like `*定理 2.3（单变量 Lagrange 插值）.*` and `*证明.*` / `#h(1em)□` at end of proof. Do NOT invent numbers.
5. Preserve footnotes as `#footnote[...]`.
6. Preserve section headings as `== 标题` or `=== 标题` matching level (if a heading appears).
7. Figures: if the page image shows a figure, emit a placeholder `#figure-placeholder[<figure number>]` on its own line where it appears, and give its Chinese caption as `#figcaption[图 X.Y：...]` below it. Do not attempt to draw it.
8. Pseudocode/protocol/algorithm blocks: emit within `#raw(block: true, lang: none, "......")` or fenced ```text blocks, content untranslated (fixed-width, original English/identifiers). Preserve symbols.
9. Tables: convert to `#table(...)` with translated Chinese headers/captions, math in cells as Typst math. Keep table number caption.
10. Do NOT add or omit content. Every paragraph, footnote, equation must be present. No summary.
11. Typst syntax details: use `$...$`; avoid `#` in prose except markup; use `@` carefully; quotes use Chinese “”; escaping `$` not needed inside math. For text with `_` or `*` in raw identifiers use `#raw("...")`.
"""

def call(model, img_path, extra="", temp=0.2, maxtok=16000):
    b64 = base64.b64encode(open(img_path, "rb").read()).decode()
    content = [
        {"type": "text", "text": PROMPT + ("\n\nRAW PDFTEXT (for reference, math is mangled; follow the image):\n" + extra if extra else "")},
        {"type": "image_url", "image_url": {"url": "data:image/png;base64," + b64}},
    ]
    body = {"model": model, "messages": [{"role": "user", "content": content}], "temperature": temp, "max_tokens": maxtok}
    req = urllib.request.Request(BASE, data=json.dumps(body).encode(), headers={"Content-Type": "application/json", "Authorization": "Bearer " + KEY})
    with urllib.request.urlopen(req, timeout=600) as r:
        data = json.load(r)
    return data["choices"][0]["message"]["content"], data.get("usage")

if __name__ == "__main__":
    model = sys.argv[1]
    img = sys.argv[2]
    extra = sys.argv[3] if len(sys.argv) > 3 else ""
    out, usage = call(model, img, extra)
    print(out)
    print("\n---USAGE---", usage, file=sys.stderr)
