# -*- coding: utf-8 -*-
"""Prepare translation chunks (body paragraphs, footnotes, captions) from structured extraction."""
import json, os, re

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
EX = os.path.join(ROOT, "work", "typst", "bacterialgenomes", "extracted")
WORK = os.path.join(ROOT, "work", "typst", "bacterialgenomes")
CHUNKS = os.path.join(WORK, "chunks")
os.makedirs(os.path.join(CHUNKS, "body"), exist_ok=True)
os.makedirs(os.path.join(CHUNKS, "notes"), exist_ok=True)
os.makedirs(os.path.join(CHUNKS, "captions"), exist_ok=True)
os.makedirs(os.path.join(WORK, "translated", "body"), exist_ok=True)
os.makedirs(os.path.join(WORK, "translated", "notes"), exist_ok=True)
os.makedirs(os.path.join(WORK, "translated", "captions"), exist_ok=True)

P = json.load(open(os.path.join(EX, "structured.json"), encoding="utf-8"))

# chapter definitions: id, title key, page range (inclusive)
CHAPTERS = [
    ("preface", "preface", 18, 21),
    ("ch1", "1", 22, 49),
    ("ch2", "2", 50, 81),
    ("ch3", "3", 82, 123),
    ("ch4", "4", 124, 177),
    ("ch5", "5", 178, 235),
    ("afterword", "afterword", 236, 237),
]

# manual overrides for garbled formula blocks (by page and prefix)
OVERRIDES = {
    "114": [
        ("P( n_(A) = n_(B) = 500", "P(n_A = n_B = 500, N = 1000) = binom(1000, 500) × 0.5^500 × 0.5^500"),
        ("1000) 500 ×", None),
        ("P( n_(A) = 0, N = 1000) = (", "P(n_A = 0, N = 1000) = binom(1000, 0) × 0.5^0 × 0.5^1000"),
        ("1000) 0 ×", None),
    ],
    "115": [
        ("P( n_(A) = 0, N = 100) = (", "P(n_A = 0, N = 100) = binom(100, 0) × 0.5^0 × 0.5^100"),
        ("100) 0 ×", None),
        ("P( n_(A) = 0, N = 10) = (", "P(n_A = 0, N = 10) = binom(10, 0) × 0.5^0 × 0.5^10"),
        ("10) 0 ×", None),
    ],
    "116": [
        ("P = 1 − e^(−2)^(s)", "P = (1 − e^(−2s)) / (1 − e^(−4 N_e s))"),
        ("1 − e^(−4)^(Ne)^(2)^(s)", None),
    ],
    "122": [
        ("As a fractional cost of the total cellular energy requirement, .",
         "As a fractional cost of the total cellular energy requirement, s~RNA,1000bp,mammal~ ≈ −2 × 10^(−7)."),
    ],
}

# table rows on printed page 93 (PDF 93) to skip from body
TABLE_SKIP_PREFIXES = [
    "Gene function No of genes Example genes",
    "Replication 13 dnaB", "Transcription 8 deaD", "Translation 96 alaS",
    "DNA repair, restriction and modification", "3 nth, polA, ung",
    "Protein processing 15 map", "Cellular processes 5 ftsZ",
    "Energy and intermediary metabolism", "56 eno, gapA",
]


def norm_para(text, fn_nums):
    """Convert combined superscript footnote markers into {{n}} and tidy spaces."""
    def repl(m):
        toks = [x for x in re.split(r"[;,\s]+", m.group(1)) if x]
        if toks and all(x.isdigit() and int(x) in fn_nums for x in toks):
            return "".join("{{" + str(int(x)) + "}}" for x in toks)
        return m.group(0)
    text = re.sub(r"\^\(([\d;,\s]+)\)", repl, text)
    text = re.sub(r"\s+", " ", text).strip()
    text = text.replace(" ,", ",").replace(" .", ".")
    return text


def ends_terminal(t):
    t = t.rstrip()
    return bool(t) and t[-1] in ".?!:;”’\")\]]"


def is_formula_start(t):
    return bool(re.match(r"^[A-Za-zσδ][A-Za-z0-9_, ]*\s*[=~≈]", t)) or bool(re.match(r"^P\(", t))


def build_chapter(chid, key, a, b):
    notes = []
    for pg in range(a, b + 1):
        notes.extend(P[str(pg)]["footnotes"])
    fn_by_num = {n["num"]: n["text"] for n in notes}
    items = []
    pending = []  # figure/table markers waiting to be inserted
    last_page = None

    def flush_pending():
        nonlocal pending
        if pending:
            items.extend(pending)
            pending = []

    for pg in range(a, b + 1):
        pdata = P[str(pg)]
        fn_nums = {f["num"] for f in pdata["footnotes"]}
        # place captions at page start as pending markers
        for c in pdata["captions"]:
            kind = "fig" if c["kind"] == "fig" else "table"
            pending.append({"kind": kind, "num": c["num"]})
        raw_items = pdata["items"]
        overrides = OVERRIDES.get(str(pg), [])
        body_seen = 0
        for it in raw_items:
            typ = it["type"]
            txt = it.get("text", "")
            if typ == "heading":
                # chapter heading only at start page; section headings keyed by number
                m = re.match(r"^(\d+\.\d+)\.?\s+(.*)$", txt)
                if not m:
                    continue
                hkey = m.group(1)
                htxt = txt.strip()
                # repair known heading footnote marker (5.4 carries footnote 61 in superscript size 8.2)
                fn_marks = []
                if hkey == "5.4":
                    htxt = re.sub(r"\s*61\s*$", "", htxt)
                    fn_marks = ["61"]
                flush_pending()
                items.append({"kind": "sec", "key": hkey, "en": htxt, "fn": fn_marks})
                last_page = pg
                continue
            if typ != "para":
                continue
            # skip table rows
            if pg == 93 and any(txt.startswith(pre) for pre in TABLE_SKIP_PREFIXES):
                continue
            # overrides
            skip = False
            for pre, rep in overrides:
                if txt.startswith(pre):
                    if rep is None:
                        skip = True
                    else:
                        txt = rep
                    break
            if skip:
                continue
            txt = norm_para(txt, fn_nums)
            if not txt:
                continue
            # continuation merge with previous paragraph
            merge = False
            if items and items[-1]["kind"] == "para":
                prev = items[-1]["text"]
                cross = (last_page is None) or (pg > last_page)
                if (not ends_terminal(prev) or (txt and txt[0].islower())) and not (is_formula_start(txt) and not prev.rstrip().endswith(("(", "called"))):
                    if cross or prev.rstrip().endswith(("(", "called")) or txt[0].islower():
                        merge = True
                if merge:
                    if prev.endswith("-") and txt and txt[0].islower():
                        items[-1]["text"] = prev[:-1] + txt
                    else:
                        items[-1]["text"] = prev.rstrip() + " " + txt
            if not merge:
                flush_pending()
                items.append({"kind": "para", "text": txt})
            last_page = pg
    flush_pending()
    return {"id": chid, "key": key, "notes": fn_by_num, "items": items}


body = []
all_notes = {}
for chid, key, a, b in CHAPTERS:
    ch = build_chapter(chid, key, a, b)
    body.append(ch)
    all_notes[chid] = ch["notes"]

json.dump(body, open(os.path.join(EX, "body.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
json.dump(all_notes, open(os.path.join(EX, "footnotes.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)

# validation
print("=== chapters ===")
for ch in body:
    paras = [it for it in ch["items"] if it["kind"] == "para"]
    words = sum(len(it["text"].split()) for it in paras)
    marks = []
    for it in ch["items"]:
        if it["kind"] == "para":
            marks += [int(x) for x in re.findall(r"\{\{(\d+)\}\}", it["text"])]
        elif it["kind"] == "sec":
            marks += [int(x) for x in it.get("fn", [])]
    notenums = set(ch["notes"])
    missing = sorted(n for n in notenums if n not in marks)
    extra = sorted(set(marks) - notenums)
    print(ch["id"], "items", len(ch["items"]), "paras", len(paras), "words", words,
          "notes", len(ch["notes"]), "missing_marks", missing, "extra_marks", extra,
          "figs", sum(1 for it in ch["items"] if it["kind"] == "fig"),
          "tables", sum(1 for it in ch["items"] if it["kind"] == "table"))

# build body translation chunks
def chunk_paragraphs(chid, items, max_words=1150, max_paras=6):
    jobs = []
    cur = []
    cur_words = 0
    pending_markers = []
    def flush():
        nonlocal cur, cur_words, pending_markers
        if cur:
            jobs.append({"id": f"{chid}_{len(jobs):02d}", "chapter": chid,
                         "paras": cur, "markers_before": pending_markers})
            cur = []
            cur_words = 0
            pending_markers = []
    # track paragraph positions with markers: use item index mapping separately;
    # chunk marker list = non-para items encountered before first paragraph of chunk
    seg = []
    # We assign each paragraph a global sequence index and record markers by position.
    # Simpler: chunks are contiguous slices of paragraph-index list; markers are kept in body.json.
    paras = [it["text"] for it in items if it["kind"] == "para"]
    cur = []
    cur_words = 0
    for i, p in enumerate(paras):
        w = len(p.split())
        if cur and (cur_words + w > max_words or len(cur) >= max_paras):
            jobs.append({"id": f"{chid}_{len(jobs):02d}", "chapter": chid, "start": i - len(cur), "end": i, "paras": cur})
            cur = []
            cur_words = 0
        cur.append(p)
        cur_words += w
    if cur:
        jobs.append({"id": f"{chid}_{len(jobs):02d}", "chapter": chid, "start": len(paras) - len(cur), "end": len(paras), "paras": cur})
    # record paragraph indices on body items for reassembly
    return jobs

all_jobs = []
for ch in body:
    jobs = chunk_paragraphs(ch["id"], ch["items"])
    all_jobs.extend(jobs)
    for j in jobs:
        json.dump(j, open(os.path.join(CHUNKS, "body", j["id"] + ".json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("body chunks", len(all_jobs), "total words", sum(len(p.split()) for j in all_jobs for p in j["paras"]))

# footnote chunks (per chapter, batch by words)
note_jobs = []
for chid, notes in all_notes.items():
    cur, cw = [], 0
    idx = 0
    for n, txt in sorted(notes.items()):
        w = len(txt.split())
        if cur and cw + w > 900:
            note_jobs.append({"id": f"{chid}_{idx:02d}", "chapter": chid, "text": "\n".join(cur)})
            cur, cw = [], 0
            idx += 1
        cur.append(f"{{{{{n}}}}} {txt}")
        cw += w
    if cur:
        note_jobs.append({"id": f"{chid}_{idx:02d}", "chapter": chid, "text": "\n".join(cur)})
for j in note_jobs:
    json.dump(j, open(os.path.join(CHUNKS, "notes", j["id"] + ".json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("note chunks", len(note_jobs), "notes", sum(len(n) for n in all_notes.values()))

# captions from List of figures and tables pages 10-17
raw = "\n".join(open(os.path.join(EX, "pages", f"p{p:03d}.txt"), encoding="utf-8").read() for p in range(10, 18))
lines = []
for ln in raw.splitlines():
    s = ln.strip()
    if not s or re.fullmatch(r"[ivx]+", s) or s in ("List of figures and tables", "Bacterial Genomes", "Bacterial Genomes: Trees and Networks"):
        continue
    lines.append(s)
text = "\n".join(lines)
# remove page references and split by figure/table headings
caps = {}
current = None
buf = []
for ln in lines:
    if ln == "Cover":
        continue
    m = re.match(r"^(Fig\.|Table)\s+(\d+\.\d+)$", ln)
    if m:
        if current:
            caps[current[0]] = " ".join(buf).strip()
        current = (m.group(2), m.group(1))
        buf = []
        continue
    if re.match(r"^p\.\s+\d+$", ln):
        if current:
            caps[current[0]] = " ".join(buf).strip()
            current = None
        continue
    if current:
        buf.append(ln)
if current:
    caps[current[0]] = " ".join(buf).strip()
json.dump(caps, open(os.path.join(EX, "captions.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("captions", len(caps), sorted(caps), "chars", sum(len(v) for v in caps.values()))

cap_items = sorted(caps.items(), key=lambda kv: (int(kv[0].split(".")[0]), int(kv[0].split(".")[1])))
cap_jobs = []
cur, cw = [], 0
for num, txt in cap_items:
    w = len(txt.split())
    if cur and cw + w > 900:
        cap_jobs.append({"id": f"captions_{len(cap_jobs):02d}", "items": cur})
        cur, cw = [], 0
    cur.append({"num": num, "text": txt})
    cw += w
if cur:
    cap_jobs.append({"id": f"captions_{len(cap_jobs):02d}", "items": cur})
for j in cap_jobs:
    json.dump(j, open(os.path.join(CHUNKS, "captions", j["id"] + ".json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("caption chunks", len(cap_jobs))
