# -*- coding: utf-8 -*-
"""从已翻译的 token 与数学公式表组装《深度学习理论原理》Typst 章节源。

读取 work/typst/dltheory/translated/tok/*.tok 与 extracted/tok/*.math.json，
替换 @@Mxxxx@@ 数学占位符并写入 pipeline_typst/dltheory/chapters/*.typ；
同时把 raw/src/critical.bbl 转换为 Typst 参考文献 refs.typ。
"""
from __future__ import annotations

import json
import re
import shutil
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SRC = ROOT / "work" / "typst" / "dltheory"
TOK_DIR = SRC / "translated" / "tok"
MATH_DIR = SRC / "extracted" / "tok"
IMG_SRC = SRC / "extracted" / "images"
CHAPTERS = HERE / "chapters"
IMAGES = HERE / "images"

ORDER = [
    ("dirac", "preface.typ"),
    ("0_global", "ch00.typ"),
    ("1_global", "ch01.typ"),
    ("2_global", "ch02.typ"),
    ("3_global", "ch03.typ"),
    ("4_global", "ch04.typ"),
    ("5_global", "ch05.typ"),
    ("6_global", "ch06.typ"),
    ("7_global", "ch07.typ"),
    ("8_global", "ch08.typ"),
    ("9_global", "ch09.typ"),
    ("10_global", "ch10.typ"),
    ("11_global", "ch11.typ"),
    ("infinity_global", "chInfinity.typ"),
    ("epsilon_global", "chEpsilon.typ"),
    ("A_global", "appA.typ"),
    ("B_global", "appB.typ"),
]

# 重复标签（原书跨章复用同一标签名）按所在文件加后缀，避免 Typst 报重复。
DUP_RELABEL = {
    "10_global": {
        "scale-invariant-universality-class": "scale-invariant-universality-class-10",
    },
    "infinity_global": {
        "scale-invariant-universality-class": "scale-invariant-universality-class-infinity",
        "kstar0-universality-class": "kstar0-universality-class-infinity",
    },
    "B_global": {
        "scale-invariant-universality-class": "scale-invariant-universality-class-B",
        "kstar0-universality-class": "kstar0-universality-class-B",
    },
}

# 原标签后紧跟 ASCII 冒号或笔误标签名，会使 Typst 把标点并入引用名。
TEXT_FIXES = {
    "A_global": [
        ("@eq:k-star-equals-zero-normalized-four-point-scaling-law:",
         "@eq:k-star-equals-zero-normalized-four-point-scaling-law："),
    ],
    "B_global": [
        ("@eq:Banks-Zaks-almost-reprint:", "@eq:Banks-Zaks-almost-reprint："),
    ],
    "epsilon_global": [
        ("@eq:grand-probelm-1:", "@eq:grand-probelm-1-reprint："),
        ("@eq:grand-probelm-2:", "@eq:grand-probelm-2-reprint："),
        ("@eq:grand-probelm-3:", "@eq:grand-probelm-3-reprint："),
    ],
}


GLOBAL_FIXES = [
    # 第 5 章标题上原本同时挂了两个标签，统一为一个（两处引用指向同一章）。
    ("@ch:signalprop", "@ch:eft-mlp"),
    ("<ch:signalprop>\n", ""),
    # 行内误把章节引用包进了数学定界符。
    ("$@ch:deep-linear-eft$", "@ch:deep-linear-eft"),
]


CN_PUNCT_FILES = {"A_global", "B_global", "epsilon_global"}


def normalize_cn_punct(text: str) -> str:
    """把附录 A/B 与尾声译文中夹在中文里的半角标点统一为全角。"""
    prev = r"(?<=[\u4e00-\u9fff\]\)）@])"
    nxt = r"(?=[\u4e00-\u9fff@#\[])"
    text = re.sub(prev + r"," + nxt, "，", text)
    text = re.sub(prev + r";" + nxt, "；", text)
    text = re.sub(prev + r":" + nxt, "：", text)
    text = re.sub(r"(?<=[\u4e00-\u9fff])\?", "？", text)
    text = re.sub(r"(?<=[\u4e00-\u9fff])!", "！", text)
    # 引用标签后的半角逗号/分号
    text = re.sub(r"(@[A-Za-z][A-Za-z0-9_:.\-]*),(?=[\u4e00-\u9fff@#\[])", r"\1，", text)
    text = re.sub(r"(@[A-Za-z][A-Za-z0-9_:.\-]*);(?=[\u4e00-\u9fff@#\[])", r"\1；", text)
    return text


def assemble_chapters() -> None:
    CHAPTERS.mkdir(parents=True, exist_ok=True)
    for base, out_name in ORDER:
        text = (TOK_DIR / f"{base}.tok").read_text(encoding="utf-8")
        for old, new in GLOBAL_FIXES:
            text = text.replace(old, new)
        if base in CN_PUNCT_FILES:
            text = normalize_cn_punct(text)
        math_path = MATH_DIR / f"{base}.math.json"
        math = json.loads(math_path.read_text(encoding="utf-8")) if math_path.exists() else []

        def repl(m: re.Match[str]) -> str:
            idx = int(m.group(1)) - 1
            if idx < 0 or idx >= len(math):
                raise IndexError(f"{base}: 数学占位符 {m.group(0)} 超出公式表范围")
            return math[idx]

        text = re.sub(r"@@M(\d+)@@", repl, text)

        for old, new in TEXT_FIXES.get(base, []):
            if old not in text:
                raise ValueError(f"{base}: 未找到待修正文本 {old!r}")
            text = text.replace(old, new)

        for old, new in DUP_RELABEL.get(base, {}).items():
            text = text.replace(f"<{old}>", f"<{new}>")

        # 图引用前的中文“图”由 Typst figure supplement 自动生成，去掉重复的“图”。
        text = re.sub(r"图(?:~|\s)*@fig:", "@fig:", text)

        (CHAPTERS / out_name).write_text(text.rstrip() + "\n", encoding="utf-8")
        print(f"assembled {out_name}: {len(text)} chars, {len(math)} math")


# ---------------- 参考文献 critical.bbl -> refs.typ ----------------

ACCENTS = {"'": "\u0301", '"': "\u0308", "`": "\u0300", "^": "\u0302", "~": "\u0303"}


def _match_brace(s: str, start: int) -> int:
    """返回从 s[start] == '{' 开始的配对右括号位置。"""
    depth = 0
    i = start
    while i < len(s):
        if s[i] == "{" and (i == 0 or s[i - 1] != "\\"):
            depth += 1
        elif s[i] == "}" and (i == 0 or s[i - 1] != "\\"):
            depth -= 1
            if depth == 0:
                return i
        i += 1
    raise ValueError("unbalanced braces")


def _read_arg(s: str, i: int) -> tuple[str, int]:
    while i < len(s) and s[i].isspace():
        i += 1
    if i < len(s) and s[i] == "{":
        j = _match_brace(s, i)
        return s[i + 1:j], j + 1
    return s[i], i + 1


def latex_to_typst(s: str) -> str:
    """把 .bbl 中的简单 LaTeX 文献条目转换成 Typst 标记。"""
    s = re.sub(r"\s+", " ", s).strip()

    # 重音字母，如 B{\'e}lisle、M{\"u}nchen
    def accent_repl(m: re.Match[str]) -> str:
        return m.group(2) + ACCENTS[m.group(1)]
    s = re.sub(r"\{\\(['\"`^~])([A-Za-z])\}", accent_repl, s)
    s = re.sub(r"\\(['\"`^~])([A-Za-z])", accent_repl, s)

    out: list[str] = []
    i = 0
    while i < len(s):
        c = s[i]
        if c == "\\":
            # 命令名
            j = i + 1
            if j < len(s) and not s[j].isalpha():
                cmd = s[j]
                j += 1
                if cmd == "&":
                    out.append("&")
                elif cmd in ACCENTS:
                    arg, j = _read_arg(s, j)
                    out.append(arg + ACCENTS[cmd])
                else:
                    out.append(cmd)
                i = j
                continue
            k = j
            while k < len(s) and s[k].isalpha():
                k += 1
            cmd = s[j:k]
            if cmd in ("textbf", "bfseries", "emph", "em", "textit", "ttfamily"):
                arg, k = _read_arg(s, k)
                inner = latex_to_typst(arg)
                if cmd in ("textbf", "bfseries"):
                    out.append(f"#strong[{inner}]")
                elif cmd in ("emph", "em", "textit"):
                    out.append(f"#emph[{inner}]")
                else:
                    out.append(inner)
                i = k
                continue
            if cmd in ("href", "url"):
                if cmd == "href":
                    url, k = _read_arg(s, k)
                    text, k = _read_arg(s, k)
                    inner = latex_to_typst(text)
                    url = url.replace('"', '\\"')
                    out.append(f'#link("{url}")[{inner}]')
                else:
                    url, k = _read_arg(s, k)
                    url = url.replace('"', '\\"')
                    out.append(f'#link("{url}")[{url}]')
                i = k
                continue
            if cmd == "newblock":
                out.append(" ")
                i = k
                continue
            if cmd in ("textquoteright", "textquotesingle"):
                out.append("’")
                i = k
                continue
            # 未知命令：丢弃命令名，保留后续内容
            out.append("")
            i = k
            continue
        if c == "{":
            # 处理 {\em ...} / {\bfseries ...} / {\ttfamily ...} 形式
            m = re.match(r"\{\\(emph|em|bfseries|ttfamily|textit)\b\s*", s[i:])
            if m:
                inner_start = i + m.end()
                # 找外层配对括号
                end = _match_brace(s, i)
                inner = latex_to_typst(s[inner_start:end])
                cmd = m.group(1)
                if cmd in ("bfseries",):
                    out.append(f"#strong[{inner}]")
                elif cmd in ("ttfamily",):
                    out.append(inner)
                else:
                    out.append(f"#emph[{inner}]")
                i = end + 1
                continue
            # 普通分组括号直接去掉
            i += 1
            continue
        if c == "}":
            i += 1
            continue
        if c == "~":
            out.append(" ")
            i += 1
            continue
        if c == "`":
            if i + 1 < len(s) and s[i + 1] == "`":
                out.append("“")
                i += 2
            else:
                out.append("‘")
                i += 1
            continue
        if c == "'" and i + 1 < len(s) and s[i + 1] == "'":
            out.append("”")
            i += 2
            continue
        if c == "-" and i + 1 < len(s) and s[i + 1] == "-":
            if i + 2 < len(s) and s[i + 2] == "-":
                out.append("—")
                i += 3
            else:
                out.append("–")
                i += 2
            continue
        if c == "$":
            # 保留行内数学
            j = s.find("$", i + 1)
            if j == -1:
                out.append("\\$")
                i += 1
            else:
                out.append(s[i:j + 1])
                i = j + 1
            continue
        if c in "#*_@<>[]":
            out.append("\\" + c)
            i += 1
            continue
        out.append(c)
        i += 1
    return re.sub(r"\s+", " ", "".join(out)).strip()


def assemble_refs() -> None:
    bbl = (SRC / "raw" / "src" / "critical.bbl").read_text(encoding="utf-8")
    body = bbl.split("\\begin{mcitethebibliography}", 1)[1]
    body = body.split("\\end{mcitethebibliography}", 1)[0]
    parts = re.split(r"\\bibitem\{[^}]*\}", body)[1:]
    entries = [latex_to_typst(p) for p in parts]
    lines = [
        "// 自动生成自 work/typst/dltheory/raw/src/critical.bbl（由 assemble.py 转换）",
        "",
        "= 参考文献",
        "",
        "#set par(first-line-indent: 0em, justify: false, hanging-indent: 1.7em, spacing: 0.75em, leading: 0.62em)",
        "#set text(size: 9.3pt)",
        "",
    ]
    for i, entry in enumerate(entries, 1):
        lines.append(f"#par(hanging-indent: 1.7em)[\\[{i}\\] {entry}]")
        lines.append("")
    (HERE / "refs.typ").write_text("\n".join(lines), encoding="utf-8")
    print(f"assembled refs.typ: {len(entries)} entries")


def copy_images() -> None:
    IMAGES.mkdir(parents=True, exist_ok=True)
    for p in IMG_SRC.glob("*"):
        if p.is_file():
            dst = IMAGES / p.name
            if not dst.exists() or dst.stat().st_size != p.stat().st_size:
                shutil.copy2(p, dst)
    print("images ready:", len(list(IMAGES.glob('*'))))


if __name__ == "__main__":
    assemble_chapters()
    assemble_refs()
    copy_images()
