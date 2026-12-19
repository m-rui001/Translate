"""Build bibliography.typ from raw full.txt pages 309-329."""
import re, os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
raw = open(os.path.join(ROOT, "work", "typst", "zkproofs", "raw", "full.txt"), encoding="utf-8").read()
pages = raw.split("\f")
biblio_pages = pages[308:329]  # PDF pages 309-329 (1-indexed)
text = "\n".join(biblio_pages)
lines = text.splitlines()

entries = []
cur_key = None
cur_lines = []

def flush():
    global cur_key, cur_lines
    if cur_key is not None:
        body = ""
        for seg in cur_lines:
            seg = seg.strip()
            if not seg:
                continue
            if not body:
                body = seg
            elif body.endswith("-") and seg[:1].islower():
                body = body[:-1] + seg
            else:
                body = body + " " + seg
        body = re.sub(r"\s+", " ", body).strip()
        entries.append((cur_key, body))
    cur_key = None
    cur_lines = []

for ln in lines:
    s = ln.rstrip()
    st = s.strip()
    if st in ("Bibliography", "参考文献"):
        continue
    if re.fullmatch(r"\d{1,3}", st):
        continue
    m = re.match(r"^\s*\[([^\]]+)\]\s*(.*)$", s)
    if m and len(m.group(1)) <= 20:
        flush()
        cur_key = m.group(1)
        cur_lines = [m.group(2)]
        continue
    if cur_key is not None:
        cur_lines.append(st)
    elif st:
        # continuation of previous page? ignore
        pass
flush()

def esc(s):
    s = s.replace("\\", "\\\\")
    s = s.replace("#", "\\#").replace("$", "\\$").replace("*", "\\*").replace("_", "\\_")
    s = s.replace("@", "\\@").replace("<", "\\<").replace(">", "\\>")
    return s

out = ['// 参考文献（Bibliography）从原书 PDF 第 309–329 页提取，保留英文原条目。', '#import "template.typ": *', "", '#pagebreak(weak: true)', "", "= 参考文献", ""]
for k, b in entries:
    out.append(f'#ref-entry("{k}")[{esc(b)}]')
    out.append("")
open(os.path.join(ROOT, "pipeline_typst", "zkproofs", "bibliography.typ"), "w", encoding="utf-8").write("\n".join(out))
print("entries", len(entries))
