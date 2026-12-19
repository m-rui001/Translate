"""Extract PDF page text with super/subscript markers for translation."""
import pymupdf, sys

def page_text(page):
    d = page.get_text("dict")
    lines_out = []
    blocks = [b for b in d["blocks"] if b["type"] == 0]
    blocks.sort(key=lambda b: (round(b["bbox"][1] / 4), b["bbox"][0]))
    for b in blocks:
        for l in b.get("lines", []):
            spans = l["spans"]
            if not spans:
                continue
            ys = {}
            for s in spans:
                ys[round(s["origin"][1], 1)] = ys.get(round(s["origin"][1], 1), 0) + len(s["text"])
            base = max(ys, key=ys.get)
            maxsize = max(s["size"] for s in spans)
            parts = []
            for s in spans:
                t = s["text"]
                if not t:
                    continue
                sz = s["size"]
                dy = s["origin"][1] - base
                if len(spans) > 1 and sz < maxsize * 0.86 and dy < -0.8:
                    parts.append("^{" + t.strip() + "}" if t.strip() else t)
                elif len(spans) > 1 and sz < maxsize * 0.86 and dy > 0.8:
                    parts.append("_{" + t.strip() + "}" if t.strip() else t)
                else:
                    parts.append(t)
            line = "".join(parts).strip()
            if line:
                lines_out.append(line)
    return "\n".join(lines_out)

if __name__ == "__main__":
    doc = pymupdf.open(sys.argv[1])
    for p in map(int, sys.argv[2:]):
        print(f"===== PAGE {p} =====")
        print(page_text(doc[p - 1]))
