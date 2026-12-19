# -*- coding: utf-8 -*-
"""Collect all translatable text units into units.json."""
import os, json, re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "work", "typst", "batterytech", "extracted")

def main():
    units = []
    seen = set()
    def add(uid, text, kind, chapter=0):
        text = re.sub(r"\s+", " ", text or "").strip()
        if not text or uid in seen:
            return
        seen.add(uid)
        units.append({"id": uid, "text": text, "kind": kind, "ch": chapter, "w": len(text.split())})

    aff_map = {}
    def add_aff(a, prefix):
        a = re.sub(r"\s+", " ", a or "").strip()
        if not a:
            return None
        if a not in aff_map:
            uid = f"aff.{len(aff_map)}"
            aff_map[a] = uid
            add(uid, a, "affiliation", 0)
        return aff_map[a]

    for i in range(1, 19):
        d = json.load(open(os.path.join(OUT, f"ch{i:02d}.json"), encoding="utf-8"))
        c = f"c{i:02d}"
        add(f"{c}.title", d["title"], "title", i)
        for k, kw in enumerate(d["keywords"]):
            add(f"{c}.kw.{k}", kw, "keyword", i)
        for k, a in enumerate(d["affiliations"]):
            add_aff(a, f"chap{i}")
        for b in d["blocks"]:
            bid = b["id"]
            if b["type"] == "heading":
                add(f"{c}.{bid}.h", b["text"], "heading", i)
            elif b["type"] == "para":
                add(f"{c}.{bid}", b["text"], "para", i)
            elif b["type"] == "list":
                for ii, item in enumerate(b["items"]):
                    for pi, txt in enumerate(item):
                        add(f"{c}.{bid}.i{ii}.p{pi}", txt, "listitem", i)
            elif b["type"] == "figure":
                add(f"{c}.{bid}.cap", b["caption"], "figcap", i)
            elif b["type"] == "table":
                pass
        for fn in d["footnotes"]:
            add(f"{c}.fn{fn['n']}", fn["text"], "footnote", i)
        for tn, t in d["tables"].items():
            add(f"{c}.tab{tn}.cap", t.get("caption", ""), "tabcap", i)
            for ri, row in enumerate(t.get("rows", [])):
                for ci, cell in enumerate(row):
                    add(f"{c}.tab{tn}.r{ri}.c{ci}", cell["text"], "cell", i)
            for ni, note in enumerate(t.get("notes", [])):
                add(f"{c}.tab{tn}.n{ni}", note, "tabnote", i)
    # front matter
    front = json.load(open(os.path.join(OUT, "front.json"), encoding="utf-8"))
    add("f.foreword.title", front["foreword"]["title"], "heading", 0)
    for k, p in enumerate(front["foreword"]["paras"]):
        add(f"f.foreword.p{k}", p, "para", 0)
    add("f.overview.title", front["overview"]["title"], "heading", 0)
    for k, p in enumerate(front["overview"]["paras"]):
        add(f"f.overview.p{k}", p, "para", 0)
    add("f.ack.title", front["acknowledgments"]["title"], "heading", 0)
    for k, p in enumerate(front["acknowledgments"]["paras"]):
        add(f"f.ack.p{k}", p, "para", 0)
    for part in front["parts"]:
        add(f"f.part{part['idx']}.title", part["title"], "parttitle", 0)
        for k, p in enumerate(part["paras"]):
            add(f"f.part{part['idx']}.p{k}", p, "para", 0)
    for k, c in enumerate(front["contributors"]):
        for a in c["affiliations"]:
            add_aff(a, "contrib")
    for li, letter in enumerate(front["index"]):
        for ei, e in enumerate(letter["entries"]):
            add(f"f.index.{li}.{ei}", e["term"], "indexterm", 0)
    # de-duplicate by text? Keep IDs (affiliations deduped)
    json.dump({"units": units, "aff_map": aff_map}, open(os.path.join(OUT, "units.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    totw = sum(u["w"] for u in units)
    print(f"units={len(units)} total_words={totw} affs={len(aff_map)}")
    from collections import Counter
    print(Counter(u["kind"] for u in units))

if __name__ == "__main__":
    main()
