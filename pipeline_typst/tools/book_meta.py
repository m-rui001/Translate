# -*- coding: utf-8 -*-
"""书籍元信息自动化：提取 / 嵌入 PDF / 导出平台填写表。

用法（仓库根目录）：
  python -X utf8 pipeline_typst/tools/book_meta.py extract --all
  python -X utf8 pipeline_typst/tools/book_meta.py apply --all
  python -X utf8 pipeline_typst/tools/book_meta.py sync --all
  python -X utf8 pipeline_typst/tools/book_meta.py report

规则：
  - 每本书的单一真相源是 pipeline_typst/<project>/meta.json（首次由 extract 自动生成，
    之后人工修改的字段在再次 extract 时保留；--force 才覆盖）。
  - apply 把元信息写入 PDF 的 DocInfo、XMP、/Lang，并导出：
      out/metadata/books.json   全部书籍（key = project id）
      out/metadata/books.csv    平台批量导入表（UTF-8 BOM）
      out/metadata/books.html   离线元信息卡片（搜索、逐字段复制）
      out/metadata/book_meta_autofill.user.js  Tampermonkey 自动填表脚本
"""
from __future__ import annotations

import argparse
import csv
import datetime as dt
import html
import json
import os
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PROJECTS = ROOT / "pipeline_typst"
OUT = ROOT / "out"
META_OUT = OUT / "metadata"
WORK = ROOT / "work" / "typst"
SUFFIX = "（坟头草译）"
TRANSLATOR = "坟头草"
SKIP_PDFS = {"_tmp_opt.pdf", "test-delftse.pdf", "test-maternal.pdf", "test_bbm.pdf"}

# 文件名与项目名不一致的少量别名（按 PDF 标题前缀）。
ALIASES = {
    "化学热力学": "thermochem",
    "分布强化学习": "distrl",
    "基于物理的渲染": "pbr",
    "机器人操作": "manipulation",
    "欠驱动机器人": "underactuated",
    "流行病学": "epidemiology",
    "人类基因组使用指南": "humangenome",
    "从内部理解人工智能": "mechinterp",
    "深度学习理论原理": "dltheory",
    "神经科学基础": "foundationsneuroscience",
    "街头数学": "streetfightingmath",
    "非线性声学": "nonlinearacoustics",
    "新事狂": "neomania",
    "临床前学生的微生物学、药理学与免疫学": "micropharmimmuno",
}


def clean_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s or "").strip()


def normalize_key(s: str) -> str:
    s = unicodedata.normalize("NFKC", s or "").lower()
    return re.sub(r"[\s：:，,。.!！?？（）()·《》“”\"'\-—–_/]", "", s)


def pdf_stem(pdf: Path) -> str:
    return pdf.stem[: -len(SUFFIX)] if pdf.stem.endswith(SUFFIX) else pdf.stem


def real_pdfs() -> list[Path]:
    return [
        p
        for p in sorted(OUT.glob("*.pdf"))
        if p.name not in SKIP_PDFS and p.stat().st_size > 100_000
    ]


# ---------------------------------------------------------------------------
# 项目 ↔ PDF 映射
# ---------------------------------------------------------------------------

def source_text(project: Path) -> str:
    parts = []
    for name in ("template.typ", "main.typ"):
        f = project / name
        if f.exists():
            parts.append(f.read_text(encoding="utf-8", errors="ignore"))
    for pat in ("front*.typ", "chapters/front*.typ", "chapters/00*.typ", "*frontmatter*.typ"):
        for f in sorted(project.glob(pat)):
            if f.is_file():
                parts.append(f.read_text(encoding="utf-8", errors="ignore"))
    return "\n".join(parts)


def project_title_hint(project: Path) -> list[str]:
    text = source_text(project)
    out: list[str] = []
    vars_ = dict(re.findall(r'#let\s+([A-Za-z0-9_-]+)\s*=\s*"([^"]*)"', text))
    for m in re.finditer(r'set\s+document\s*\((.*?)\)', text, re.S):
        blk = m.group(1)
        mt = re.search(r'title\s*:\s*"([^"]+)"', blk)
        if mt:
            out.append(mt.group(1))
    for key in ("book-title", "book-title-full", "booktitle", "book-title-short"):
        if key in vars_:
            out.append(vars_[key])
    if "book-title" in vars_ and "book-subtitle" in vars_:
        out.append(vars_["book-title"] + "：" + vars_["book-subtitle"])
    return [x for x in out if x.strip()]


def build_project_map() -> dict[str, str]:
    projects = [
        d
        for d in sorted(PROJECTS.iterdir())
        if d.is_dir() and d.name not in ("tools", "__pycache__")
    ]
    titles = {p.name: [normalize_key(t) for t in project_title_hint(p)] for p in projects}
    bodies = {p.name: normalize_key(source_text(p)) for p in projects}
    mapping: dict[str, str] = {}
    for pdf in real_pdfs():
        title = pdf_stem(pdf)
        nt = normalize_key(title)
        chosen = None
        for prefix, proj in ALIASES.items():
            if title.startswith(prefix):
                chosen = proj
                break
        if not chosen:
            # 1) 模板/主文件里声明的标题精确匹配
            scored = []
            for p in projects:
                for tt in titles[p.name]:
                    if not tt:
                        continue
                    if tt == nt:
                        scored.append((1.0, p.name))
                    elif tt.startswith(nt) or nt.startswith(tt):
                        scored.append((0.85, p.name))
                    elif nt in tt or tt in nt:
                        scored.append((0.7, p.name))
            if scored:
                scored.sort(reverse=True)
                chosen = scored[0][1]
        if not chosen:
            # 2) 模板/主文件正文包含完整标题
            cands = [p.name for p in projects if nt and nt in bodies[p.name]]
            if len(cands) == 1:
                chosen = cands[0]
        if chosen:
            mapping[pdf.name] = chosen
    return mapping


def project_for_pdf(pdf: Path, project_map: dict[str, str]) -> Path | None:
    proj = project_map.get(pdf.name)
    return PROJECTS / proj if proj else None


# ---------------------------------------------------------------------------
# 从 Typst 源提取元信息
# ---------------------------------------------------------------------------

def parse_let_vars(text: str) -> dict[str, str]:
    return dict(re.findall(r'#let\s+([A-Za-z0-9_-]+)\s*=\s*"([^"]*)"', text))


def eval_typst_expr(expr: str, vars_: dict[str, str]) -> str:
    expr = expr.strip()
    if expr.startswith("(") and expr.endswith(")"):
        expr = expr[1:-1].strip()
    toks = re.findall(r'"([^"]*)"|([A-Za-z0-9_-]+)', expr)
    parts = []
    for lit, var in toks:
        if lit:
            parts.append(lit)
        elif var in vars_:
            parts.append(vars_[var])
        elif var in ("book-title", "book-author", "book-translator"):
            continue
    return "".join(parts).strip()


def parse_set_document(text: str) -> dict[str, object]:
    vars_ = parse_let_vars(text)
    res: dict[str, object] = {}
    for m in re.finditer(r'set\s+document\s*\((.*?)\)', text, re.S):
        blk = m.group(1)
        # 去掉注释行
        blk = re.sub(r"//[^\n]*", " ", blk)
        for key in ("title", "author", "keywords", "date"):
            km = re.search(rf"{key}\s*:\s*", blk)
            if not km:
                continue
            rest = blk[km.end():]
            if key == "author" and rest.lstrip().startswith("("):
                # tuple of literals / vars
                end = rest.find(")")
                inner = rest[:end] if end >= 0 else rest
                vals = []
                for lit, var in re.findall(r'"([^"]*)"|([A-Za-z0-9_-]+)', inner):
                    vals.append(lit if lit else vars_.get(var, ""))
                res[key] = [v for v in vals if v]
                continue
            # 读一行
            line = rest.split("\n", 1)[0].split(",", 1)[0].strip()
            if line.startswith('"'):
                mm = re.match(r'"([^"]*)"', line)
                if mm:
                    res[key] = mm.group(1)
            else:
                val = eval_typst_expr(line, vars_)
                if val:
                    res[key] = val
    for k in ("book-title", "book-subtitle", "book-en", "book-title-en", "book-author",
              "book-authors", "book-editors", "book-translator", "translator"):
        if k in vars_:
            res[k] = vars_[k]
    return res


# ---------------------------------------------------------------------------
# 从 PDF 前置页提取元信息
# ---------------------------------------------------------------------------

PUBLISHER_RE = re.compile(
    r"(VIRGINIA TECH PUBLISHING|Virginia Tech Publishing|ROUTLEDGE|Routledge|"
    r"TAYLOR & FRANCIS|Taylor & Francis|SPRINGER(?: NATURE)?|Springer(?: Nature)?|"
    r"BIRKHÄUSER|Birkhäuser|UCL PRESS|UCL Press|OPEN BOOK PUBLISHERS|Open Book Publishers|"
    r"MIT PRESS|MIT Press|NOW PUBLISHERS|Now Publishers|PALGRAVE MACMILLAN|Palgrave Macmillan|"
    r"CAMBRIDGE UNIVERSITY PRESS|Cambridge University Press|OXFORD UNIVERSITY PRESS|"
    r"Oxford University Press|PRINCETON UNIVERSITY PRESS|Princeton University Press|"
    r"THE MIT PRESS|Pearson Education|Elsevier|Wiley|CRC Press|"
    r"[\u4e00-\u9fff]{2,20}出版社|[\u4e00-\u9fff]{2,20}出版公司|"
    r"[A-Z][A-Za-z&.'-]+(?:\s+[A-Z][A-Za-z&.'-]+){0,3}\s+(?:Press|Publishing|Publications|Publishers))"
)

PUBLISHER_HEADER_WORDS = (
    "semester", "springer", "routledge", "ucl press", "virginia tech", "open book",
    "open textbook", "open access", "publisher", "publishing", "mit press",
    "now publishers", "cc by", "creative commons", "series", "lecture notes",
    "press", "palgrave",
)


def page_lines(doc, idx: int) -> list[str]:
    if idx >= doc.page_count:
        return []
    try:
        txt = doc[idx].get_text("text")
    except Exception:
        return []
    # 保留全角空格/多空格作为人名分隔线索（后续存储字段时才用 clean_ws 压平）
    out = []
    for x in txt.splitlines():
        s = x.replace("\u3000", "  ").strip()
        if s:
            out.append(s)
    return out


def is_cjk(s: str) -> bool:
    return bool(re.search(r"[\u4e00-\u9fff]", s))


def cjk_ratio(s: str) -> float:
    s = clean_ws(s)
    if not s:
        return 0.0
    n = len(re.sub(r"\s", "", s))
    c = len(re.findall(r"[\u4e00-\u9fff]", s))
    return c / max(1, n)


def latin_words(s: str) -> list[str]:
    return re.findall(r"[A-Za-zÀ-ÖØ-öø-ÿĀ-ž][A-Za-zÀ-ÖØ-öø-ÿĀ-ž'’.-]*", s)


def looks_like_header(line: str) -> bool:
    low = line.lower()
    if any(w in low for w in ("virginia tech", "routledge", "springer", "ucl press",
                              "open book", "open textbook", "open access", "mit press",
                              "now publishers", "birkhäuser", "palgrave", "cambridge university press",
                              "oxford university press", "cc by", "creative commons", "series")):
        if "：" not in line and len(line) < 110:
            return True
    if re.search(r"(中心丛书|系列|丛书)$", line) and len(line) < 30:
        return True
    return False


def title_case_caps(s: str) -> str:
    if not s or not re.search(r"[A-Z]", s):
        return s
    letters = [c for c in s if c.isalpha()]
    if letters and sum(c.isupper() for c in letters) / len(letters) > 0.8 and len(s) <= 120:
        small = {"and", "of", "the", "in", "on", "for", "to", "a", "an", "with", "from", "by"}
        words = []
        for w in s.split():
            lw = w.lower()
            words.append(lw if lw in small and words else w[:1].upper() + w[1:].lower())
        return " ".join(words)
    return s


def extract_original_title_from_pages(pages: list[list[str]]) -> str:
    # 1) 页 1：英文标题块（位置可能在中文标题前或后），以中文标题/作者/译者行分隔
    if pages:
        l1 = pages[0]
        block: list[str] = []
        started = False
        for line in l1:
            if re.search(r"(著|编|译|主编|eds?\.|authors?|edited by)\s*$", line) or "坟头草" in line:
                if started:
                    break
                continue
            if is_cjk(line):
                if started:
                    break
                continue
            if looks_like_header(line):
                continue
            if re.search(r"(doi\.org|10\.\d{4,9}/|isbn|creativecommons|open access|publishing|press\b|university|college|department)", line, re.I):
                continue
            words = latin_words(line)
            if len(words) < 2:
                continue
            # 字母间距装饰标题（A GRADUATE COURSE ...）：先跳过，稍后优先用源/原 PDF 元数据
            tokens = line.split()
            if len(tokens) >= 4 and sum(len(t) <= 2 for t in tokens) / len(tokens) > 0.55:
                continue
            if re.search(r"(?:^|\s)by\s+[A-Z]", line) and not re.search(r":", line):
                continue
            titleish = (":" in line or len(words) >= 3 or
                        any(w.lower() in line.lower() for w in ("the ", " of ", " and ", " to ", " for ", " in ")))
            if titleish:
                started = True
            if started:
                block.append(line)
        if block:
            return title_case_caps(clean_original_title(" ".join(block)))
    # 2) 页 2：常见 "by Author" 之前的英文标题行
    for page in pages[1:3]:
        clean: list[str] = []
        for line in page:
            if re.match(r"^(?:by|edited by|eds?\.)\b", line, re.I) or "坟头草" in line:
                break
            if re.search(r"(doi|isbn|©|copyright|licensed|creative commons|university|college|department|professor)", line, re.I):
                continue
            if looks_like_header(line) and not ":" in line:
                continue
            if is_cjk(line):
                continue
            if len(latin_words(line)) >= 3 and not re.search(r"(?:^|\s)by\s+[A-Z]", line):
                clean.append(line)
        clean = [x for x in clean if len(latin_words(x)) >= 2]
        if clean:
            cand = clean_original_title(" ".join(clean[-2:] if len(clean) > 2 else clean))
            if cand and len(cand) >= 8:
                return cand
    return ""


def clean_original_title(s: str) -> str:
    s = clean_ws(s)
    s = re.sub(r"^[《\"“]+|[》\"”]+$", "", s)
    s = re.sub(r"\s+(?:by\s+[A-Z].*)$", "", s)
    return s.strip(" :：-—")


ROLE_TAIL_RE = re.compile(r"\s*(?:编著|主编|著|编|编辑|eds?\.?|editors?)\s*$", re.I)


def strip_role_tail(line: str) -> tuple[str, str]:
    line = line.strip()
    m = re.search(r"\s*(编著|主编|著|编|编辑|eds?\.?|editors?)\s*$", line, re.I)
    if not m:
        return line, ""
    r = m.group(1)
    role = "编" if r.lower().startswith(("编", "ed")) else "著"
    return line[: m.start()].strip(), role


def split_chinese_names(text: str) -> list[str]:
    text = re.sub(r"^(?:作者|编者|主编|著作|编著)[：:]\s*", "", text.strip())
    text = re.sub(r"(?:等|等编|等编著)\s*(?:著|编|编著|主编)?\s*$", "", text).strip()
    parts = re.split(r"\s{2,}|\s+[·•]\s+|、|；|;", text)
    out = []
    for p in parts:
        p = clean_ws(p).strip("，,。：: ")
        p = re.sub(r"^(?:等|作者|主编|编著)\s*", "", p)
        if is_cjk(p) and 2 <= len(p) <= 30 and p not in ("著", "编", "主编", "等") and p not in out:
            out.append(p)
    return out


def split_english_names(text: str) -> list[str]:
    text = text.strip()
    text = re.sub(r"\s*\((?:eds?|editors?)\.?\)\s*$", "", text, flags=re.I)
    text = re.sub(r"\s*\b(?:eds?|editors?)\.?\s*$", "", text, flags=re.I)
    parts = re.split(r"\s*(?:,\s*(?:and\s+)?|\s+and\s+|\s*&\s*|\s+·\s+|\s{2,}|\s*[;；、，]\s*)\s*", text)
    out = []
    for p in parts:
        p = clean_ws(p).strip("，,;；: ")
        p = re.sub(r"\s*\((?:eds?|editors?)\.?\)\s*$", "", p, flags=re.I)
        if not p:
            continue
        if not re.search(r"[A-Za-zÀ-ÿĀ-ž]", p) or is_cjk(p):
            continue
        if len(p) < 3 or len(p) > 60 or len(p.split()) > 6:
            continue
        if re.search(r"(?:University|Department|College|Press|Publishing|Edition|Version|ISBN|DOI|Abstract|Keywords)", p, re.I):
            continue
        if p not in out:
            out.append(p)
    return out


def looks_like_english_people_line(line: str) -> bool:
    if "坟头草" in line:
        return False
    if re.search(r"(https?://|doi\.org|10\.\d{4,9}/|ISBN|CC BY|Creative Commons|©)", line, re.I):
        return False
    base, role = strip_role_tail(line)
    if is_cjk(base):
        return False
    base = re.sub(r"\s*\((?:eds?|editors?)\.?\)\s*$", "", base, flags=re.I)
    if not base or ":" in base:
        return False
    # 纯标题/版次/出版行排除
    if re.search(r"(?:\bEdition\b|\bVersion\b|\bVolume\b|\bSeries\b|Publishing|Publishers?|Press\b|Books?\b|University|Institute|Society)", base, re.I):
        if not role:
            return False
    # 标题常见虚词（for/the/of/...）在纯人名中少见
    if re.search(r"\b(?:for|the|of|to|in|on|with|from)\b", base, re.I):
        return False
    if len(latin_words(base)) > 24:
        return False
    names = split_english_names(base)
    if not names:
        return False
    # 每个名字至少包含一个空格（Given Family）且首字母大写；单名作者也允许
    if len(names) == 1:
        nm = names[0]
        return bool(re.fullmatch(r"[A-ZÀ-Þ][A-Za-zÀ-ÿĀ-ž'’.\-]+(?:\s+[A-ZÀ-Þ][A-Za-zÀ-ÿĀ-ž'’.\-]+){1,3}", nm))
    return all(re.search(r"[A-ZÀ-Þ]", n) for n in names)


def plausible_en_person(en: str) -> bool:
    en = clean_ws(en).strip()
    en = re.sub(r"\s*\((?:eds?|editors?)\.?\)\s*$", "", en, flags=re.I)
    if not en or len(en) > 70:
        return False
    if re.search(r"\d", en) or is_cjk(en):
        return False
    if re.search(r"\b(?:CC|BY|ISBN|DOI|Press|Publishing|University|Journal|Edition|Version|Volume|Photography|Unsplash)\b", en, re.I):
        return False
    words = en.split()
    if len(words) < 2 or len(words) > 6:
        return False
    particles = {"de", "del", "della", "der", "van", "von", "da", "di", "la", "le", "y", "e", "bin", "al"}
    for w in words:
        base = w.strip(".,")
        if not base:
            return False
        if base.lower() in particles:
            continue
        if not re.fullmatch(r"[A-ZÀ-ÞĀ-Ž][A-Za-zÀ-ÿĀ-ž'’.\-]*", base):
            return False
    return True


def plausible_zh_person(zh: str) -> bool:
    zh = clean_ws(zh).strip()
    if not zh or len(zh) > 32 or len(zh) < 2:
        return False
    if not is_cjk(zh):
        return False
    if re.search(r"[：:，,。；;！!？?“”\"《》\d]|的|与|及|等|译|出版|印刷|精装|平装|电子|页|号|版|社|公司|学会|协会|学院|大学|研究|简介|摄影|封面|丛书|项目", zh):
        return False
    if re.search(r"[一-龥]", zh):
        return len(re.findall(r"[\u4e00-\u9fff]", zh)) >= 2
    return False


def extract_bilingual_people(pages: list[list[str]]) -> tuple[list[str], list[str], str]:
    """从扉页/版权页找作者/编者行（中英双语、· 分隔或 by 行）。"""
    authors: list[str] = []
    authors_zh: list[str] = []
    role = ""
    # 1) 中英括号配对（同一行可有多人）；只接受整行几乎由人名构成的标题页行
    for page in pages[0:2]:
        for line in page:
            if "坟头草" in line:
                continue
            if re.search(r"(ISBN|DOI|doi\.org|©|CC BY|Creative Commons|http|出版|印刷|精装|平装|电子书|许可|封面|摄影)", line):
                continue
            pairs = []
            for m in re.finditer(r"([^（）()]{2,50}?)[（(]([^（）()]{2,90}?)[）)]", line):
                a, b = clean_ws(m.group(1)), clean_ws(m.group(2))
                # 去掉 a 前面粘连的前一人/前缀（取最后一个 "  " 段）
                a = re.split(r"\s{2,}|[·•]\s+", a)[-1].strip()
                if is_cjk(a) and re.search(r"[A-Za-zÀ-ÿĀ-ž]", b):
                    zh, en = a, b
                elif re.search(r"[A-Za-zÀ-ÿĀ-ž]", a) and is_cjk(b):
                    en, zh = a, b
                else:
                    continue
                if not plausible_zh_person(zh) or not plausible_en_person(en):
                    continue
                if en not in authors:
                    authors.append(en)
                if zh and zh not in authors_zh and normalize_key(zh) != normalize_key(en):
                    authors_zh.append(zh)
                pairs.append(1)
            if pairs:
                # 去掉括号对与角色/“等”后，行内不应再有人名或正文
                rest = re.sub(r"[^（）()]*?[（(][^（）()]*?[）)]", "", line)
                rest = re.sub(r"[\s　]*(?:编著|主编|著|编|编辑|eds?\.?|editors?\.?|等)?[\s　]*", "", rest, flags=re.I)
                if rest.strip(" ：:，,"):
                    continue
                _, r = strip_role_tail(line)
                if r:
                    role = r
    if authors:
        # 独立成行的角色行（如 salutogenesis p2 的“编”）
        all_p2 = [ln.strip() for pg in pages[0:2] for ln in pg]
        if any(ln in ("编", "主编", "编著", "eds.", "eds", "Edited by") for ln in all_p2):
            role = "编"
        elif any(ln in ("著",) for ln in all_p2) and not role:
            role = "著"
        return authors, authors_zh, role or "著"
    # 2) 中文作者行 + 相邻英文作者行（p1/p2 常见排版）
    for page in pages[0:2]:
        lines = list(page)
        for i, line in enumerate(lines):
            if "坟头草" in line:
                continue
            # 2a) 行尾带角色的英文作者行（如 Dan Boneh  Victor Shoup  著，或 ... Faustman  编）
            base, r = strip_role_tail(line)
            if r and not is_cjk(base) and looks_like_english_people_line(line):
                names = split_english_names(base)
                if names:
                    authors = names
                    role = r
                    # 中文名从同页/前页带角色行找
                    zh_names: list[str] = []
                    for pg in pages[0:2]:
                        pglines = list(pg)
                        for li, ln in enumerate(pglines):
                            if not is_cjk(ln) or "坟头草" in ln:
                                continue
                            zb, zr = strip_role_tail(ln)
                            if zr and not re.search(r"(译|版|出版)", ln):
                                group = [zb]
                                for prev in reversed(pglines[max(0, li - 2):li]):
                                    if is_cjk(prev) and "坟头草" not in prev and len(prev) <= 50 and not strip_role_tail(prev)[1] and not re.search(r"[，。；：]", prev) and re.search(r"\s{2,}|·", prev):
                                        group.insert(0, prev)
                                    else:
                                        break
                                for g in group:
                                    for x in split_chinese_names(g):
                                        if x not in zh_names:
                                            zh_names.append(x)
                    authors_zh = zh_names
                    return authors, authors_zh, role
            # 2b) 中文带角色行 + 相邻英文人名行
            zb, zr = strip_role_tail(line) if is_cjk(line) else ("", "")
            if zr and not re.search(r"(译|版|出版)", line):
                neighbors = []
                if i + 1 < len(lines):
                    neighbors.append(lines[i + 1])
                if i > 0:
                    neighbors.insert(0, lines[i - 1])
                for nb in neighbors:
                    if looks_like_english_people_line(nb):
                        names = split_english_names(strip_role_tail(nb)[0])
                        if names:
                            zh_group = [zb]
                            for prev in reversed(lines[max(0, i - 2):i]):
                                if is_cjk(prev) and "坟头草" not in prev and len(prev) <= 50 and not strip_role_tail(prev)[1] and not re.search(r"[，。；：]", prev) and re.search(r"\s{2,}|·", prev):
                                    zh_group.insert(0, prev)
                                else:
                                    break
                            zh_names: list[str] = []
                            for g in zh_group:
                                for x in split_chinese_names(g):
                                    if x not in zh_names:
                                        zh_names.append(x)
                            return names, zh_names, zr
    # 3) by Author 行（如 p2: by Krist Vaesen）
    for page in pages[1:3]:
        for line in page:
            m = re.match(r"^by\s+([A-Z][A-Za-zÀ-ÿĀ-ž'’.\- ]{2,120})$", line)
            if m and "edited" not in line.lower():
                authors = [clean_ws(m.group(1))]
                zh_names = []
                for ln in (pages[0] if pages else []):
                    if is_cjk(ln) and re.search(r"(著|主编|编)\s*$", ln) and "坟头草" not in ln:
                        zb, _ = strip_role_tail(ln)
                        zh_names.extend(split_chinese_names(zb))
                return authors, zh_names, "著"
    # 4) 版权页 “原书：Author1 & Author2 (Eds.), Title...” 形式
    for page in pages[1:3]:
        for line in page:
            m = re.match(r"^(?:原书|原著|本书据|本书根据)\s*[：:]\s*(.+?)\s*(?:\((?:eds?|editors?)\.?\)|\s+(?:著|编))", line, re.I)
            if m:
                raw_people = m.group(1).strip()
                names = [x for x in split_english_names(raw_people) if plausible_en_person(x) or len(x.split()) >= 2]
                if names:
                    role = "编" if re.search(r"eds?|编", line, re.I) else "著"
                    return names, [], role
    return [], [], role


def parse_author_string(raw: str) -> tuple[list[str], list[str], str]:
    """清理 set document author / PDF metadata author 字符串。"""
    if not raw:
        return [], [], ""
    s = str(raw).replace("\u3000", "  ").strip()
    role = ""
    if "原著" in s:
        m = re.search(r"原著(.+?)(?:著|编|主编|eds?\.?|编辑)", s)
        if m:
            s = m.group(1)
    s = re.sub(r"[（(][^）)]*(?:坟头草|译|著|编|eds?\.?|编辑)[^）)]*[）)]", " ", s)
    if "坟头草" in s:
        s = re.split(r"[；;/]?\s*坟头草", s)[0]
    if re.search(r"(?:著|编|主编|eds?\.?|编辑)\s*[；;，,]?\s*$", s):
        m = re.search(r"(著|编|主编|eds?\.?|编辑)\s*$", s)
        if m:
            role = "编" if m.group(1).startswith(("编", "ed")) else "著"
            s = s[: m.start()]
    elif re.search(r"[；;]\s*坟头草", str(raw)):
        s = re.split(r"[；;]\s*坟头草", str(raw))[0]
    # 保留多空格作为分隔符；中文间隔号（无空格）不拆，英文 " · " 才拆
    toks = re.split(r"\s*(?:,|，|、|;|；|\s+and\s+|\s*&\s*|\s+[·•]\s+|\s{2,})\s*", s)
    authors: list[str] = []
    authors_zh: list[str] = []
    for t in toks:
        t = clean_ws(t)
        if not t:
            continue
        t = re.sub(r"^(?:编著|主编|作者|by)\s*", "", t, flags=re.I)
        t = re.sub(r"\s*(?:著|编|编著|主编|eds?\.?|编辑)$", "", t, flags=re.I)
        if "坟头草" in t or not re.sub(r"[^\w\u4e00-\u9fff]", "", t):
            continue
        m = re.match(r"^(.+?)（([^）]+)）$", t)
        if m:
            a, b = clean_ws(m.group(1)), clean_ws(m.group(2))
            if re.search(r"[A-Za-z]", b) and re.search(r"[\u4e00-\u9fff]", a):
                en, zh = b, a
            elif re.search(r"[A-Za-z]", a) and re.search(r"[\u4e00-\u9fff]", b):
                en, zh = a, b
            else:
                en, zh = t, ""
            if zh and zh not in authors_zh:
                authors_zh.append(zh)
            if en and en not in authors:
                authors.append(en)
        else:
            if t not in authors:
                authors.append(t)
    if not role and "编" in str(raw):
        role = "编"
    return authors, authors_zh, role


def extract_authors_from_pages(pages: list[list[str]]) -> tuple[list[str], list[str], str]:
    authors, authors_zh, role = extract_bilingual_people(pages)
    if authors:
        return authors, authors_zh, role or "著"
    # 页 1 行尾“著/编”
    for line in (pages[0] if pages else []) + (pages[1] if len(pages) > 1 else []):
        if "坟头草" in line or "译" in line:
            continue
        if re.search(r"(?:^|\s)(著|编|主编)\s*$", line):
            m = re.search(r"(著|编|主编)\s*$", line)
            role = "编" if m and m.group(1).startswith("编") else "著"
            raw = line[: m.start()].strip()
            a, az, _ = parse_author_string(raw)
            if a:
                return a, az, role
    return [], [], ""


def extract_publisher(text: str) -> str:
    # 明确 "出版：..." / "由 ... 出版"
    m = re.search(r"(?:出版社?|出版方|出版)[：:]\s*([^\n，。；]{2,60})", text)
    if m and not re.search(r"(?:年|版|中文|译本|日期|时间)", m.group(1)):
        return clean_ws(m.group(1))
    m = re.search(r"由\s*([A-Za-zÀ-ÿ][A-Za-zÀ-ÿ0-9&.'\- ]{2,50}?)(?:出版|发行)", text)
    if m:
        return clean_ws(m.group(1))
    # 页 1 头部 "ROUTLEDGE · 开放获取"
    first = text.splitlines()[0] if text.splitlines() else ""
    head = first.split("·")[0].strip()
    if head and PUBLISHER_RE.search(head):
        return normalize_publisher(head)
    ms = PUBLISHER_RE.findall(text)
    for cand in ms:
        c = normalize_publisher(cand)
        if c and len(c) > 2:
            return c
    return ""


def normalize_publisher(s: str) -> str:
    s = clean_ws(s).strip(" ·，,。")
    mapping = {
        "VIRGINIA TECH PUBLISHING": "Virginia Tech Publishing",
        "ROUTLEDGE": "Routledge",
        "TAYLOR & FRANCIS": "Taylor & Francis",
        "SPRINGER": "Springer",
        "SPRINGER NATURE": "Springer Nature",
        "UCL PRESS": "UCL Press",
        "OPEN BOOK PUBLISHERS": "Open Book Publishers",
        "MIT PRESS": "MIT Press",
        "THE MIT PRESS": "MIT Press",
        "NOW PUBLISHERS": "Now Publishers",
        "PALGRAVE MACMILLAN": "Palgrave Macmillan",
        "CAMBRIDGE UNIVERSITY PRESS": "Cambridge University Press",
        "OXFORD UNIVERSITY PRESS": "Oxford University Press",
        "PRINCETON UNIVERSITY PRESS": "Princeton University Press",
        "BIRKHÄUSER": "Birkhäuser",
    }
    return mapping.get(s.upper(), s)


def extract_isbns(text: str) -> list[str]:
    out: list[str] = []
    # 先去掉 DOI（DOI 后缀常含 978... 会被误当 ISBN）
    text = re.sub(r"10\.\d{4,9}/[^\s\u4e00-\u9fff，。；;）)]+", " ", text)
    for m in re.finditer(r"(?<![\d/])(97[89][\d\-\s]{10,17}|ISBN(?:-1[03])?[：:\s]*([\dXx][\d\-\s]{8,16}[\dXx]))", text):
        raw = m.group(0)
        raw = re.sub(r"^ISBN(?:-1[03])?[：:\s]*", "", raw, flags=re.I)
        digits = re.sub(r"[^\dXx]", "", raw)
        if len(digits) in (10, 13):
            digits = digits.upper()
            if digits not in out:
                out.append(digits)
    return out


def extract_doi(text: str) -> str:
    m = re.search(r"(?:DOI[：:\s]*|doi\.org/)?(10\.\d{4,9}/[^\s\u4e00-\u9fff，。；;）)]+)", text, re.I)
    if m:
        doi = m.group(1).rstrip(".,;，。；")
        return doi
    return ""


def extract_license(text: str) -> str:
    m = re.search(r"CC[ -]BY(?:-NC)?(?:-ND)?(?:-SA)?(?:\.)?\s*\d\.\d", text, re.I)
    if m:
        return re.sub(r"\s+", " ", m.group(0)).upper().replace(" ", " ")
    m = re.search(r"Creative Commons Attribution[^\n。；]{0,80}", text)
    if m:
        return clean_ws(m.group(0))
    return ""


def extract_year(text: str) -> str:
    # 先找明确出版/版权语境中的年份
    for pat in (
        r"(?:©|版权|Copyright)[^\n]{0,40}?((?:19|20)\d{2})",
        r"((?:19|20)\d{2})\s*年(?:第[一二三四五六七八九十\d]+版|版|出版|发行)",
        r"(?:出版|发表|Published)[^\n]{0,40}?((?:19|20)\d{2})",
        r"(?:19|20)\d{2}\s*年版",
    ):
        m = re.search(pat, text, re.I)
        if m:
            years = re.findall(r"(?:19|20)\d{2}", m.group(0))
            if years:
                # 取最后一个（通常为当前版本年份）
                return years[-1]
    m = re.search(r"((?:19|20)\d{2})", text)
    return m.group(1) if m else ""


def extract_edition(title: str, text: str) -> str:
    m = re.search(r"第\s*([一二三四五六七八九十\d]+)\s*版", title or "")
    if m:
        return f"第{m.group(1)}版"
    m = re.search(r"第\s*([一二三四五六七八九十\d]+)\s*版", text[:3000])
    if m:
        return f"第{m.group(1)}版"
    return ""


def _desc_ok(text: str) -> bool:
    if len(re.findall(r"[\u4e00-\u9fff]", text)) < 40:
        return False
    if text.count(" . ") > 2 or ". ." in text:
        return False
    if re.search(r"(以任何媒介或格式|许可情况以原书标注为准|中文版权归译者所有|保留所有权利|本中文译本为非商业性|Typst\s*数学排版|正文与图注)", text):
        return False
    if re.match(r"^(?:本书|本教材|全书|本译本|本指南|本手册|该书|《)", text):
        return True
    if re.search(r"本书(?:是|以|将|通过|系统|旨在|力求|汇集|涵盖|围绕|介绍|从)|全书(?:共|分|以|由|系统)|本教材(?:是|旨在|系统)|本综述", text):
        return True
    if re.search(r"旨在|主要介绍|系统介绍|系统阐述|系统考察", text):
        return True
    return bool(re.search(r"本书|全书", text))


def extract_description(doc, title: str = "") -> str:
    """从第 2 页（必要时第 1/3 页）提取内容简介段落。"""
    if doc.page_count < 2:
        return ""
    boundary = re.compile(
        r"^(?:原书|原著|原作|原版|原出版|DOI|ISBN|©|版权|许可|出版|URI|建议引用|引用格式|"
        r"本书根据|本书据|本书依据|英文版|原书网站|重排|开放教材|原作信息|原作许可|原书信息|"
        r"原书依|本译本依据|封面|中文版由|献词|译者说明|学科分类|中图分类|"
        r"第\s*\d+\s*章|译者序|作者简介|序言|前言|目录|目\s*录|关键词|关键字|中图分类号|文献标识码)"
    )
    nt = normalize_key(title)
    for idx in (1, 0, 2):
        if idx >= doc.page_count:
            continue
        lines = page_lines(doc, idx)
        lines = [ln for ln in lines if normalize_key(ln) != nt and not (nt and normalize_key(ln).startswith(nt + "坟头草译"))]
        # 学术论文/报告：摘要标题之后的内容可作为简介
        abstract_idx = [i for i, ln in enumerate(lines) if re.fullmatch(r"(?:摘\s*要|摘　要|内容摘要|Abstract)", ln)]
        if abstract_idx:
            start = abstract_idx[0] + 1
        else:
            starts = [i + 1 for i, ln in enumerate(lines)
                      if "坟头草" in ln or re.match(r"^(?:译者|作者|编著|主编)\s*[：:]", ln)]
            start = max(starts) if starts else 0
        buf: list[str] = []
        for ln in lines[start:]:
            if re.match(r"^(?:原作者|主要单位|通讯作者|作者单位|单位|邮箱|电子邮箱|收稿日期|基金项目)\s*[：:]", ln):
                if buf:
                    break
                continue
            if boundary.match(ln):
                if sum(len(re.findall(r"[\u4e00-\u9fff]", x)) for x in buf) >= 30:
                    break
                buf = []
                continue
            if re.match(r"^\d+(?:\.\d+)*\s+\S", ln):
                if buf:
                    break
                continue
            if len(ln) < 4:
                continue
            if re.search(r"(doi\.org|10\.\d{4,9}/|https?://)", ln, re.I):
                if buf:
                    break
                continue
            if not is_cjk(ln):
                if buf:
                    break
                continue
            if buf and re.match(r"^[^\u4e00-\u9fff]", ln) and not re.match(r"^[（(《“]", ln):
                continue
            buf.append(ln.strip())
            if sum(len(x) for x in buf) > 700:
                break
        if not buf:
            continue
        text = ""
        for x in buf:
            if text and re.match(r"^[A-Za-z0-9]", x) and re.search(r"[A-Za-z0-9]$", text):
                text += " " + x
            else:
                text += x
        text = clean_ws(text)
        if not _desc_ok(text):
            continue
        m = re.search(r"[。！？]", text[:950])
        if m and len(text) > 900:
            text = text[: m.start() + 1]
        return text[:1000]
    return ""


def extract_original_title_from_meta(pages: list[list[str]]) -> str:
    for page in pages[:3]:
        for i, line in enumerate(page):
            m = re.match(r"^(?:(?:原书信息|原著信息)\s*(?:[：:]|\s)|(?:原书书名|原书名|原书|原著|据原书)\s*[：:])\s*(.+)$", line)
            if not m:
                continue
            val = clean_ws(m.group(1))
            # 续行：同一段原书信息在 PDF 里跨行
            joined_parts = [val]
            for nxt in page[i + 1:i + 4]:
                if re.match(r"^(?:ISBN|DOI|版权|许可|中文|译者|出版|原著|原书|中译|本书)", nxt):
                    break
                if not re.search(r"[A-Za-z]{2,}", nxt):
                    break
                joined_parts.append(clean_ws(nxt))
                if re.search(r"(?:Springer|Press|Publishing|Birkhäuser|ISBN|DOI|©)", nxt):
                    break
            if len(joined_parts) > 1:
                val = clean_ws(" ".join(joined_parts))
            # 去掉末尾年份/版次括号
            val = re.sub(r"\s*[（(]\s*(?:19|20)\d{2}[^（）()]*[）)]\s*$", "", val).strip()
            val = re.sub(r"\s*[,，]\s*(?:19|20)\d{2}\s*$", "", val).strip()
            if not re.search(r"[A-Za-z]{3,}", val):
                # 可能只写了作者，看下一行
                if i + 1 < len(page) and re.search(r"[A-Za-z]{3,}", page[i + 1]) and not is_cjk(page[i + 1]):
                    cand = clean_ws(page[i + 1])
                    if len(cand.split()) >= 2 and not re.search(r"(?:著|编|译|Press|Publishing|University|DOI|ISBN)", cand):
                        return cand
                continue
            # 只写作者名的情形（如“原著：Alan R. Rogers”），下一行才是书名
            if len(val.split()) <= 4 and "," not in val and i + 1 < len(page):
                nxt = clean_ws(page[i + 1])
                if (nxt and not is_cjk(nxt) and len(nxt.split()) >= 2
                        and not re.search(r"(?:University|College|Department|19|20)\d{0,2}$", nxt)
                        and not re.search(r"(?:Press|Publishing|Copyright|©|ISBN|DOI)", nxt, re.I)):
                    # 如果当前值看起来像人名（首字母大写），下一行是书名
                    if re.fullmatch(r"(?:[A-ZÀ-Þ][A-Za-zÀ-ÿĀ-ž.'’\-]+\s*){2,5}", val):
                        return nxt
            return val
    return ""


def strip_title_authors(title: str, authors: list[str]) -> str:
    t = clean_ws(title)
    if not t:
        return ""
    for a in sorted([str(x) for x in (authors or []) if str(x).strip()], key=len, reverse=True):
        if len(a) < 3:
            continue
        # 仅去掉独立出现的作者名（避免误伤包含这些词的正常标题）
        t = re.sub(r"(?<![A-Za-zÀ-ÿ])" + re.escape(a) + r"(?![A-Za-zÀ-ÿ])", " ", t)
    t = re.sub(r"\s{2,}", " ", t).strip(" ,;；、")
    return t


def extract_original_title_from_source(project: Path | None, text: str, authors: list[str]) -> str:
    cands: list[tuple[int, str]] = []
    # 1) 强调/引号中的原书名：原书 *Street-Fighting Mathematics: ...*
    for m in re.finditer(r"原书[^\n*]{0,300}?\*([^*\n]{4,220})\*", text):
        v = clean_ws(m.group(1))
        if re.search(r"[A-Za-z]{3,}", v) and not is_cjk(v):
            cands.append((10, v))
    # 2b) 注释行形如 “Author & Author, Title (year)”：只取逗号后的书名
    for line in text.splitlines():
        s = line.strip()
        if not s.startswith("//"):
            continue
        body = re.sub(r"^//+\s*", "", s).strip(" =-_")
        if not body or is_cjk(body) or not re.search(r"[A-Za-z]{3,}", body):
            continue
        if re.search(r"(?:\band\b|&)", body) and "," in body and not re.search(r"(?:Press|Publisher|©|ISBN|DOI|University)", body, re.I):
            tail = body.split(",", 1)[1].strip()
            tail = re.sub(r"\s*\((?:19|20)\d{2}\)\s*$", "", tail).strip()
            if len(tail.split()) >= 2 and not re.search(r"20\d{2}|19\d{2}", tail):
                cands.append((6, tail))
    # 3) 注释/正文括号中的英文原名（如 // 原作者：...（Large-Scale ... , 2023））
    for line in text.splitlines()[:80]:
        if not re.search(r"(?:原作者|原书|原著|原书名|中文译本|中文版)", line):
            if not line.strip().startswith("//"):
                continue
        for m in re.finditer(r"[（(]([^（）()]{5,220}?)[）)]", line):
            inner = clean_ws(m.group(1))
            if not re.search(r"[A-Za-z]{3,}", inner) or is_cjk(inner):
                continue
            if re.search(r"(?:size\s*:|:\s*\d|\[?pt\]?\b|px\b|em\b|cm\b)", inner, re.I):
                continue
            inner2 = re.sub(r"\s*[,，]\s*(?:19|20)\d{2}\s*$", "", inner).strip()
            if re.search(r"(?:ISBN|DOI|CC BY|http|Typst|CeTZ|19\d{2}|20\d{2} 年|中文|译文|译本)", inner2):
                continue
            inner = inner2
            if len(inner.split()) >= 2:
                cands.append((7, inner))
    # 4) Typst 正文里的 原书：Title
    for m in re.finditer(r"原书(?:名)?\s*[：:]\s*([^\n\]]+)", text):
        v = clean_ws(m.group(1)).strip("* ")
        if (re.search(r"[A-Za-z]{3,}", v) and not is_cjk(v)
                and not re.search(r"(?:size\s*:|pt\b|Typst|CeTZ)", v)):
            cands.append((9, v))
    # 5b) 连续行注释组成的原书信息块：// 原书：Author, Title, / // Publisher...
    src_lines = text.splitlines()
    for idx, ln in enumerate(src_lines):
        if not re.search(r"//\s*(?:原书|原著|原书名)\s*[：:]", ln):
            continue
        block = [re.sub(r"^//+\s*", "", ln.strip())]
        for nxt in src_lines[idx + 1: idx + 6]:
            if not nxt.strip().startswith("//"):
                break
            block.append(re.sub(r"^//+\s*", "", nxt.strip()))
        joined = " ".join(block)
        joined = re.sub(r"^(?:原书|原著|原书名)\s*[：:]\s*", "", joined)
        joined = clean_ws(joined)
        if re.search(r"[A-Za-z]{3,}", joined):
            cands.append((7, joined))
    # 5) 注释 原书：Author, Original Title / 原书：Title, date
    for m in re.finditer(r"//[^\n]*(?:原书|原著|原书名)[：:]\s*([^\n]+)", text):
        v = clean_ws(m.group(1))
        if "&" in v or " and " in v or any(a and a in v for a in authors):
            if "," in v:
                tail = v.split(",", 1)[1].strip()
                if re.search(r"[A-Za-z]{3,}", tail) and not is_cjk(tail):
                    cands.append((6, tail))
                    continue
        if re.search(r"[A-Za-z]{3,}", v) and not is_cjk(v):
            cands.append((6, v))
    # 2) 行注释中的英文书名：//  Synaptic Plasticity: ...（放置在后，低优先级）
    for line in text.splitlines():
        s = line.strip()
        if not s.startswith("//"):
            continue
        body = re.sub(r"^//+\s*", "", s).strip(" =-_")
        if not body or is_cjk(body):
            continue
        if re.search(r"(?:Typst|CeTZ|import|#let|#set|http|github|===|中文|译者|排版|译本|@@|&)", body, re.I):
            continue
        if "," in body and ":" not in body:
            continue
        if re.search(r"[A-Za-z]{3,}\s+[A-Za-z]{3,}", body) and not re.search(r"(?:ed\.|eds\.|Press|Publisher|©|ISBN|DOI|University)", body, re.I):
            score = 8 if ":" in body else 5
            if len(body.split()) >= 3:
                cands.append((score, body))
    if not cands:
        return ""
    cands.sort(key=lambda x: (x[0], len(x[1])), reverse=True)
    for _, v in cands:
        v = clean_ws(v)
        v = re.sub(r"\s*[,，]\s*(?:January|February|March|April|May|June|July|August|September|October|November|December)\s+\d{1,2}(?:,\s*(?:19|20)\d{2})?\s*$", "", v, flags=re.I)
        v = re.sub(r"\s*[,，]\s*(?:19|20)\d{2}\s*$", "", v).strip()
        v = re.sub(r"\s*[（(](?:19|20)\d{2}[^（）()]*[）)]\s*$", "", v).strip()
        v = re.sub(r"\s*\*+$", "", v).strip(" :：-—")
        v = v.strip("_").strip()
        v = re.sub(r"^[&,，\s]+", "", v)
        v = v.strip("_\\ ")
        if len(v.split()) >= 2:
            return v
    return ""


def extract_from_pdf(pdf: Path) -> dict[str, object]:
    import pymupdf

    doc = pymupdf.open(pdf)
    meta = doc.metadata or {}
    pages = [page_lines(doc, i) for i in range(min(5, doc.page_count))]
    first_text = "\n".join("\n".join(p) for p in pages)
    first_page_text = "\n".join(pages[0]) if pages else ""
    page2_text = "\n".join(pages[1]) if len(pages) > 1 else ""

    # 中文标题：PDF 元数据 / 文件名 优先，封面标题行用于补副标题
    title = ""
    title_cands: list[str] = []
    for line in pages[0] if pages else []:
        if len(line) < 2 or len(line) > 60:
            continue
        if "坟头草" in line or re.search(r"(著|编|译|出版社|出版公司|开放获取|年版|许可|CC BY|DOI|ISBN|中文全译本|译本)", line):
            continue
        if not is_cjk(line) or cjk_ratio(line) < 0.45:
            continue
        if looks_like_header(line):
            continue
        title_cands.append(clean_ws(line))
    mtitle = clean_ws(meta.get("title") or "")
    if mtitle and is_cjk(mtitle):
        mtitle = re.sub(r"（坟头草译）$", "", mtitle).strip()
        # “中文：English Title”式标题拆开
        mm = re.match(r"^(.{2,80}?)[：:]\s*([A-Za-z][A-Za-z0-9 ,:;.'’&()\-]{5,})$", mtitle)
        if mm and is_cjk(mm.group(1)):
            mtitle = clean_ws(mm.group(1))
        title = mtitle
    if not title:
        title = pdf_stem(pdf)
    # 封面可能给出比文件名更完整的书名（如 PDF 文件名短于封面）
    if title_cands:
        joined = "".join(title_cands)
        if normalize_key(title) == normalize_key(title_cands[0] and joined):
            # 封面标题与书名一致；如果有多行且第一行就是书名，后续行可能是副标题
            pass
    subtitle = ""
    if len(title_cands) >= 2:
        first = normalize_key(title_cands[0])
        if first and normalize_key(title) == first:
            tail = [x for x in title_cands[1:] if not (re.search(r"\s{2,}", x) and len(x) < 40) and not re.search(r"[·•]", x)]
            if tail:
                subtitle = clean_ws("".join(tail))
                if subtitle.startswith("："):
                    subtitle = subtitle[1:]

    # 原书名
    original_title = extract_original_title_from_pages(pages)
    meta_ot = extract_original_title_from_meta(pages)
    if meta_ot and len(meta_ot) >= 6:
        original_title = meta_ot
    if original_title and re.fullmatch(r"(?:[A-Z]\s+){2,}[A-Z]", original_title.strip()):
        original_title = ""

    # 作者
    authors, authors_zh, role = extract_authors_from_pages(pages)
    meta_author = (meta.get("author") or "").strip()
    if (not authors or all(is_cjk(a) for a in authors)) and meta_author:
        a, az, r = parse_author_string(meta_author)
        if a and (not authors or all(is_cjk(x) for x in a)):
            authors, authors_zh, role = a, az, r or role

    publisher = extract_publisher(first_page_text + "\n" + page2_text + "\n" + "\n".join("\n".join(p) for p in pages[2:4]))
    isbns = extract_isbns(first_text)
    doi = extract_doi(first_text)
    license_ = extract_license(first_text)
    year = extract_year(first_page_text + "\n" + page2_text + "\n" + "\n".join("\n".join(p) for p in pages[2:4]))
    edition = extract_edition(title, first_text)
    description = extract_description(doc, title)

    # 作者清理：复杂括号写法
    if authors:
        cleaned_a, cleaned_az = [], authors_zh
        for a in authors:
            a = clean_ws(a)
            if "坟头草" in a:
                continue
            if a and a not in cleaned_a:
                cleaned_a.append(a)
        authors = cleaned_a
        # 若是 “英文（中文）” 已拆分；若是纯中文且无拉丁名，authors_zh 保持
    pages_count = doc.page_count
    creation = meta.get("creationDate") or ""
    m = re.search(r"D:(\d{4})(\d{2})(\d{2})", creation)
    compiled_at = f"{m.group(1)}-{m.group(2)}-{m.group(3)}" if m else ""
    doc.close()
    return {
        "title": title,
        "subtitle": subtitle,
        "original_title": original_title,
        "authors": authors,
        "authors_zh": authors_zh,
        "author_role": role or "著",
        "source_publisher": publisher,
        "source_year": year,
        "source_edition": edition,
        "source_isbn": isbns,
        "source_doi": doi,
        "source_license": license_,
        "description": description,
        "pages": pages_count,
        "compiled_at": compiled_at,
    }


def count_words(pdf: Path) -> tuple[int, int]:
    import pymupdf

    doc = pymupdf.open(pdf)
    text = "\n".join(p.get_text() for p in doc)
    doc.close()
    cjk = len(re.findall(r"[\u4e00-\u9fff]", text))
    lat = len(re.findall(r"[A-Za-zÀ-ÖØ-öø-ÿĀ-ž]+", text))
    return cjk, cjk + lat


# ---------------------------------------------------------------------------
# 源 + PDF 合并
# ---------------------------------------------------------------------------

def _raw_pdf_meta(project: Path | None) -> tuple[str, str]:
    """读取 work/typst/<project>/raw 内原书 PDF 的标题与作者（若有）。"""
    if not project:
        return "", ""
    raw_dir = WORK / project.name / "raw"
    if not raw_dir.exists():
        return "", ""
    cands: list[tuple[str, str]] = []
    try:
        import pymupdf
    except Exception:
        return "", ""
    for f in sorted(raw_dir.rglob("*.pdf")):
        if f.name.lower() in ("t3.pdf", "t4.pdf", "t5.pdf"):
            continue
        try:
            d = pymupdf.open(f)
            m = d.metadata or {}
            d.close()
        except Exception:
            continue
        t = clean_ws(m.get("title") or "")
        a = clean_ws(m.get("author") or "")
        if t and len(t) >= 4:
            cands.append((t, a))
    if not cands:
        return "", ""
    # 优先含英文字母且较长的标题
    cands.sort(key=lambda x: (bool(re.search(r"[A-Za-z]{3}", x[0])), len(x[0])), reverse=True)
    return cands[0]


def extract_book(pdf: Path, project: Path | None) -> dict[str, object]:
    pdf_info = extract_from_pdf(pdf)
    src_info: dict[str, object] = {}
    if project:
        text = source_text(project)
        sd = parse_set_document(text)
        src_info = sd
        stitle = ""
        if isinstance(sd.get("title"), str):
            stitle = clean_ws(str(sd["title"]))
        elif isinstance(sd.get("book-title"), str):
            stitle = clean_ws(str(sd["book-title"]))
        if sd.get("book-subtitle") and stitle and "：" not in stitle:
            stitle = stitle + "：" + clean_ws(str(sd["book-subtitle"]))
        if stitle:
            stitle = re.sub(r"（坟头草译）$", "", stitle).strip()
            # 若标题中夹带英文原名：“中文：English Title”，拆分
            m = re.match(r"^(.{2,80}?)[：:]\s*([A-Za-z][A-Za-z0-9 ,:;.'’&()\-]{5,})$", stitle)
            if m and is_cjk(m.group(1)):
                pdf_info["title"] = clean_ws(m.group(1))
                if not pdf_info.get("original_title"):
                    pdf_info["original_title"] = clean_ws(m.group(2))
            else:
                pdf_info["title"] = stitle
        # 作者来源补漏
        sa = sd.get("author") or sd.get("book-author") or sd.get("book-authors") or sd.get("book-editors")
        if isinstance(sa, list):
            sa = "；".join(str(x) for x in sa if str(x).strip() and "坟头草" not in str(x))
        if sa:
            a, az, r = parse_author_string(str(sa))
            cur_a = pdf_info.get("authors") or []
            cur_az = pdf_info.get("authors_zh") or []
            latin_a = [x for x in a if re.search(r"[A-Za-z]", x)]
            zh_a = [x for x in a if is_cjk(x)]
            if a and not cur_a:
                pdf_info["authors"] = a
                pdf_info["authors_zh"] = az or zh_a
                pdf_info["author_role"] = r or pdf_info.get("author_role") or "著"
            elif latin_a and all(is_cjk(str(x)) for x in cur_a):
                # PDF 只抓到中文名，源里有英文原名
                pdf_info["authors"] = latin_a
                if not pdf_info.get("authors_zh"):
                    pdf_info["authors_zh"] = cur_a
                pdf_info["author_role"] = r or pdf_info.get("author_role") or "著"
            elif zh_a and not cur_az:
                pdf_info["authors_zh"] = zh_a
            if az:
                for x in az:
                    if x not in pdf_info.get("authors_zh", []):
                        pdf_info.setdefault("authors_zh", []).append(x)
        if sd.get("book-en") or sd.get("book-title-en"):
            ot = clean_ws(str(sd.get("book-en") or sd.get("book-title-en")))
            if ot:
                pdf_info["original_title"] = ot
                src_info["_ot_from_var"] = True
        kw = sd.get("keywords")
        if kw:
            pdf_info["keywords"] = [x.strip() for x in re.split(r"[,，、;；|]", str(kw)) if x.strip()]
        # 源里的 ISBN/DOI/出版社/年份（只扫描偏前部，避免参考文献干扰）
        head = text[:20000]
        if not pdf_info.get("source_isbn"):
            pdf_info["source_isbn"] = extract_isbns(head)[:6]
        if not pdf_info.get("source_doi"):
            pdf_info["source_doi"] = extract_doi(head)
        if not pdf_info.get("source_publisher"):
            pdf_info["source_publisher"] = extract_publisher(head)
        if not pdf_info.get("source_year"):
            pdf_info["source_year"] = extract_year(head)
        if not pdf_info.get("source_license"):
            pdf_info["source_license"] = extract_license(head)
        if not pdf_info.get("source_edition"):
            pdf_info["source_edition"] = extract_edition(str(pdf_info.get("title") or ""), head)
        # 源文件注释里的原著信息（如 // 原著：Dan Boneh, Victor Shoup, A Graduate...）
        if not src_info.get("_ot_from_var"):
            src_ot = extract_original_title_from_source(project, text, pdf_info.get("authors") or [])
            if src_ot:
                src_clean = strip_title_authors(src_ot, pdf_info.get("authors") or [])
                if len(src_clean.split()) >= 2:
                    pdf_info["original_title"] = src_ot
                    src_info["_ot_from_source"] = True
    # fallback title from filename
    if not pdf_info.get("title"):
        pdf_info["title"] = pdf_stem(pdf)
    raw_title, raw_author = _raw_pdf_meta(project)
    # 原书名：源变量/源注释 > 原书 PDF 元数据 > 封面/扉页推断
    if raw_title and re.search(r"[A-Za-z]{3}", raw_title) and not src_info.get("_ot_from_var") and not src_info.get("_ot_from_source"):
        cur = str(pdf_info.get("original_title") or "")
        cur = strip_title_authors(cur, pdf_info.get("authors") or [])
        cur = re.sub(r"\s*[,，]\s*(?:19|20)\d{2}\s*$", "", cur).strip()
        usable_raw = (not re.search(r"(?:\.pdf|\.key|\.epub)$|Untitled|Microsoft|Layout", raw_title, re.I)
                      and len(raw_title.split()) >= 2)
        def looks_bad(c: str) -> bool:
            if not c or len(clean_ws(c)) < 5:
                return True
            if re.search(r"University|College|Department|Professor|Press|Publishing", c):
                return True
            if re.search(r"(?:^|,)\s*[A-Z][a-z]+ [A-Z][a-z]+,", c):
                return True
            # 标题里混入作者名
            if any(a and a in c for a in (pdf_info.get("authors") or [])):
                return True
            return False
        if usable_raw:
            if cur == raw_title:
                pdf_info["original_title"] = raw_title
            elif cur.startswith(raw_title):
                extra = cur[len(raw_title):]
                if re.match(r"^\s*[:：]", extra) and extra.strip(" :：") and not looks_bad(cur):
                    pdf_info["original_title"] = cur
                else:
                    pdf_info["original_title"] = raw_title
            elif looks_bad(cur):
                pdf_info["original_title"] = raw_title
    # 去掉原书名里可能带上的作者前缀/后缀及 Markdown/Typst 标记
    cur_ot = clean_ws(str(pdf_info.get("original_title") or ""))
    aa = pdf_info.get("authors") or []
    cur_ot = strip_title_authors(cur_ot, aa)
    cur_ot = cur_ot.strip("_*\\ ")
    cur_ot = re.sub(r"^[&,，\s]+", "", cur_ot)
    cur_ot = re.sub(r"\s*\\\s*$", "", cur_ot).strip()
    # 去掉标题后附带的出版社/年份/丛书信息（来自原书信息段）
    cur_ot = re.split(r"\s*[.,]\s*(?:Cham:\s*)?(?:Springer|Birkhäuser|Routledge|MIT Press|Now Publishers|Palgrave|Open Book|Lever Press|[A-Z][A-Za-z&.'-]*(?:\s+[A-Z][A-Za-z&.'-]*){0,3}\s+(?:Press|Publishing|Verlag))", cur_ot)[0]
    cur_ot = re.sub(r"\s*[,，]\s*(?:19|20)\d{2}.*$", "", cur_ot)
    cur_ot = re.sub(r"\s*,\s*(?:Oberwolfach Seminars|Lecture Notes[^,.]*|Particle Acceleration[^,.]*)\s*\d*", "", cur_ot, flags=re.I)
    cur_ot = re.sub(r"\s*[(（].*$", "", cur_ot).strip(" ,，;；")
    cur_ot = re.sub(r"\s*[—–-]\s*$", "", cur_ot).strip()
    pdf_info["original_title"] = clean_ws(cur_ot)
    # 作者：若仍为空/只有中文而原书 PDF 有作者，用原书元数据补充
    if raw_author:
        cur_a = pdf_info.get("authors") or []
        if not cur_a or all(is_cjk(str(x)) for x in cur_a):
            a, az, r = parse_author_string(raw_author)
            if a and any(re.search(r"[A-Za-z]", x) for x in a):
                if not pdf_info.get("authors_zh") and cur_a:
                    pdf_info["authors_zh"] = cur_a
                pdf_info["authors"] = a
                if az:
                    pdf_info["authors_zh"] = az
                pdf_info["author_role"] = r or pdf_info.get("author_role") or "著"
    # normalize title whitespace / edition suffix for display
    title = clean_ws(str(pdf_info.get("title") or ""))
    title = re.sub(r"[（(]\s*坟头草\s*译?\s*[）)]\s*$", "", title).strip()
    # 中文标题里附带英文原名：“神经科学基础（Foundations of Neuroscience）”
    mm = re.match(r"^(.{2,}?)[（(]\s*([A-Za-z][A-Za-z0-9 ,:;.'’&()\-]{4,})\s*[）)]$", title)
    if mm and is_cjk(mm.group(1)):
        title = clean_ws(mm.group(1))
        if not pdf_info.get("original_title"):
            pdf_info["original_title"] = clean_ws(mm.group(2))
    # 去掉重复的副标题尾部，如“开放获取音乐学（第二卷）：第二卷”
    md = re.match(r"^(.+?)[：:]\s*(.+)$", title)
    if md and normalize_key(md.group(2)) in normalize_key(md.group(1)):
        title = clean_ws(md.group(1))
    pdf_info["title"] = title
    sp = clean_ws(str(pdf_info.get("source_publisher") or ""))
    sp = re.sub(r"\s*[，,]\s*(?:19|20)\d{2}\s*年?\s*$", "", sp).strip()
    sp = re.sub(r"\s*[（(][^（）()]*[）)]\s*$", "", sp).strip()
    if sp.lower().startswith(("http://", "https://", "www.")):
        sp = ""
    pdf_info["source_publisher"] = sp
    pdf_info["original_title"] = clean_ws(str(pdf_info.get("original_title") or ""))
    # clean authors / zh
    cleaned_authors = []
    for x in pdf_info.get("authors", []):
        x = clean_ws(str(x))
        if not x or "坟头草" in x:
            continue
        x = re.sub(r"\s*[（(]\s*(?:eds?|editors?)\.?\s*[）)]\s*$", "", x, flags=re.I)
        x = re.sub(r"\s*[（(]\s*(?:编|著|主编)\s*[）)]\s*$", "", x)
        x = x.strip(" ,;；")
        if x and x not in cleaned_authors:
            cleaned_authors.append(x)
    pdf_info["authors"] = cleaned_authors
    pdf_info["authors_zh"] = [clean_ws(x) for x in pdf_info.get("authors_zh", []) if clean_ws(x) and x not in pdf_info["authors"]]
    # keywords clean
    kws = pdf_info.get("keywords") or []
    pdf_info["keywords"] = [clean_ws(x) for x in kws if clean_ws(x)]
    # word count only for final record creation (slow); caller can pass skip
    return pdf_info


# 人工校订的元信息（原书自动抽取失败/易错的书目）。仍可在 meta.json 里覆盖。
CURATED_FIXES: dict[str, dict[str, object]] = {
    "brainbodymodeling": {
        "original_title": "Brain and Human Body Modeling 2020: Computational Human Models Presented at EMBC 2019 and the BRAIN Initiative® 2019 Meeting",
    },
    "cellmolecular": {
        "original_title": "Cell and Molecular Biology: What We Know & How We Found Out",
        "source_publisher": "Self-published",
    },
    "compgenomics": {
        "original_title": "Computational Genomics with R",
        "source_publisher": "Chapman & Hall/CRC",
    },
    "genomicprediction": {
        "original_title": "Multivariate Statistical Machine Learning Methods for Genomic Prediction",
    },
    "royalobservatory": {
        "original_title": "The Royal Observatory, Greenwich, 1881–1939: Astronomy, astronomers and heritage in a changing world",
    },
    "thermochem": {
        "source_publisher": "Howard DeVoe",
        "source_year": "2020",
    },
    "computationalphysiology": {"source_publisher": "Springer"},
    "activedisturbancerejectioncontrol": {"source_publisher": "Birkhäuser"},
    "epidemiology": {"original_title": "Epidemiology", "source_publisher": "Virginia Tech University Libraries"},
    "archaeologyiran": {
        "original_title": "The Archaeology of Iran from the Palaeolithic to the Achaemenid Empire",
        "authors": ["Roger Matthews", "Hassan Fazeli Nashli"],
        "authors_zh": ["罗杰·马修斯", "哈桑·法泽利·纳什利"],
        "source_publisher": "Routledge",
    },
    "meteo": {"source_publisher": "Stockholm University Press"},
    "onlinedistanceeducation": {"source_publisher": "UCL Press"},
    "sciencepoliticspublichealth": {"source_publisher": "Palgrave Macmillan"},
    "sharingeconomyeurope": {"source_publisher": "Palgrave Macmillan"},
    "teleologicalkalam": {"source_publisher": "Palgrave Macmillan"},
    "distalgo": {"source_publisher": "Aalto University"},
    "foundationsneuroscience": {"source_publisher": "Michigan State University Libraries"},
    "molecularecology": {"source_publisher": "Wheaton College Open Press"},
    "nonlinearalgebra": {"source_publisher": "American Mathematical Society"},
    "synapticplasticity": {"source_publisher": "IntechOpen"},
    "convexopt": {"source_publisher": "Cambridge University Press"},
    "spa": {"source_publisher": "Aarhus University"},
    "advanceddataanalysis": {"source_publisher": "Self-published"},
    "causalinference": {"source_publisher": "Self-published"},
    "ccn": {"source_publisher": "Self-published"},
    "consensusblockchain": {"source_publisher": "Self-published"},
    "cryptobook": {"source_publisher": "Self-published"},
    "diffprog": {"source_publisher": "Self-published"},
    "dltheory": {"source_publisher": "Self-published", "source_year": "2021"},
    "evolutionaryecology": {"source_publisher": "Self-published"},
    "humangenome": {"source_publisher": "Self-published"},
    "llmfoundations": {"source_publisher": "Self-published"},
    "logicalverification": {"source_publisher": "Self-published"},
    "manipulation": {"source_publisher": "Self-published"},
    "mechinterp": {"source_publisher": "Self-published"},
    "probprog": {"source_publisher": "Self-published"},
    "quantum": {"source_publisher": "Self-published"},
    "quantumalgo": {"source_publisher": "Self-published"},
    "underactuated": {"source_publisher": "Self-published"},
    "zkproofs": {"source_publisher": "Self-published"},
}

# 2026-12-21 元信息审计补正（证据见各项目模板/前言/封面）。
CURATED_FIXES.update({
    "micropharmimmuno": {"original_title": "Microbiology, Pharmacology, and Immunology for Pre-Clinical Students"},
    "delftsecomputation": {"original_title": "Delftse Foundations of Computation, 2nd edition", "source_year": "2022"},
    "biostats": {"original_title": "Modern Statistics for Modern Biology"},
    "metaanalysis": {"original_title": "Doing Meta-Analysis in R: A Hands-On Guide"},
    "causalinference": {"original_title": "Causal Inference: What If", "source_publisher": "Chapman & Hall/CRC"},
    "differentialgeometry": {"original_title": "Differential Geometry: From Elastic Curves to Willmore Surfaces", "source_year": "2024"},
    "aquaticparasitology": {
        "original_title": "Aquatic Parasitology: Ecological and Environmental Concepts and Implications of Marine and Freshwater Parasites",
        "authors": ["Nico J. Smit", "Bernd Sures"],
    },
    "socialaffectiveneuroscience": {
        "original_title": "Social and Affective Neuroscience of Everyday Human Interaction: From Theory to Methodology",
        "authors": [
            "Paulo Sérgio Boggio",
            "Tanja S. H. Wingenbach",
            "Marília Lira da Silveira Coêlho",
            "William Edgar Comfort",
            "Lucas Murrins Marques",
            "Marcus Vinicius C. Alves",
        ],
        "authors_zh": [],
    },
    "scientificjournals": {
        "original_title": "A History of Scientific Journals: Publishing at the Royal Society, 1665–2015",
        "authors_zh": [],
    },
    "positivepsychologyreligion": {"original_title": "Handbook of Positive Psychology, Religion, and Spirituality"},
    "epigenetics": {
        "original_title": "Introduction to Epigenetics",
        "authors": ["Renato Paro", "Ueli Grossniklaus", "Raffaella Santoro", "Anton Wutz"],
        "source_doi": "10.1007/978-3-030-68670-3",
    },
    "probprog": {"original_title": "An Introduction to Probabilistic Programming"},
    "sweetpotatogenome": {"original_title": "The Sweetpotato Genome"},
    "brainmodelling2": {
        "original_title": "Mathematical Modelling of the Human Brain II: From Glymphatics to Deep Learning",
        "authors": ["Jørgen S. Dokken", "Kent-Andre Mardal", "Marie E. Rognes", "Lars Magnus Valnes", "Vegard Vinje"],
        "source_publisher": "Springer",
    },
    "unlockingai": {
        "original_title": "Unlocking Artificial Intelligence: From Theory to Applications",
        "authors": ["Christopher Mutschler", "Christian Münzenmayer", "Norman Uhlmann", "Alexander Martin"],
        "authors_zh": [],
    },
    "hyperparametertuning": {
        "original_title": "Hyperparameter Tuning for Machine and Deep Learning with R: A Practical Guide",
        "authors": ["Eva Bartz", "Thomas Bartz-Beielstein", "Martin Zaefferer", "Olaf Mersmann"],
    },
    "foundationsneuroscience": {"original_title": "Foundations of Neuroscience"},
    "humangenome": {
        "original_title": "An Owner’s Guide to the Human Genome: An Introduction to Human Population Genetics, Variation and Disease",
        "source_publisher": "Stanford University",
    },
    "embeddedsystems": {"original_title": "Embedded System Design: Embedded Systems Foundations of Cyber-Physical Systems, and the Internet of Things"},
    "dltheory": {"original_title": "The Principles of Deep Learning Theory: An Effective Theory Approach to Understanding Neural Networks"},
    "memoryconsistency": {"original_title": "A Primer on Memory Consistency and Cache Coherence, Second Edition", "source_year": "2020"},
    "teleologicalkalam": {"authors": ["Andrew Loke"], "author_role": "著"},
    "batterytech": {"authors": ["Stefano Passerini", "Linda Barelli", "Manuel Baumann", "Jens F. Peters", "Marcel Weil"]},
    "worldhistoryinternationalstudies": {
        "authors": ["Isabelle Duyvesteyn", "Anne Marieke van der Wal"],
        "author_role": "编",
        "source_publisher": "Leiden University Press",
    },
    "logicalverification": {
        "authors": ["Anne Baanen", "Alexander Bentkamp", "Jasmin Blanchette", "Xavier Généreux", "Johannes Hölzl", "Jannis Limperg"],
        "authors_zh": [],
    },
    "musicology2": {"authors": ["Daniel Barolsky", "Louis Epstein"]},
    "feedbacksystems": {"source_publisher": "Princeton University Press"},
    "foundationsdatascience": {"source_publisher": "Cambridge University Press"},
    "distrl": {"source_publisher": "The MIT Press"},
    "voiceinterfaces": {"source_publisher": "Language Science Press"},
    "allocationmicro": {"source_publisher": "Open Book Publishers", "source_doi": "10.11647/OBP.0466"},
    "macro": {"source_publisher": "LSE Press", "source_doi": "10.31389/lsepress.ame"},
    "bioinspiredinformation": {"source_publisher": "Springer"},
    "actuariallearning": {"source_publisher": "Springer"},
    "entrepreneurialsociety": {"source_publisher": "Springer"},
    "globalgovernance": {"source_publisher": "Cambridge University Press"},
    "poetryandnumber": {"source_publisher": "Cambridge University Press"},
    "legalpersonhood": {"source_publisher": "Oxford University Press"},
    "lawforcs": {"source_publisher": "Oxford University Press", "source_license": "CC BY-NC-ND 4.0"},
    "internationalenergyeconomics": {"source_publisher": "Palgrave Macmillan"},
    "darkmatter": {"source_year": "2026", "source_doi": "10.1007/978-3-032-28881-3"},
    "llmfoundations": {"source_year": "2026"},
    "socialglobalhealth": {
        "source_isbn": ["9780367652098", "9780367652111", "9781000713329", "9781000713336", "9781003128373"],
    },
    "causalitypolicy": {"source_doi": "10.1007/978-3-031-12982-7"},
    "nuclearneutrinoastro": {"source_doi": "10.1007/978-3-031-83387-8"},
    "datascienceecon": {"source_doi": "10.1007/978-3-030-66891-4"},
    "consensusblockchain": {"subtitle": "从飞机控制到加密货币的共识理论"},
    "gravitycosmology": {"subtitle": "与女性先驱者一同探索与发现之旅"},
    "evolutionaryecology": {"subtitle": ""},
    "spa": {"subtitle": ""},
    "bayesiancognition": {"source_license": "CC BY-NC-ND 4.0"},
    "nonlinearacoustics": {"title": "非线性声学（第三版）", "source_license": "CC BY 4.0"},
    "beginningalgebraicgeometry": {"source_license": "CC BY-NC 4.0"},
    "thermochem": {"authors_zh": []},
    "officialstatisticsml": {"authors_zh": []},
    "compgenomics": {"authors_zh": []},
    "scatteringamplitudes": {"authors_zh": []},
    "ccn": {"authors_zh": []},
    "digitalanthropologychina": {"authors_zh": ["丹尼尔·米勒", "王心远"]},
    "onlinedistanceeducation": {
        "authors_zh": [],
        "description": "本书为原书的中文全译本，依 CC BY-NC 4.0 许可翻译；书中插图经重新绘制，图题、表题、标题与行文均已译为中文，参考文献保留原文著录格式。译文中的人名、机构名与术语首次出现时附原文，以便对照。",
    },
    "pulmonaryphysiology": {
        "description": "本书是面向本科医学预科（pre-clinical）学生的呼吸生理学基础教材，依据 USMLE 内容指南编写，覆盖肺力学、肺容积与顺应性、气流与气道阻力、气体交换、肺循环、通气／血流匹配、酸碱平衡、气体运输、呼吸调控与呼吸困难等 18 个专题。原书由 Virginia Tech Publishing 于 2022 年出版，依 Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License（CC BY-NC-SA 4.0）许可发布。本中文译本同样依 CC BY-NC-SA 4.0 许可发布。",
    },
    "cardiovascularphysiology": {
        "description": "本书是面向本科医学预科（pre-clinical）学生的心血管病理生理学基础教材，依据 USMLE 内容指南编写，按疾病逐章介绍心律失常、心力衰竭、高血压、瓣膜病、心音与杂音、先天性心脏病与缺血性心脏病，并附前言、作者简介与教师资源。原书由 Virginia Tech Publishing 于 2022 年出版，依 Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License（CC BY-NC-SA 4.0）许可发布。本中文译本同样依 CC BY-NC-SA 4.0 许可发布。",
    },
    "mediasystemseurope": {
        "description": "本书是项目 EUMEPLAT——欧洲媒体平台：评估欧洲文化的正面与负面外部性（European Media Platforms: Assessing Positive and Negative Externalities for European Culture）——的一部分，该项目获得欧盟“地平线 2020”研究与创新计划资助，资助协议编号为 101004488。书中的信息与观点属于作者，不必然反映欧盟的官方意见。欧盟机构与团体，以及代表其行事的任何个人，均不对书中信息的使用承担责任。",
    },
    "sistersbrotherhood": {
        "description": "本译本将原书译为中文并重新排版，章题、节题与正文为中文，脚注按全书连续编号，参考文献保留原书英文条目，索引词条附原文以便检索并沿用原书页码，封面沿用原书封面图版。",
    },
    "eftbrokensymmetry": {
        "description": "对称性自科学诞生之日起就伴随着我们理解自然内部运行机制的尝试。自发对称破缺（SSB）这一强有力的概念，使人们能够把复杂的实验现象学与自然规律的简单性调和起来。因此，它几乎是每一部量子场论教材中必不可少的要素。然而，教科书层次的通常处理，只不过给出了这一学科在 20 世纪 60 年代早期发展阶段的简化版本。这很难公正地体现 SSB 的丰富性与美感。此外，过去二十年中该领域的发展，显著加深了我们对量子多体系统中 SSB 的理解。本书试图填补文献中的这一空白，从有效场论（EFT）的视角给出 SSB 图景的最新综述。",
    },
    "climatechange": {
        "description": "《气候变化：地球科学视角》确实是一项团队合作的成果。共同主编克里斯滕·圣约翰与劳伦斯·克里塞克对全体作者团队的知识、专长与坚持不懈深表感激。能与各位共同完成这本协作教材，我们深感荣幸。此外，还要感谢为开放获取出版费用提供资助的作者单位：俄亥俄州立大学伯德极地与气候研究中心冰芯抢救基金、宾夕法尼亚印第安纳大学、詹姆斯麦迪逊大学、宾夕法尼亚州立大学、得克萨斯农工大学加尔维斯顿分校以及代顿大学。我们也向准许我们使用本书图表并常常免除费用的出版商及其他版权持有者致以谢意。",
    },
    "learninganalyticsmethods": {
        "description": "本书是一本面向学习分析研究者与实践者的完整方法与教程指南。全书分为五篇共 22 章：入门篇介绍教育数据集、R 语言入门、数据清洗与整理、入门统计学以及数据可视化与报告；机器学习篇涵盖预测建模、基于相异度的聚类与潜在剖面分析；时序方法篇介绍序列分析、VaSSTra 纵向动力学建模、马尔可夫模型与过程挖掘、多通道序列分析及教育过程挖掘；网络分析篇讨论社会网络分析、社区检测、时序网络分析、认知网络分析与有序网络分析；心理测量篇讲述心理网络、因子分析与结构方程模型，并以复杂系统视角展望教育研究的未来。",
    },
    "musicology2": {"keywords": ["音乐学", "数字人文", "音乐史", "乐谱分析", "学术出版", "音乐理论"]},
    "musicpsychology": {"keywords": ["音乐心理学", "音乐认知", "情绪", "神经科学", "实验心理学", "音乐治疗"]},
    "nonlinearacoustics": {"keywords": ["非线性声学", "声学", "波动", "流体力学", "冲击波", "声传播"]},
    "royalobservatory": {"keywords": ["皇家天文台", "天文学史", "格林尼治", "天文观测", "科学史", "英国天文学"]},
})


def build_record(pdf: Path, project: Path | None, *, words: bool = True) -> dict[str, object]:
    info = extract_book(pdf, project)
    cjk = total_words = 0
    if words:
        cjk, total_words = count_words(pdf)
    project_id = project.name if project else re.sub(r"[^\w\u4e00-\u9fff]+", "_", pdf_stem(pdf))
    rec: dict[str, object] = {
        "schema": 1,
        "id": project_id,
        "title": info.get("title", ""),
        "subtitle": info.get("subtitle", ""),
        "original_title": info.get("original_title", ""),
        "authors": info.get("authors", []),
        "authors_zh": info.get("authors_zh", []),
        "author_role": info.get("author_role", "著") or "著",
        "translator": [TRANSLATOR],
        "language": "zh-CN",
        "original_language": "en" if info.get("original_title") else "",
        "publisher": "坟头草译",
        "source_publisher": info.get("source_publisher", ""),
        "source_year": info.get("source_year", ""),
        "source_edition": info.get("source_edition", ""),
        "source_isbn": info.get("source_isbn", []),
        "source_doi": info.get("source_doi", ""),
        "source_license": info.get("source_license", ""),
        "description": info.get("description", ""),
        "keywords": info.get("keywords", []),
        "pages": info.get("pages", 0),
        "cjk_chars": cjk,
        "word_count": total_words,
        "format": "A4 PDF",
        "edition_note": "中文全译本",
        "publication_date": info.get("compiled_at", ""),
        "compiled_at": info.get("compiled_at", ""),
        "pdf": str(pdf.relative_to(ROOT)).replace("\\", "/"),
    }
    rec.update(CURATED_FIXES.get(project_id, {}))
    return rec


# ---------------------------------------------------------------------------
# meta.json 读写 / 合并
# ---------------------------------------------------------------------------

def meta_path(project: Path) -> Path:
    return project / "meta.json"


def load_existing(project: Path | None, pdf: Path, project_map: dict[str, str]) -> dict[str, object] | None:
    if project and meta_path(project).exists():
        try:
            return json.loads(meta_path(project).read_text(encoding="utf-8"))
        except Exception:
            return None
    return None


def merge_meta(auto: dict[str, object], old: dict[str, object] | None) -> dict[str, object]:
    if not old:
        return auto
    out = dict(auto)
    for k, v in old.items():
        if k in ("pages", "word_count", "cjk_chars", "pdf", "compiled_at", "id", "schema"):
            continue
        # 人工写过的非空值优先
        if v not in (None, "", [], {}):
            out[k] = v
    # 保留用户的额外字段
    for k, v in old.items():
        if k not in out:
            out[k] = v
    return out


# ---------------------------------------------------------------------------
# PDF 元信息写入（DocInfo + XMP + /Lang）
# ---------------------------------------------------------------------------

def _join_authors(rec: dict[str, object]) -> str:
    authors = [str(x) for x in rec.get("authors", []) if str(x).strip()]
    role = rec.get("author_role") or ""
    if not authors:
        authors = [str(x) for x in rec.get("authors_zh", []) if str(x).strip()]
    s = ", ".join(authors)
    if s and role and role not in ("著",) and not s.endswith(role):
        s += f"（{role}）"
    tr = "、".join(str(x) for x in rec.get("translator", []) if str(x).strip())
    if tr:
        s = (s + "；" if s else "") + f"{tr} 译"
    return s


def _xml_escape(s: str) -> str:
    return html.escape(s or "", quote=True)


def build_xmp(rec: dict[str, object]) -> str:
    title = str(rec.get("title") or "")
    orig = str(rec.get("original_title") or "")
    authors = rec.get("authors") or []
    authors_zh = rec.get("authors_zh") or []
    translators = rec.get("translator") or []
    desc = str(rec.get("description") or "")
    kws = [str(x) for x in (rec.get("keywords") or []) if str(x).strip()]
    if orig:
        kws.append("原著：" + orig)
    if rec.get("source_publisher"):
        kws.append("原出版社：" + str(rec["source_publisher"]))
    if rec.get("source_year"):
        kws.append("原版年份：" + str(rec["source_year"]))
    creators = [str(x) for x in authors] + [str(x) for x in translators]
    if not creators and authors_zh:
        creators = [str(x) for x in authors_zh]
    creator_xml = "".join(
        f"<rdf:li>{_xml_escape(x)}</rdf:li>" for x in creators
    )
    title_xml = f'<rdf:Alt><rdf:li xml:lang="x-default">{_xml_escape(title)}</rdf:li></rdf:Alt>'
    desc_xml = f'<rdf:Alt><rdf:li xml:lang="x-default">{_xml_escape(desc)}</rdf:li></rdf:Alt>' if desc else ""
    kw_xml = (
        "<rdf:Bag>" + "".join(f"<rdf:li>{_xml_escape(x)}</rdf:li>" for x in kws) + "</rdf:Bag>"
        if kws else ""
    )
    lang_xml = "<rdf:Bag><rdf:li>zh-CN</rdf:li></rdf:Bag>"
    rights = str(rec.get("source_license") or "")
    now = dt.datetime.now().astimezone().strftime("%Y-%m-%dT%H:%M:%S%z")
    now = now[:-2] + ":" + now[-2:] if len(now) >= 5 else now
    desc_el = f"<dc:description>{desc_xml}</dc:description>" if desc else ""
    subj_el = f"<dc:subject>{kw_xml}</dc:subject>" if kw_xml else ""
    rights_el = (
        f'<dc:rights><rdf:Alt><rdf:li xml:lang="x-default">{_xml_escape(rights)}</rdf:li></rdf:Alt></dc:rights>'
        if rights else ""
    )
    pub = _xml_escape(str(rec.get("publisher") or "坟头草译"))
    kw_text = _xml_escape(", ".join(kws))
    xmp = f'''<?xpacket begin="\ufeff" id="W5M0MpCehiHzreSzNTczkc9d"?>
<x:xmpmeta xmlns:x="adobe:ns:meta/" x:xmptk="坟头草译 book_meta.py">
 <rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
  <rdf:Description rdf:about=""
    xmlns:dc="http://purl.org/dc/elements/1.1/"
    xmlns:xmp="http://ns.adobe.com/xap/1.0/"
    xmlns:pdf="http://ns.adobe.com/pdf/1.3/"
    xmlns:pdfaid="http://www.aiim.org/pdfa/ns/id/">
   <dc:title>{title_xml}</dc:title>
   <dc:creator><rdf:Seq>{creator_xml}</rdf:Seq></dc:creator>
   {desc_el}
   {subj_el}
   <dc:language>{lang_xml}</dc:language>
   <dc:publisher><rdf:Bag><rdf:li>{pub}</rdf:li></rdf:Bag></dc:publisher>
   {rights_el}
   <xmp:CreatorTool>Typst + book_meta.py</xmp:CreatorTool>
   <xmp:CreateDate>{now}</xmp:CreateDate>
   <pdf:Keywords>{kw_text}</pdf:Keywords>
  </rdf:Description>
 </rdf:RDF>
</x:xmpmeta>
<?xpacket end="w"?>'''
    return xmp


def apply_pdf_metadata(pdf: Path, rec: dict[str, object]) -> None:
    import pymupdf

    doc = pymupdf.open(pdf)
    title = str(rec.get("title") or "")
    author = _join_authors(rec)
    subject = str(rec.get("description") or "")
    if len(subject) > 800:
        subject = subject[:797] + "..."
    keywords = ", ".join(str(x) for x in rec.get("keywords", []) if str(x).strip())
    extra = []
    if rec.get("original_title"):
        extra.append("原书名：" + str(rec["original_title"]))
    if rec.get("source_isbn"):
        extra.append("原书ISBN：" + "、".join(rec["source_isbn"]))
    if rec.get("source_doi"):
        extra.append("DOI：" + str(rec["source_doi"]))
    if rec.get("source_year"):
        extra.append("原版年份：" + str(rec["source_year"]))
    kw_full = ", ".join([x for x in [keywords] if x] + extra)
    md = doc.metadata or {}
    new_md = {
        "title": title,
        "author": author,
        "subject": subject,
        "keywords": kw_full,
        "creator": md.get("creator") or "Typst",
        "producer": md.get("producer") or "Typst",
        "creationDate": md.get("creationDate") or "",
        "modDate": dt.datetime.now().astimezone().strftime("D:%Y%m%d%H%M%S%z"),
        "trapped": md.get("trapped") or "",
    }
    doc.set_metadata(new_md)
    try:
        doc.set_xml_metadata(build_xmp(rec))
    except Exception as exc:  # noqa: BLE001
        print(f"[warn] XMP failed {pdf.name}: {exc}", file=sys.stderr)
    try:
        cat = doc.pdf_catalog()
        doc.xref_set_key(cat, "Lang", "(zh-CN)")
    except Exception:
        pass
    # 仅追加元信息，不重排正文
    tmp = pdf.with_suffix(".meta_tmp.pdf")
    doc.save(tmp, incremental=False, garbage=0, deflate=False, clean=False)
    doc.close()
    if pdf.stat().st_size > 0 and tmp.exists():
        try:
            tmp.replace(pdf)
        except PermissionError:
            # Windows 上目标 PDF 可能被阅读器/其他进程打开，无法重命名覆盖；退回原地写回
            import time
            data = tmp.read_bytes()
            for attempt in range(5):
                try:
                    with open(pdf, "wb") as f:
                        f.write(data)
                    break
                except PermissionError:
                    if attempt == 4:
                        raise
                    time.sleep(0.5)
            tmp.unlink(missing_ok=True)


# ---------------------------------------------------------------------------
# 导出汇总
# ---------------------------------------------------------------------------

CSV_COLUMNS = [
    ("id", "项目ID"),
    ("title", "书名"),
    ("subtitle", "副标题"),
    ("original_title", "原书名"),
    ("authors", "作者"),
    ("authors_zh", "作者（中文名）"),
    ("author_role", "作者角色"),
    ("translator", "译者"),
    ("language", "语言"),
    ("publisher", "出版社/出品方"),
    ("source_publisher", "原出版社"),
    ("source_year", "原版年份"),
    ("source_edition", "原书版次"),
    ("source_isbn", "原书ISBN"),
    ("source_doi", "原书DOI"),
    ("source_license", "原书许可（参考）"),
    ("description", "内容简介"),
    ("keywords", "关键词/标签"),
    ("pages", "页数"),
    ("word_count", "字数（近似）"),
    ("format", "文件格式"),
    ("edition_note", "版本说明"),
    ("publication_date", "出版/制作日期"),
    ("pdf", "PDF 文件"),
]


def rec_list(rec: dict[str, object], key: str) -> str:
    v = rec.get(key)
    if isinstance(v, list):
        if key in ("authors", "authors_zh"):
            return "、".join(str(x) for x in v)
        if key == "source_isbn":
            return "；".join(str(x) for x in v)
        return "、".join(str(x) for x in v)
    return "" if v is None else str(v)


def export_all(records: dict[str, dict[str, object]]) -> None:
    META_OUT.mkdir(parents=True, exist_ok=True)
    ordered = dict(sorted(records.items(), key=lambda kv: str(kv[1].get("title") or kv[0])))
    (META_OUT / "books.json").write_text(
        json.dumps(ordered, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n"
    )
    with (META_OUT / "books.csv").open("w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow([label for _, label in CSV_COLUMNS])
        for rec in ordered.values():
            w.writerow([rec_list(rec, key) for key, _ in CSV_COLUMNS])
    # 每本书单独一份 JSON，便于直接给平台/脚本使用
    per = META_OUT / "books"
    per.mkdir(exist_ok=True)
    for key, rec in ordered.items():
        rid = str(rec.get("id") or key)
        (per / f"{rid}.json").write_text(
            json.dumps(rec, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n"
        )
    write_html(ordered)
    write_userscript(ordered)


def write_html(ordered: dict[str, dict[str, object]]) -> None:
    data = json.dumps(ordered, ensure_ascii=False)
    rows = []
    for rec in ordered.values():
        rid = html.escape(str(rec.get("id") or ""))
        title = html.escape(str(rec.get("title") or ""))
        authors = html.escape(rec_list(rec, "authors"))
        rows.append(
            f'<tr data-id="{rid}"><td>{title}</td><td>{authors}</td><td><button onclick="pick(\'{rid}\')">选择</button></td></tr>'
        )
    # 字段顺序 / 中文标签
    fields = [
        ("title", "书名"), ("subtitle", "副标题"), ("original_title", "原书名"),
        ("authors", "作者"), ("authors_zh", "作者（中文名）"), ("translator", "译者"),
        ("publisher", "出版社/出品方"), ("source_publisher", "原出版社"),
        ("source_year", "原版年份"), ("source_edition", "原书版次"),
        ("source_isbn", "原书ISBN"), ("source_doi", "原书DOI"),
        ("source_license", "原书许可"), ("keywords", "关键词/标签"),
        ("description", "内容简介"), ("pages", "页数"), ("word_count", "字数（近似）"),
        ("format", "文件格式"), ("edition_note", "版本说明"),
        ("publication_date", "出版/制作日期"), ("language", "语言"), ("pdf", "PDF 文件"),
    ]
    page = f'''<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8"><title>坟头草译 · 书籍元信息</title>
<style>
body{{font-family:system-ui,"Microsoft YaHei",sans-serif;margin:1.2rem;color:#222}}
input{{width:100%;box-sizing:border-box;padding:.5rem;margin-bottom:.6rem}}
table{{border-collapse:collapse;width:100%;font-size:.9rem}}
th,td{{border-bottom:1px solid #ddd;padding:.35rem;text-align:left}}
#panel{{position:sticky;top:0;background:#f7f7f7;border:1px solid #ddd;padding:.8rem;margin-bottom:1rem;max-height:42vh;overflow:auto}}
.f{{display:grid;grid-template-columns:9rem 1fr auto;gap:.35rem;align-items:start;margin:.25rem 0}}
.f label{{font-weight:600;color:#444;padding-top:.15rem}}
.f span{{white-space:pre-wrap;word-break:break-word;font-size:.9rem;background:#fff;border:1px solid #eee;padding:.2rem .35rem;min-height:1.2rem}}
.f button{{font-size:.75rem}}
textarea{{width:100%;height:5rem}}
</style></head><body>
<h1>坟头草译 · 书籍元信息</h1>
<p>选一本书，逐字段复制；上传平台时可直接从右侧复制。日常可用配套的 Tampermonkey 脚本自动识别表单标签并填充。</p>
<input id="q" placeholder="搜索书名 / 作者 / 项目 ID" oninput="filter()">
<div id="panel"></div>
<table><thead><tr><th>书名</th><th>作者</th><th></th></tr></thead><tbody id="tbody">{''.join(rows)}</tbody></table>
<script>
const BOOKS={data};
const FIELDS={json.dumps(fields, ensure_ascii=False)};
function val(rec,k){{const v=rec[k];if(Array.isArray(v))return v.join(k==='source_isbn'?'；':'、');return v==null?'':String(v);}}
function pick(id){{
  const rec=BOOKS[id]; if(!rec) return;
  let h='<h3>'+esc(rec.title||id)+' <small>'+esc(id)+'</small> <button onclick="copyAll(\\''+id+'\\')">复制全部字段</button></h3>';
  for(const [k,label] of FIELDS){{
    const v=val(rec,k);
    h+='<div class="f"><label>'+esc(label)+'</label><span id="f_'+k+'">'+esc(v)+'</span><button onclick="copyField(\\''+k+'\\')">复制</button></div>';
  }}
  document.getElementById('panel').innerHTML=h;
}}
function esc(s){{return String(s).replace(/[&<>]/g,c=>({{'&':'&amp;','<':'&lt;','>':'&gt;'}}[c]));}}
function cp(s){{return navigator.clipboard?navigator.clipboard.writeText(s):Promise.reject('no clipboard');}}
function copyField(k){{const t=document.getElementById('f_'+k).innerText;cp(t).then(()=>{{toast('已复制：'+k)}});}}
function copyAll(id){{const rec=BOOKS[id];let lines=[];for(const [k,label] of FIELDS){{const v=val(rec,k);if(v)lines.push(label+'：'+v);}}cp(lines.join('\\n')).then(()=>toast('已复制全部字段'));}}
function toast(s){{const d=document.createElement('div');d.textContent=s;d.style='position:fixed;right:1rem;bottom:1rem;background:#333;color:#fff;padding:.5rem .8rem;border-radius:.3rem';document.body.appendChild(d);setTimeout(()=>d.remove(),1800);}}
function filter(){{const q=document.getElementById('q').value.trim().toLowerCase();for(const tr of document.querySelectorAll('#tbody tr')){{const hay=(tr.innerText+' '+(tr.dataset.id||'')).toLowerCase();tr.style.display=hay.includes(q)?'':'none';}}}}
pick(Object.keys(BOOKS)[0]);
</script></body></html>'''
    (META_OUT / "books.html").write_text(page, encoding="utf-8", newline="\n")


def write_userscript(ordered: dict[str, dict[str, object]]) -> None:
    """Tampermonkey 自动填表脚本：在任意上传页选择书籍后按标签/placeholder/name 自动填充。"""
    data = json.dumps(ordered, ensure_ascii=False)
    js = f'''// ==UserScript==
// @name         坟头草译 · 上传元信息自动填充
// @namespace    https://github.com/m-rui001/Translate
// @version      1.2
// @description  在任意书籍上传页面选择一本已译书，自动填充书名/作者/译者/简介/ISBN 等元信息
// @match        *://*/*
// @grant        none
// ==/UserScript==
(function () {{
  'use strict';
  const BOOKS = {data};
  const REMOTE_DATA = 'https://raw.githubusercontent.com/m-rui001/Translate/main/out/metadata/books.json';
  const FIELD_ALIASES = {{
    title: ['书名','标题','图书名称','作品名称','title','book title'],
    subtitle: ['副标题','subtitle'],
    original_title: ['原书名','原作名','原著书名','original title'],
    authors: ['作者','著者','author','writer','creator'],
    authors_zh: ['作者中文名','中文作者'],
    translator: ['译者','翻译','translator'],
    publisher: ['出版社','出版方','出品方','publisher','imprint'],
    source_publisher: ['原出版社','原出版方','original publisher'],
    source_year: ['原版年份','原著年份','出版年份','publication year'],
    source_edition: ['原书版次','原著版次'],
    source_isbn: ['isbn','原书isbn','isbn号'],
    source_doi: ['doi'],
    description: ['简介','内容简介','作品简介','描述','摘要','description','summary','synopsis','blurb'],
    keywords: ['关键词','标签','tags','keywords','分类'],
    pages: ['页数','页码数','pages'],
    word_count: ['字数','word count'],
    language: ['语言','language'],
    publication_date: ['出版日期','出版时间','发布日期','publication date'],
    edition_note: ['版本说明','译本说明'],
  }};
  function norm(s){{return (s||'').replace(/[\\s：:\\*（）()【】\\[\\]]/g,'').toLowerCase();}}
  function val(rec,k){{const v=rec[k];if(Array.isArray(v))return v.join(k==='source_isbn'?'；':'、');return v==null?'':String(v);}}
  function fieldsFor(rec){{const o={{}};for(const k of Object.keys(FIELD_ALIASES))o[k]=val(rec,k);return o;}}
  function labelText(el){{
    const parts=[];
    if(el.id){{const l=document.querySelector('label[for="'+CSS.escape(el.id)+'"]');if(l)parts.push(l.innerText);}}
    const l=el.closest('label');if(l)parts.push(l.innerText);
    const lb=el.getAttribute('aria-label');if(lb)parts.push(lb);
    const p=el.getAttribute('placeholder');if(p)parts.push(p);
    const n=el.getAttribute('name');if(n)parts.push(n);
    return norm(parts.join(' '));
  }}
  function setValue(el,value){{
    if(!el||!value)return false;
    const tag=el.tagName.toLowerCase();
    if(tag==='select'){{
      const opt=[...el.options].find(o=>norm(o.textContent).includes(norm(value))||norm(o.value).includes(norm(value)));
      if(opt){{el.value=opt.value;el.dispatchEvent(new Event('change',{{bubbles:true}}));return true;}}
      return false;
    }}
    if(el.isContentEditable){{
      el.focus(); el.innerText=value;
      el.dispatchEvent(new InputEvent('input',{{bubbles:true,inputType:'insertText',data:value}}));
      el.dispatchEvent(new Event('change',{{bubbles:true}})); return true;
    }}
    const proto=tag==='textarea'?HTMLTextAreaElement.prototype:HTMLInputElement.prototype;
    const desc=Object.getOwnPropertyDescriptor(proto,'value');
    if(desc&&desc.set)desc.set.call(el,value); else el.value=value;
    el.dispatchEvent(new Event('input',{{bubbles:true}}));
    el.dispatchEvent(new Event('change',{{bubbles:true}}));
    el.dispatchEvent(new Event('blur',{{bubbles:true}}));
    return true;
  }}
  function fill(rec){{
    const vals=fieldsFor(rec);
    const controls=[...document.querySelectorAll('input:not([type=file]):not([type=hidden]):not([type=submit]):not([type=button]):not([type=checkbox]):not([type=radio]),textarea,[contenteditable="true"],select')];
    let filled=0, used={{}};
    for(const el of controls){{
      if(el.closest('#ftc-meta-panel')) continue;
      if(!el.offsetParent && el.getClientRects().length===0) continue;
      const lt=labelText(el); if(!lt) continue;
      let best=null, bestScore=0;
      for(const [k,aliases] of Object.entries(FIELD_ALIASES)){{
        if(used[k]) continue;
        for(const a of aliases){{
          const na=norm(a);
          if(!na) continue;
          if(lt===na){{if(3>bestScore){{best=k;bestScore=3;}}}}
          else if(lt.includes(na)&&na.length>=2){{const sc=na.length/Math.max(lt.length,1);if(sc>bestScore){{best=k;bestScore=sc;}}}}
        }}
      }}
      if(best && vals[best] && setValue(el,vals[best])){{used[best]=true;filled++;}}
    }}
    return filled;
  }}
  function panel(rec, onPick){{
    let box=document.getElementById('ftc-meta-panel');
    if(!box){{box=document.createElement('div');box.id='ftc-meta-panel';box.style='display:none;position:fixed;right:12px;bottom:48px;z-index:2147483647;background:#fff;border:1px solid #bbb;border-radius:8px;box-shadow:0 4px 16px rgba(0,0,0,.2);padding:10px;max-width:360px;max-height:70vh;overflow:auto;font:13px/1.5 system-ui,"Microsoft YaHei",sans-serif;';document.body.appendChild(box);}}
    box.innerHTML='<div style="font-weight:700;margin-bottom:6px;">坟头草译元信息</div>'
      +'<input id="ftc-meta-q" placeholder="搜索书名/作者" style="width:100%;box-sizing:border-box;padding:4px;margin-bottom:6px">'
      +'<div id="ftc-meta-list" style="max-height:22vh;overflow:auto;border:1px solid #eee;margin-bottom:6px;"></div>'
      +'<div id="ftc-meta-preview" style="font-size:12px;color:#555;margin-bottom:6px;"></div>'
      +'<button id="ftc-meta-fill" style="padding:4px 10px;">填充当前页面</button> '
      +'<button id="ftc-meta-close" style="padding:4px 10px;">关闭</button>';
    const list=box.querySelector('#ftc-meta-list');
    function renderList(q){{
      q=norm(q); list.innerHTML='';
      for(const id of Object.keys(BOOKS)){{
        const r=BOOKS[id]; const txt=norm((r.title||'')+' '+(r.authors||[]).join(' ')+' '+id);
        if(q && !txt.includes(q)) continue;
        const b=document.createElement('button'); b.textContent=r.title||id; b.style='display:block;width:100%;text-align:left;border:0;background:none;padding:3px 4px;cursor:pointer';
        b.onclick=()=>{{onPick(id);}}; list.appendChild(b);
      }}
    }}
    renderList('');
    box.querySelector('#ftc-meta-q').oninput=e=>renderList(e.target.value);
    box.querySelector('#ftc-meta-fill').onclick=()=>{{if(!rec){{alert('先选择一本书');return;}}const n=fill(rec);box.querySelector('#ftc-meta-preview').textContent='已填充 '+n+' 个字段。';}};
    return {{box, preview:box.querySelector('#ftc-meta-preview'), refresh(){{renderList(box.querySelector('#ftc-meta-q').value);}}, setRec(r){{rec=r;box.querySelector('#ftc-meta-preview').textContent=(r.title||'')+' / '+(r.authors||[]).join('、');}}}};
  }}
  let current=null;
  const p=panel(null,id=>{{current=BOOKS[id];p.setRec(current);}});
  p.box.querySelector('#ftc-meta-close').onclick=()=>{{p.box.style.display='none';}};
  const btn=document.createElement('button');
  btn.textContent='填充元信息';
  btn.style='position:fixed;right:12px;bottom:12px;z-index:2147483646;padding:6px 10px;background:#1f4e5f;color:#fff;border:0;border-radius:6px;cursor:pointer;';
  btn.onclick=()=>{{const open=p.box.style.display!=='none';p.box.style.display=open?'none':'block';if(!open)p.box.querySelector('#ftc-meta-q').focus();}};
  document.body.appendChild(btn);
  try{{fetch(REMOTE_DATA).then(r=>r.ok?r.json():null).then(o=>{{if(o){{Object.assign(BOOKS,o);p.refresh();}}}}).catch(()=>{{}});}}catch(e){{}}
}})();
'''
    (META_OUT / "book_meta_autofill.user.js").write_text(js, encoding="utf-8", newline="\n")


# ---------------------------------------------------------------------------
# 命令入口
# ---------------------------------------------------------------------------

def cmd_extract(args: argparse.Namespace) -> int:
    pmap = build_project_map()
    todo = real_pdfs()
    if args.pdfs:
        names = set(args.pdfs)
        todo = [p for p in todo if p.name in names or pdf_stem(p) in names or p.stem in names]
    elif args.projects:
        projs = set(args.projects)
        todo = [p for p in todo if pmap.get(p.name) in projs]
    records: dict[str, dict[str, object]] = {}
    missing = []
    for i, pdf in enumerate(todo, 1):
        project = project_for_pdf(pdf, pmap)
        old = load_existing(project, pdf, pmap)
        if old and not args.force:
            rec = dict(old)
            if project and not rec.get("id"):
                rec["id"] = project.name
            # 仅刷新体积/页数/路径等自动字段
            info = extract_book(pdf, project)
            rec["pages"] = info.get("pages", rec.get("pages", 0))
            rec["pdf"] = str(pdf.relative_to(ROOT)).replace("\\", "/")
            if not rec.get("word_count"):
                cjk, tot = count_words(pdf)
                rec["cjk_chars"], rec["word_count"] = cjk, tot
        else:
            rec = build_record(pdf, project)
        if project:
            meta_path(project).write_text(
                json.dumps(rec, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n"
            )
        else:
            missing.append(pdf.name)
        records[project.name if project else rec["id"]] = rec
        if args.verbose:
            print(f"[{i}/{len(todo)}] {pdf.name} -> {project.name if project else '?'} | {rec.get('title')} | {', '.join(rec.get('authors', []))}")
    if args.all:
        export_all(records)
    if missing:
        print("未映射到项目的 PDF:", "; ".join(missing), file=sys.stderr)
    return 0


def cmd_apply(args: argparse.Namespace) -> int:
    pmap = build_project_map()
    todo = real_pdfs()
    if args.pdfs:
        names = set(args.pdfs)
        todo = [p for p in todo if p.name in names or pdf_stem(p) in names or p.stem in names]
    elif args.projects:
        projs = set(args.projects)
        todo = [p for p in todo if pmap.get(p.name) in projs]
    records: dict[str, dict[str, object]] = {}
    for i, pdf in enumerate(todo, 1):
        project = project_for_pdf(pdf, pmap)
        rec = None
        if project and meta_path(project).exists():
            rec = json.loads(meta_path(project).read_text(encoding="utf-8"))
            if not rec.get("id"):
                rec["id"] = project.name
        if not rec:
            rec = build_record(pdf, project)
            if project:
                meta_path(project).write_text(
                    json.dumps(rec, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n"
                )
        rec["pdf"] = str(pdf.relative_to(ROOT)).replace("\\", "/")
        apply_pdf_metadata(pdf, rec)
        records[rec.get("id") or (project.name if project else pdf_stem(pdf))] = rec
        if args.verbose:
            print(f"[{i}/{len(todo)}] applied {pdf.name}: {rec.get('title')} / {_join_authors(rec)}")
    if args.all:
        # 汇总全部已有 meta.json，而不仅是本次子集
        all_recs: dict[str, dict[str, object]] = {}
        for p in sorted(PROJECTS.iterdir()):
            mp = p / "meta.json"
            if mp.exists():
                try:
                    r = json.loads(mp.read_text(encoding="utf-8"))
                    all_recs[r.get("id") or p.name] = r
                except Exception:
                    pass
        export_all(all_recs)
    return 0


def cmd_export(args: argparse.Namespace) -> int:
    all_recs: dict[str, dict[str, object]] = {}
    for p in sorted(PROJECTS.iterdir()):
        mp = p / "meta.json"
        if mp.exists():
            try:
                r = json.loads(mp.read_text(encoding="utf-8"))
                all_recs[r.get("id") or p.name] = r
            except Exception:
                pass
    export_all(all_recs)
    print(f"exported {len(all_recs)} books -> {META_OUT}")
    return 0


def cmd_sync(args: argparse.Namespace) -> int:
    rc = cmd_extract(args)
    if rc:
        return rc
    args.force = False
    return cmd_apply(args)


def cmd_report(args: argparse.Namespace) -> int:
    recs = []
    for p in sorted(PROJECTS.iterdir()):
        mp = p / "meta.json"
        if mp.exists():
            try:
                recs.append(json.loads(mp.read_text(encoding="utf-8")))
            except Exception:
                pass
    print(f"meta.json: {len(recs)} 本")
    fields = ["title", "original_title", "authors", "source_publisher", "source_year",
              "source_isbn", "source_doi", "description", "keywords"]
    for k in fields:
        empty = [r.get("id") for r in recs if not r.get(k)]
        print(f"  {k:18s} 有值 {len(recs)-len(empty):3d} / {len(recs)}" + (f"  缺: {', '.join(map(str, empty[:10]))}" if empty and args.verbose else ""))
    return 0


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    for name, fn in (("extract", cmd_extract), ("apply", cmd_apply), ("sync", cmd_sync)):
        p = sub.add_parser(name)
        p.add_argument("--all", action="store_true")
        p.add_argument("--force", action="store_true", help="覆盖已有 meta.json 的人工修改")
        p.add_argument("--verbose", "-v", action="store_true")
        p.add_argument("--pdf", dest="pdfs", nargs="*", help="按 PDF 文件名/标题筛选")
        p.add_argument("--project", dest="projects", nargs="*", help="按项目 ID 筛选")
        p.set_defaults(fn=fn)
    p = sub.add_parser("report")
    p.add_argument("--verbose", "-v", action="store_true")
    p.set_defaults(fn=cmd_report)
    p = sub.add_parser("export")
    p.set_defaults(fn=cmd_export)
    args = ap.parse_args()
    return args.fn(args)


if __name__ == "__main__":
    sys.exit(main())
