# -*- coding: utf-8 -*-
"""为抽取后的章节分配公式编号、解析交叉引用、切分翻译单元并生成占位符映射。"""
import os, re, json, glob, copy, math

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
EXTRACTED = os.path.join(ROOT, "work", "typst", "underactuated", "extracted")
PREPARED = os.path.join(ROOT, "work", "typst", "underactuated", "prepared")
UNITS = os.path.join(ROOT, "work", "typst", "underactuated", "units")
os.makedirs(PREPARED, exist_ok=True)
os.makedirs(UNITS, exist_ok=True)

CHAPTER_ORDER = [
    "intro", "pend", "acrobot", "simple_legs", "humanoids", "stochastic", "dp", "lqr",
    "lyapunov", "trajopt", "policy_search", "planning", "robust", "feedback_motion_planning",
    "output_feedback", "limit_cycles", "contact", "sysid", "state_estimation", "rl_policy_search",
    "imitation", "drake", "multibody", "optimization", "playbook", "misc",
]

DISPLAY_ENVS = ("equation*", "align*", "gather*", "multline*", "eqnarray*", "aligned", "array",
                "equation", "align", "gather", "multline", "eqnarray")
NUMBERED_ENVS = {"equation", "align", "gather", "multline", "eqnarray"}

DISPLAY_RE = re.compile(
    r"\$\$(?P<dd>.*?)\$\$"
    r"|\\\[(?P<br>.*?)\\\]"
    r"|\\begin\{(?P<env>" + "|".join(re.escape(e) for e in DISPLAY_ENVS) + r")\}(?P<body>.*?)\\end\{(?P=env)\}",
    re.S,
)
INLINE_RE = re.compile(r"(?<!\$)\$(?!\$)(?P<m>.*?)(?<!\$)\$(?!\$)|\\\((?P<m2>.*?)\\\)", re.S)


def split_rows(body: str):
    """按顶层 \\\\ 切分 align/gather 等公式为行（忽略花括号和嵌套环境内部）。"""
    rows = []
    depth = 0
    envdepth = 0
    start = 0
    i = 0
    n = len(body)
    while i < n:
        if body.startswith("\\begin{", i):
            envdepth += 1; i += 7; continue
        if body.startswith("\\end{", i):
            envdepth -= 1; i += 5; continue
        c = body[i]
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
        elif body.startswith("\\\\", i) and depth <= 0 and envdepth <= 0:
            rows.append(body[start:i])
            i += 2
            # optional [2pt]
            m = re.match(r"\s*\[[^\]]*\]", body[i:])
            if m:
                i += m.end()
            start = i
            continue
        i += 1
    rows.append(body[start:])
    return [r.strip() for r in rows if r.strip()]


def strip_labels(s: str):
    labels = re.findall(r"\\label\{([^}]+)\}", s)
    return re.sub(r"\\label\{[^}]+\}", "", s), labels


class Numbering:
    def __init__(self):
        self.counter = {}  # cid -> int
        self.label_map = {}  # label -> (cid, chapnum, idx)
        self.chapnum = {}

    def add_env(self, cid, chapnum, env, body):
        self.chapnum[cid] = chapnum
        numbered = env in NUMBERED_ENVS
        rows = split_rows(body) if env in ("align", "align*", "gather", "gather*", "multline", "multline*", "eqnarray", "eqnarray*", "aligned", "array") else [body]
        out_rows = []
        for row in rows:
            row2, labels = strip_labels(row)
            notag = bool(re.search(r"\\(notag|nonumber)\b", row2))
            row2 = re.sub(r"\\(notag|nonumber)\b", "", row2).strip()
            num = None
            if numbered and not notag:
                self.counter[cid] = self.counter.get(cid, 0) + 1
                num = self.counter[cid]
            for lab in labels:
                if num is not None:
                    self.label_map[lab] = (cid, chapnum, num)
                else:
                    self.label_map[lab] = (cid, chapnum, None)
            out_rows.append({"latex": row2, "labels": labels, "number": num})
        return out_rows


def visit_blocks_numbering(blocks, cid, chapnum, numbering):
    for b in blocks:
        t = b["type"]
        if t == "equation":
            b["rows"] = numbering.add_env(cid, chapnum, b["env"], b["latex"])
        elif t == "list":
            newitems = []
            for it in b["items"]:
                newitems.append(scan_text_envs(it, cid, chapnum, numbering))
            b["items"] = newitems
        elif t in ("box", "details", "quote"):
            visit_blocks_numbering(b["blocks"], cid, chapnum, numbering)
        elif t in ("p", "todo"):
            for k in ("text",):
                if k in b:
                    b[k] = scan_text_envs(b[k], cid, chapnum, numbering)
        elif t == "figure":
            if b.get("caption"):
                b["caption"] = scan_text_envs(b["caption"], cid, chapnum, numbering)


def scan_text_envs(text, cid, chapnum, numbering):
    """处理文本里的显示公式（主要出现在列表项）：编号、去 label，并为编号公式附上编号显示。"""
    def repl(m):
        if m.group("dd") is not None:
            env, body = "$$", m.group("dd")
        elif m.group("br") is not None:
            env, body = "\\[", m.group("br")
        else:
            env, body = m.group("env"), m.group("body")
        rows = numbering.add_env(cid, chapnum, env, body)
        if env in ("$$", "\\[", "equation*", "align*", "gather*", "multline*", "eqnarray*", "aligned", "array"):
            if env in ("aligned", "array"):
                return "$$\\begin{" + env + "}" + body + "\\end{" + env + "}$$"
            if env in ("equation*", "align*", "gather*", "multline*", "eqnarray*"):
                return "$$" + body + "$$"
            return m.group(0)
        # 编号环境：每行变为独立 $$...$$，附上编号
        parts = []
        for r in rows:
            num = r["number"]
            tex = r["latex"]
            if num is not None:
                parts.append("$$" + tex + " \\qquad (" + str(chapnum) + "." + str(num) + ")$$")
            else:
                parts.append("$$" + tex + "$$")
        return " ".join(parts)
    return DISPLAY_RE.sub(repl, text)


REF_RE = re.compile(r"\\(eqref|ref)\{([^}]+)\}")


def resolve_refs(s, numbering, unresolved):
    def repl(m):
        cmd, key = m.group(1), m.group(2)
        ent = numbering.label_map.get(key)
        if ent is None:
            unresolved.append(key)
            return m.group(0)
        cid, chap, num = ent
        if num is None:
            return "??"
        if cmd == "eqref":
            return f"({chap}.{num})"
        return f"{chap}.{num}"
    return REF_RE.sub(repl, s)


def resolve_blocks(blocks, numbering, unresolved):
    for b in blocks:
        t = b["type"]
        if t == "equation":
            for r in b.get("rows", []):
                r["latex"] = resolve_refs(r["latex"], numbering, unresolved)
            b["latex"] = resolve_refs(b["latex"], numbering, unresolved)
        elif t == "list":
            b["items"] = [resolve_refs(x, numbering, unresolved) for x in b["items"]]
        elif t in ("box", "details", "quote"):
            if "title" in b:
                b["title"] = resolve_refs(b["title"], numbering, unresolved)
            if "summary" in b:
                b["summary"] = resolve_refs(b["summary"], numbering, unresolved)
            resolve_blocks(b["blocks"], numbering, unresolved)
        elif t in ("p", "center", "todo"):
            if "text" in b:
                b["text"] = resolve_refs(b["text"], numbering, unresolved)
        elif t == "figure":
            if b.get("caption"):
                b["caption"] = resolve_refs(b["caption"], numbering, unresolved)
        elif t == "heading":
            b["text"] = resolve_refs(b["text"], numbering, unresolved)


# ---------------- 占位符切分 ----------------

MATH_DISPLAY_RE = re.compile(
    r"\$\$.*?\$\$|\\\[.*?\\\]|\\begin\{(?:equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}.*?\\end\{(?:equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}",
    re.S,
)
MATH_INLINE_RE = re.compile(r"(?<!\$)\$(?!\$).*?(?<!\$)\$(?!\$)|\\\(.*?\\\)", re.S)
LINK_RE = re.compile(r"\[([^\]]*)\]\(([^)]*)\)")


class Tokenizer:
    def __init__(self):
        self.tokens = {}
        self.counts = {"M": 0, "I": 0, "K": 0, "U": 0, "C": 0}

    def _tok(self, kind, val):
        k = self.counts[kind]; self.counts[kind] += 1
        name = f"⟦{kind}{k}⟧"
        self.tokens[name] = val
        return name

    def tokenize(self, text):
        # 1. display math (also list equations)
        text = MATH_DISPLAY_RE.sub(lambda m: self._tok("M", m.group(0)), text)
        # 2. inline math
        text = MATH_INLINE_RE.sub(lambda m: self._tok("M", m.group(0)), text)
        # 3. inline image markdown ![...](...)
        text = re.sub(r"!\[[^\]]*\]\([^)]*\)", lambda m: self._tok("I", m.group(0)), text)
        # 4. code spans
        text = re.sub(r"`[^`]*`", lambda m: self._tok("K", m.group(0)), text)
        # 5. markdown links: keep [text](URL) but protect URL
        def link_repl(m):
            txt, url = m.group(1), m.group(2)
            if "⟦U" in url:
                return m.group(0)
            return f"[{txt}]({self._tok('U', url)})"
        text = LINK_RE.sub(link_repl, text)
        # 6. citations [Key] / [Key1, Key2]
        text = re.sub(r"\[([A-Z][A-Za-z0-9+\-]*(?:,\s*[A-Z][A-Za-z0-9+\-]*)*)\]", lambda m: self._tok("C", m.group(0)), text)
        return text


def iter_translatable_blocks(blocks, prefix="b"):
    """为可翻译字段分配 unit id，yield (setter, text)."""
    for i, b in enumerate(blocks):
        p = f"{prefix}{i}"
        t = b["type"]
        if t in ("heading", "p", "center", "todo"):
            yield (b, "text"), p + ".t"
        elif t == "list":
            for j in range(len(b["items"])):
                yield (b["items"], j), f"{p}.i{j}"
        elif t == "box":
            if b.get("title"):
                yield (b, "title"), p + ".title"
            yield from iter_translatable_blocks(b["blocks"], p + ".")
        elif t == "details":
            if b.get("summary"):
                yield (b, "summary"), p + ".sum"
            yield from iter_translatable_blocks(b["blocks"], p + ".")
        elif t == "quote":
            yield from iter_translatable_blocks(b["blocks"], p + ".")
        elif t == "figure":
            if b.get("caption"):
                yield (b, "caption"), p + ".cap"
        # equation/code/system_diagram/html_table 不直接翻译


def set_field(container, key, val):
    if isinstance(container, list):
        container[key] = val
    else:
        container[key] = val


def main():
    chapters = []
    for cid in CHAPTER_ORDER:
        d = json.load(open(os.path.join(EXTRACTED, cid + ".json"), encoding="utf-8"))
        chapters.append(d)

    numbering = Numbering()
    for d in chapters:
        visit_blocks_numbering(d["blocks"], d["id"], d["number"], numbering)

    unresolved = []
    for d in chapters:
        resolve_blocks(d["blocks"], numbering, unresolved)
    if unresolved:
        from collections import Counter
        print("UNRESOLVED REFS:", Counter(unresolved))

    all_units = []
    for d in chapters:
        cid = d["id"]
        tok = Tokenizer()
        units = []
        for (container, key), uid in iter_translatable_blocks(d["blocks"]):
            text = container[key]
            if not text:
                continue
            # 局部 tokenizer 以 unit id 为前缀，便于定位
            s = tok.tokenize(text)
            if s.strip():
                units.append({"id": uid, "text": s})
        chapter_tokens = tok.tokens
        # 保存 prepared 章节（含 rows/labels/numbering 信息）
        out = {"id": cid, "number": d["number"], "title_en": d["title_en"],
               "blocks": d["blocks"], "references": d["references"],
               "tokens": chapter_tokens}
        json.dump(out, open(os.path.join(PREPARED, cid + ".json"), "w", encoding="utf-8"),
                  ensure_ascii=False, indent=1)
        json.dump(units, open(os.path.join(UNITS, cid + ".json"), "w", encoding="utf-8"),
                  ensure_ascii=False, indent=1)
        all_units.append({"id": cid, "units": len(units),
                          "chars": sum(len(u["text"]) for u in units)})
    # 标签映射与统计
    json.dump({k: list(v) for k, v in numbering.label_map.items()},
              open(os.path.join(PREPARED, "_labels.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    json.dump(numbering.counter,
              open(os.path.join(PREPARED, "_eqcounts.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    total = sum(x["chars"] for x in all_units)
    print("labels:", len(numbering.label_map), "eqcounts:", numbering.counter)
    print("total units:", sum(x["units"] for x in all_units), "total chars:", total)
    for x in all_units:
        print(f"  {x['id']:24s} units={x['units']:4d} chars={x['chars']:6d}")
    print("UNRESOLVED", unresolved)


if __name__ == "__main__":
    main()
