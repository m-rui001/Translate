# -*- coding: utf-8 -*-
"""提取《Computational Genomics with R》qmd 源，用 pandoc 转为 Typst 草稿，
复制插图，并把可翻译文本切分成段（占位符骨架 + 段落文件）。

输出：
  work/typst/compgenomics/extracted/<ch>.typ   pandoc 原始 Typst
  work/typst/compgenomics/skeleton/<ch>.typ    占位符骨架
  work/typst/compgenomics/segments/<ch>.txt    待译段落（@@S001@@ 标记）
  work/typst/compgenomics/meta/<ch>.json       段落在骨架中的占位符信息
  pipeline_typst/compgenomics/figures/*.png    插图
"""
from __future__ import annotations

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
PIPE = ROOT / "pipeline_typst" / "compgenomics"
WORK = ROOT / "work" / "typst" / "compgenomics"
SRC = WORK / "raw" / "book"
FIG = PIPE / "figures"

CHAPTERS = [
    ("ch00_preface", "index.qmd"),
    ("ch00_author", "00-author.qmd"),
    ("ch01", "01-intro2Genomics.qmd"),
    ("ch02", "02-intro2R.qmd"),
    ("ch03", "03-statsForGenomics.qmd"),
    ("ch04", "04-unsupervisedLearning.qmd"),
    ("ch05", "05-supervisedLearning.qmd"),
    ("ch06", "06-genomicIntervals.qmd"),
    ("ch07", "07-Read_Processing.qmd"),
    ("ch08", "08-rna-seq-analysis.qmd"),
    ("ch09", "09-chip-seq-analysis.qmd"),
    ("ch10", "10-bs-seq-analysis.qmd"),
    ("ch11", "11-multiomics-analysis.qmd"),
]

CROSSREF_TOKEN = "\u27e6REF:{0}\u27e7"


def ensure_dirs() -> None:
    for d in (PIPE / "chapters", FIG, WORK / "extracted", WORK / "segments",
              WORK / "skeleton", WORK / "meta", WORK / "translated"):
        d.mkdir(parents=True, exist_ok=True)


def protect_crossrefs(text: str) -> str:
    """把 @fig-x / @sec-x / @tbl-x / @eq-x 换成占位符，避免 citeproc 当作文献引用。"""
    parts = re.split(r"(^```.*?^```\s*$)", text, flags=re.M | re.S)
    for i in range(0, len(parts), 2):
        def sub(m: re.Match) -> str:
            return "\u27e6REF:" + m.group(1) + "-" + m.group(2) + "\u27e7"
        parts[i] = re.sub(r"@(fig|sec|tbl|eq)-([A-Za-z0-9_-]+)", sub, parts[i])
    return "".join(parts)


def restore_crossrefs(text: str) -> str:
    return re.sub(r"\u27e6REF:([^\u27e7]+)\u27e7", r"@\1", text)


IMAGE_RE = re.compile(r'image\("([^"]+)"')


def run_pandoc(md_text: str, out: Path, nocite: bool = False, suppress_bib: bool = True) -> None:
    tmp_md = out.with_suffix(".md")
    if nocite:
        md_text = "---\nnocite: '@*'\n---\n\n" + md_text
    tmp_md.write_text(md_text, encoding="utf-8")
    cmd = [
        "pandoc", str(tmp_md), "-f", "markdown", "-t", "typst",
        "--wrap=none", "--citeproc",
        "--bibliography", str(SRC / "book.bib"),
        "--bibliography", str(SRC / "packages.bib"),
        "-o", str(out),
    ]
    if suppress_bib:
        cmd[-2:-2] = ["--metadata", "suppress-bibliography=true"]
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8")
    if r.returncode != 0:
        raise RuntimeError(f"pandoc failed: {r.stderr}")
    if r.stderr.strip():
        print(f"  pandoc warnings: {r.stderr.strip()[:400]}")


def tidy_typst(text: str) -> str:
    """恢复交叉引用，整理图表/提示框等结构。"""
    text = restore_crossrefs(text)
    # 提示框
    text = text.replace("#block[", "#callout[")
    # 表格加上中文“表”前缀（caption 由 figure 包裹）
    return text


def copy_images(typ_text: str, mapping: dict[str, str]) -> str:
    """把被引用的图片复制为 figures/<basename>，并把路径改写为 ../figures/<basename>。"""
    for m in IMAGE_RE.finditer(typ_text):
        p = m.group(1)
        if p in mapping:
            continue
        src = SRC / p
        if not src.exists():
            print(f"  WARN missing image {p}")
            continue
        base = Path(p).name
        dst = FIG / base
        if not dst.exists():
            shutil.copy2(src, dst)
        mapping[p] = f"../figures/{base}"
    for p, new in mapping.items():
        typ_text = typ_text.replace(f'image("{p}"', f'image("{new}"')
    return typ_text


# ----------------------------------------------------------------------------
# 段落切分
# ----------------------------------------------------------------------------

class Seg:
    def __init__(self, sid: str, kind: str, text: str, start: int, end: int):
        self.id = sid
        self.kind = kind
        self.text = text
        self.start = start
        self.end = end


def bracket_end(s: str, open_idx: int, open_ch: str = "[", close_ch: str = "]") -> int:
    """返回与 s[open_idx] 匹配的闭括号下标（支持嵌套与 #raw("...") 内引号简单情形）。"""
    depth = 0
    i = open_idx
    in_str = None
    while i < len(s):
        c = s[i]
        if in_str:
            if c == "\\":
                i += 2
                continue
            if c == in_str:
                in_str = None
        elif c == '"':
            in_str = c
        elif c == open_ch:
            depth += 1
        elif c == close_ch:
            depth -= 1
            if depth == 0:
                return i
        i += 1
    raise ValueError(f"unbalanced {open_ch} at {open_idx}: {s[open_idx:open_idx+80]!r}")


def split_to_skeleton(typ: str) -> tuple[str, list[Seg]]:
    """把 pandoc 生成的 Typst 切成 骨架（含 ⟦Sxx⟧ 占位符）+ 段落表。"""
    segs: list[Seg] = []
    out: list[str] = []
    counter = 0

    def new_seg(kind: str, text: str, start: int, end: int) -> str:
        nonlocal counter
        counter += 1
        sid = f"S{counter:03d}"
        segs.append(Seg(sid, kind, text, start, end))
        return f"\u27e6{sid}\u27e7"

    lines = typ.split("\n")
    # 记录每行的字符区间
    offsets = []
    pos = 0
    for l in lines:
        offsets.append((pos, pos + len(l)))
        pos += len(l) + 1

    i = 0
    n = len(lines)
    in_code = False
    while i < n:
        line = lines[i]
        stripped = line.strip()
        # ---- 代码块整块保留 ----
        if stripped.startswith("```"):
            in_code = not in_code
            out.append(line)
            i += 1
            continue
        if in_code:
            out.append(line)
            i += 1
            continue

        # ---- 图表块：从 #figure( 到顶格 ")" ----
        if line.startswith("#figure("):
            j = i
            while j < n and lines[j].strip() != ")":
                j += 1
            if j >= n:
                raise ValueError("unterminated #figure block")
            block = "\n".join(lines[i:j + 1])
            block_start = offsets[i][0]
            # 1) caption
            def cap_repl(m: re.Match) -> str:
                inner = m.group(1)
                if not re.search(r"[A-Za-z]{2}", inner):
                    return m.group(0)
                lead = len(inner) - len(inner.lstrip())
                trail = len(inner) - len(inner.rstrip())
                core = inner.strip()
                st = block_start + m.start(1) + lead
                ph = new_seg("caption", core, st, st + len(core))
                return "[" + " " * lead + ph + " " * trail + "]"

            # 找到 caption: [ 的括号区间
            cap_m = re.search(r"caption:\s*\[", block)
            if cap_m:
                bopen = cap_m.end() - 1
                bclose = bracket_end(block, bopen)
                inner = block[bopen + 1:bclose]
                if re.search(r"[A-Za-z]{2}", inner):
                    lead = len(inner) - len(inner.lstrip())
                    trail = len(inner) - len(inner.rstrip())
                    core = inner.strip()
                    st = block_start + bopen + 1 + lead
                    ph = new_seg("caption", core, st, st + len(core))
                    block = block[:bopen + 1] + " " * lead + ph + " " * trail + block[bclose:]

            # 2) 表格单元格
            tab_m = re.search(r"#table\(", block)
            if tab_m:
                # 找到 #table(...) 的参数结束
                par_open = tab_m.end() - 1
                par_close = bracket_end(block, par_open, "(", ")")
                body = block[par_open + 1:par_close]
                body_start = block_start + par_open + 1
                res: list[str] = []
                k = 0
                while k < len(body):
                    ch = body[k]
                    if ch == "#":
                        # 跳过 #func(...) 名字，但保留可能紧随的 [..] 内容
                        m2 = re.match(r"#[A-Za-z0-9_.]+", body[k:])
                        if m2:
                            res.append(body[k:k + m2.end()])
                            k += m2.end()
                            continue
                    if ch == '"':
                        # 字符串字面量
                        m2 = re.match(r'"(?:[^"\\]|\\.)*"', body[k:])
                        if m2:
                            res.append(m2.group(0))
                            k += len(m2.group(0))
                            continue
                    if ch == "[":
                        e = bracket_end(body, k)
                        inner = body[k + 1:e]
                        if re.search(r"[A-Za-z]{2}", inner):
                            lead = len(inner) - len(inner.lstrip())
                            trail = len(inner) - len(inner.rstrip())
                            core = inner.strip()
                            st = body_start + k + 1 + lead
                            ph = new_seg("cell", core, st, st + len(core))
                            res.append("[" + " " * lead + ph + " " * trail + "]")
                        else:
                            res.append(body[k:e + 1])
                        k = e + 1
                        continue
                    res.append(ch)
                    k += 1
                block = block[:par_open + 1] + "".join(res) + block[par_close:]

            out.append(block)
            i = j + 1
            continue

        # ---- 空行 / 标注 / 显示公式 ----
        if not stripped:
            out.append(line)
            i += 1
            continue
        if re.fullmatch(r"<[^>]+>", stripped):
            out.append(line)
            i += 1
            continue
        if stripped.startswith("$") and stripped.endswith("$") and len(stripped) > 1:
            out.append(line)
            i += 1
            continue
        # 提示框 / 结束括号
        if stripped in ("#block[", "#callout[", "]"):
            out.append(line)
            i += 1
            continue

        # ---- 标题 ----
        m = re.match(r"^(=+)\s+(.*)$", line)
        if m:
            text = m.group(2)
            if re.search(r"[A-Za-z]{2}", text):
                ph = new_seg("heading", text, offsets[i][0] + len(m.group(1)) + 1,
                             offsets[i][0] + len(line))
                line = m.group(1) + " " + ph
            out.append(line)
            i += 1
            continue

        # ---- 列表项 ----
        m = re.match(r"^(\s*)([-+])\s+(.*)$", line)
        if m:
            text = m.group(3)
            if re.search(r"[A-Za-z]{2}", text):
                st = offsets[i][0] + len(m.group(1)) + len(m.group(2)) + 1
                ph = new_seg("item", text, st, offsets[i][0] + len(line))
                line = m.group(1) + m.group(2) + " " + ph
            out.append(line)
            i += 1
            continue

        # ---- 带缩进的续行（列表或引文内）----
        if line[:1] == " " and line.strip():
            text = line.strip()
            if re.search(r"[A-Za-z]{2}", text):
                lead = len(line) - len(line.lstrip())
                st = offsets[i][0] + lead
                ph = new_seg("item", text, st, offsets[i][0] + len(line))
                line = " " * lead + ph
            out.append(line)
            i += 1
            continue

        # ---- 普通段落（可能以 #strong[ / #link 等开头）----
        if re.search(r"[A-Za-z]{2}", line):
            # 纯 URL 行或纯代码行不译
            if not re.fullmatch(r"https?:\\/\\/\S+", stripped) and not stripped.startswith("#set "):
                ph = new_seg("para", line, offsets[i][0], offsets[i][0] + len(line))
                line = ph
        out.append(line)
        i += 1

    return "\n".join(out), segs


def extract_one(name: str, src_name: str) -> None:
    print(f"== {name} <- {src_name}")
    text = (SRC / src_name).read_text(encoding="utf-8")
    text = re.sub(r"^\\mainmatter\s*$", "", text, flags=re.M)
    text = protect_crossrefs(text)
    out_typ = WORK / "extracted" / f"{name}.typ"
    run_pandoc(text, out_typ)
    typ = out_typ.read_text(encoding="utf-8")
    typ = tidy_typst(typ)
    # 去掉 citeproc 自动附在章末的参考文献列表（可保留到每章末尾）
    img_map: dict[str, str] = {}
    typ = copy_images(typ, img_map)
    out_typ.write_text(typ, encoding="utf-8")
    skel, segs = split_to_skeleton(typ)
    (WORK / "skeleton" / f"{name}.typ").write_text(skel, encoding="utf-8")
    with (WORK / "segments" / f"{name}.txt").open("w", encoding="utf-8") as f:
        for s in segs:
            f.write(f"@@{s.id}@@ {s.kind}\n{s.text}\n\n")
    meta = {s.id: {"kind": s.kind, "src": s.text} for s in segs}
    (WORK / "meta" / f"{name}.json").write_text(
        json.dumps(meta, ensure_ascii=False, indent=1), encoding="utf-8")
    words = sum(len(re.findall(r"[A-Za-z]+", s.text)) for s in segs)
    print(f"   segments={len(segs)} words={words} chars={len(typ)}")


def extract_refs() -> None:
    print("== refs <- 12-references.qmd")
    out_typ = WORK / "extracted" / "refs.typ"
    run_pandoc((SRC / "12-references.qmd").read_text(encoding="utf-8"), out_typ, nocite=True, suppress_bib=False)
    typ = out_typ.read_text(encoding="utf-8")
    typ = restore_crossrefs(typ)
    out_typ.write_text(typ, encoding="utf-8")
    print("   refs chars", len(typ))


def main() -> int:
    ensure_dirs()
    which = sys.argv[1:] if len(sys.argv) > 1 else None
    for name, src in CHAPTERS:
        if which and name not in which:
            continue
        extract_one(name, src)
    if not which or "refs" in which:
        extract_refs()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
