# -*- coding: utf-8 -*-
"""将中文译文、公式、插图与结构组装为 Typst 书稿（main.typ / chNN.typ）。"""
import os, re, json, glob, subprocess, tempfile, sys, math
from collections import OrderedDict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
PREPARED = os.path.join(ROOT, "work", "typst", "underactuated", "prepared")
UNITS = os.path.join(ROOT, "work", "typst", "underactuated", "units")
CHUNKS = os.path.join(ROOT, "work", "typst", "underactuated", "chunks")
TRANS = os.path.join(ROOT, "work", "typst", "underactuated", "translated")
OUTDIR = os.path.join(ROOT, "pipeline_typst", "underactuated")
SCRATCH = os.path.join(ROOT, "work", "typst", "underactuated", "scratch")
os.makedirs(SCRATCH, exist_ok=True)

CHAPTERS = [
    ("intro", "1", "ch01", "第 1 章 全驱动与欠驱动系统"),
    ("pend", "2", "ch02", "第 2 章 单摆"),
    ("acrobot", "3", "ch03", "第 3 章 体操机器人、小车-摆与四旋翼"),
    ("simple_legs", "4", "ch04", "第 4 章 行走与奔跑的简单模型"),
    ("humanoids", "5", "ch05", "第 5 章 高关节数足式机器人"),
    ("stochastic", "6", "ch06", "第 6 章 随机模型系统"),
    ("dp", "7", "ch07", "第 7 章 动态规划"),
    ("lqr", "8", "ch08", "第 8 章 线性二次型调节器"),
    ("lyapunov", "9", "ch09", "第 9 章 李雅普诺夫分析"),
    ("trajopt", "10", "ch10", "第 10 章 轨迹优化"),
    ("policy_search", "11", "ch11", "第 11 章 策略搜索"),
    ("planning", "12", "ch12", "第 12 章 基于采样的运动规划"),
    ("robust", "13", "ch13", "第 13 章 鲁棒与随机控制"),
    ("feedback_motion_planning", "14", "ch14", "第 14 章 反馈运动规划"),
    ("output_feedback", "15", "ch15", "第 15 章 输出反馈（从像素到力矩）"),
    ("limit_cycles", "16", "ch16", "第 16 章 极限环算法"),
    ("contact", "17", "ch17", "第 17 章 经由接触的规划与控制"),
    ("sysid", "18", "ch18", "第 18 章 系统辨识"),
    ("state_estimation", "19", "ch19", "第 19 章 状态估计"),
    ("rl_policy_search", "20", "ch20", "第 20 章 无模型策略搜索"),
    ("imitation", "21", "ch21", "第 21 章 模仿学习"),
    ("drake", "A", "appA", "附录 A Drake"),
    ("multibody", "B", "appB", "附录 B 多体动力学"),
    ("optimization", "C", "appC", "附录 C 优化与数学规划"),
    ("playbook", "D", "appD", "附录 D 优化手册"),
    ("misc", "E", "appE", "附录 E 其他内容"),
]


# ---------------- LaTeX 宏展开与规整 ----------------

B_MACROS = {
    "alpha": r"\boldsymbol{\alpha}", "beta": r"\boldsymbol{\beta}",
    "lambda": r"\boldsymbol{\lambda}", "tau": r"\boldsymbol{\tau}",
    "phi": r"\boldsymbol{\phi}", "Phi": r"\boldsymbol{\Phi}",
    "pi": r"\boldsymbol{\pi}", "psi": r"\boldsymbol{\psi}",
    "Psi": r"\boldsymbol{\Psi}",
}

MATH_MACROS = {
    "Re": r"\mathbb{R}",
    "subjto": r"\text{subject to}",
    "find": r"\operatorname{find}",
    "minimize": r"\operatorname{minimize}",
    "maximize": r"\operatorname{maximize}",
    "argmax": r"\operatorname{argmax}",
    "argmin": r"\operatorname{argmin}",
    "atantwo": r"\operatorname{atan2}",
    "sgn": r"\operatorname{sgn}",
    "trace": r"\operatorname{tr}",
    "tr": r"\operatorname{tr}",
    "rank": r"\operatorname{rank}",
    "sos": r"\text{ is SOS}",
    "cal": r"\mathcal",
    "avg": None,
    "pd": None,
}


def is_noise_row(r):
    l = (r.get("latex", "") or "").strip()
    if l.startswith("%"):
        return True
    return l in ("", ",", ".", ";", ":", "，", "。")


def read_group(s, i):
    """从 s[i] == '{' 开始读取平衡花括号分组，返回 (内容, 下一位置)。"""
    assert s[i] == "{"
    depth = 0
    j = i
    while j < len(s):
        if s[j] == "\\" and j + 1 < len(s):
            j += 2
            continue
        if s[j] == "{":
            depth += 1
        elif s[j] == "}":
            depth -= 1
            if depth == 0:
                return s[i + 1:j], j + 1
        j += 1
    return s[i + 1:], len(s)


def expand_math(s):
    s = s.strip()
    if not s:
        return s
    # 去除 label / notag
    s = re.sub(r"\\label\{[^}]*\}", "", s)
    s = re.sub(r"\\(notag|nonumber)\b", "", s)
    # \tag{a} -> \qquad\text{(a)}
    s = re.sub(r"\\tag\{([^{}]*)\}", lambda m: r"\qquad\text{(" + m.group(1) + ")}", s)
    # \middle| -> \mid
    s = s.replace(r"\middle|", r"\mid ")
    s = re.sub(r"(?<!\\)%.*", "", s)
    s = re.sub(r"\\(?:Big|big|Bigg|bigg)[lr]?\s*\{?\|\}?", r"\\mid ", s)

    # 递归展开 \pd{a}{b} 与 \avg{a}
    for _ in range(30):
        m = re.search(r"\\pd(?![A-Za-z])", s)
        if not m:
            break
        i = m.end()
        while i < len(s) and s[i].isspace():
            i += 1
        if i >= len(s):
            break
        if s[i] == "{":
            a, i = read_group(s, i)
        else:
            j = _tex_atom(s, i)
            if j <= i:
                break
            a, i = s[i:j], j
        while i < len(s) and s[i].isspace():
            i += 1
        if i >= len(s):
            break
        if s[i] == "{":
            b, i = read_group(s, i)
        else:
            b = s[i]; i += 1
        s = s[:m.start()] + r"\frac{\partial " + a + r"}{\partial " + b + "}" + s[i:]
    for _ in range(20):
        m = re.search(r"\\avg(?![A-Za-z])", s)
        if not m:
            break
        i = m.end()
        while i < len(s) and s[i].isspace():
            i += 1
        if i >= len(s) or s[i] != "{":
            break
        a, i = read_group(s, i)
        s = s[:m.start()] + r"E\left[ " + a + r" \right]" + s[i:]
    # \bX 宏
    def b_repl(m):
        name = m.group(1)
        if name in B_MACROS:
            return B_MACROS[name]
        if name[0] == "b" and name[1:] in B_MACROS:
            return B_MACROS[name[1:]]
        # name 形如 "bx"
        if len(name) == 2 and name[0] == "b" and name[1].isalpha():
            return r"\mathbf{" + name[1] + "}"
        return m.group(0)
    # 只匹配 book.js 中定义过的 b 宏集合
    b_names = ["alpha", "beta", "lambda", "tau", "phi", "Phi", "pi", "psi", "Psi",
               "c", "g", "h", "p", "q", "v", "x", "y", "u", "w", "z",
               "A", "B", "C", "D", "H", "I", "J", "K", "M", "Q", "R", "T"]
    b_pattern = r"\\(b(?:" + "|".join(sorted(b_names + list(B_MACROS.keys()), key=len, reverse=True)) + r"))(?![A-Za-z])"
    s = re.sub(b_pattern, b_repl, s)
    # 其他宏
    keys = sorted([k for k, v in MATH_MACROS.items() if v is not None], key=len, reverse=True)
    pat = re.compile(r"\\(" + "|".join(keys) + r")(?![A-Za-z])")
    s = pat.sub(lambda m: MATH_MACROS[m.group(1)], s)
    # TeX 字体切换
    s = re.sub(r"\\bf(?![A-Za-z])", r"\\mathbf", s)
    s = re.sub(r"\\rm(?![A-Za-z])", r"\\mathrm", s)
    s = re.sub(r"\\it(?![A-Za-z])", r"\\mathit", s)
    # 其他清理
    s = s.replace(r"\nonumber", "").replace(r"\notag", "")
    s = normalize_tex(s)
    return s


_TEX_ONE_ARG = {
    "ddot", "dot", "hat", "bar", "tilde", "vec", "check", "breve", "acute", "grave",
    "widehat", "widetilde", "overline", "underline", "sqrt", "boxed", "phantom",
    "mathbf", "mathrm", "mathit", "mathcal", "mathbb", "mathfrak", "mathsf", "mathtt",
    "boldsymbol", "text", "textrm", "textit", "textbf", "mbox", "operatorname",
    "underbrace", "overbrace", "operatorname*",
}
_TEX_TWO_ARG = {"frac", "dfrac", "tfrac", "binom", "overset", "underset", "stackrel"}


def _tex_atom(s, i):
    """返回从 s[i] 开始的一个 TeX 参数原子结束位置。"""
    n = len(s)
    while i < n and s[i].isspace():
        i += 1
    if i >= n:
        return i
    if s[i] == "{":
        _, j = read_group(s, i)
        return j
    m = re.match(r"\\[A-Za-z]+\*?", s[i:])
    if m:
        j = i + m.end()
        name = m.group(0)[1:].rstrip("*")
        if name in _TEX_ONE_ARG or name in _TEX_TWO_ARG:
            nargs = 1 if name in _TEX_ONE_ARG else 2
            k = j
            for _arg in range(nargs):
                while k < n and s[k].isspace():
                    k += 1
                if k < n and s[k] == "{":
                    _, k = read_group(s, k)
                else:
                    k2 = _tex_atom(s, k)
                    if k2 <= k:
                        break
                    k = k2
            j = k
        return j
    return i + 1


def normalize_tex(s):
    """把 TeX 规范成 pandoc/texmath 能解析的形式（补全无花括号参数等）。"""
    if not s:
        return s
    s = s.replace(r"\left[", "[").replace(r"\right]", "]")
    s = s.replace(r"\left(", "(").replace(r"\right)", ")")
    s = s.replace(r"\left\{", r"\{").replace(r"\right\}", r"\}")
    # \textrm{rank} 等交给 \text / \operatorname
    s = s.replace(r"\textrm{rank}", r"\operatorname{rank}")
    s = re.sub(r"\\(?:dfrac|tfrac)(?![A-Za-z])", r"\\frac", s)
    s = re.sub(r"\\mbox\{([^{}]*)\}", r"\\text{\1}", s)
    # 迭代补全命令参数
    cmd_re = re.compile(r"\\([A-Za-z]+)(?![A-Za-z])")
    for _ in range(60):
        changed = False
        out = []
        pos = 0
        for m in cmd_re.finditer(s):
            if m.start() < pos:
                continue
            name = m.group(1)
            if name not in _TEX_ONE_ARG and name not in _TEX_TWO_ARG:
                continue
            i = m.end()
            j = i
            while j < len(s) and s[j].isspace():
                j += 1
            if j >= len(s) or s[j] == "{":
                continue
            if s[j] == "}" or s[j] in "^_&,":
                continue
            # 无花括号参数：逐个包裹
            args = 1 if name in _TEX_ONE_ARG else 2
            k = j
            parts = []
            ok = True
            for _a in range(args):
                k2 = _tex_atom(s, k)
                if k2 <= k:
                    ok = False
                    break
                parts.append(s[k:k2])
                k = k2
                while k < len(s) and s[k].isspace():
                    k += 1
            if not ok:
                continue
            out.append(s[pos:j])
            out.append("".join("{" + p.strip() + "}" for p in parts))
            pos = k
            changed = True
        if not changed:
            break
        out.append(s[pos:])
        s = "".join(out)
    # 清理空的 aligned 行（aligned 末尾多余的 \\）
    s = re.sub(r"\\\\(?:\s|~)*\\end\{aligned\}", r" \\end{aligned}", s)
    # 环境外的 \\ 与 &：有换行则包成 aligned，否则去掉顶层 &
    if "&" in s or "\\\\" in s:
        top_amp = top_bks = False
        i = 0
        env = 0
        n = len(s)
        while i < n:
            if s.startswith(r"\begin{", i):
                env += 1
                j = s.find("}", i)
                i = j + 1 if j != -1 else i + 7
                continue
            if s.startswith(r"\end{", i):
                env = max(0, env - 1)
                j = s.find("}", i)
                i = j + 1 if j != -1 else i + 5
                continue
            if env == 0:
                if s[i] == "&":
                    top_amp = True
                elif s.startswith("\\\\", i):
                    top_bks = True
                    i += 2
                    continue
            i += 1
        if top_bks:
            s = r"\begin{aligned} " + s + r" \end{aligned}"
        elif top_amp:
            out = []
            i = 0
            env = 0
            while i < n:
                if s.startswith(r"\begin{", i):
                    env += 1
                    j = s.find("}", i)
                    j = j + 1 if j != -1 else i + 7
                    out.append(s[i:j]); i = j; continue
                if s.startswith(r"\end{", i):
                    env = max(0, env - 1)
                    j = s.find("}", i)
                    j = j + 1 if j != -1 else i + 5
                    out.append(s[i:j]); i = j; continue
                if s[i] == "&" and env == 0:
                    out.append(" ")
                    i += 1; continue
                out.append(s[i]); i += 1
            s = "".join(out)
    # 无法被 texmath 识别的零宽间距
    s = s.replace(r"\!", "")
    return s


def split_math_segments(text):
    """把文本按数学/非数学段切分，返回 [(is_math, content)]。"""
    out = []
    pos = 0
    pat = re.compile(
        r"\$\$.*?\$\$|\\\[.*?\\\]|\\begin\{(?:equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}.*?\\end\{(?:equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}"
        r"|(?<!\$)\$(?!\$).*?(?<!\$)\$(?!\$)|\\\(.*?\\\)",
        re.S,
    )
    for m in pat.finditer(text):
        if m.start() > pos:
            out.append((False, text[pos:m.start()]))
        out.append((True, m.group(0)))
        pos = m.end()
    if pos < len(text):
        out.append((False, text[pos:]))
    # 合并连续同类
    merged = []
    for k, v in out:
        if merged and merged[-1][0] == k:
            merged[-1] = (k, merged[-1][1] + v)
        else:
            merged.append((k, v))
    return merged


def process_markdown_math(md):
    """展开文本内所有 LaTeX 数学宏，并规整数学定界符；处理正文中的 \\emph 等。"""
    segs = split_math_segments(md)
    out = []
    for is_math, s in segs:
        if not is_math:
            s = re.sub(r"\\emph\{([^{}]*)\}", r"*\1*", s)
            s = re.sub(r"\\textbf\{([^{}]*)\}", r"**\1**", s)
            s = re.sub(r"\\textrm\{([^{}]*)\}", r"\1", s)
            out.append(s)
            continue
        # 数学段
        if s.startswith("$$") and s.endswith("$$"):
            inner = expand_math(s[2:-2])
            out.append("$$ " + inner + " $$")
        elif s.startswith(r"\[") and s.endswith(r"\]"):
            inner = expand_math(s[2:-2])
            out.append("$$ " + inner + " $$")
        elif s.startswith(r"\(") and s.endswith(r"\)"):
            inner = expand_math(s[2:-2])
            out.append("$" + inner + "$")
        elif s.startswith("$") and s.endswith("$"):
            inner = expand_math(s[1:-1])
            out.append("$" + inner + "$")
        elif s.startswith(r"\begin{"):
            inner = expand_math(s)
            out.append("$$ " + inner + " $$")
        else:
            out.append(expand_math(s))
    return "".join(out)


# ---------------- 译文载入与 token 还原 ----------------

def load_translations(cid):
    trans = {}
    plan_path = os.path.join(CHUNKS, cid + ".json")
    if not os.path.exists(plan_path):
        return trans
    plan = json.load(open(plan_path, encoding="utf-8"))
    for i in range(len(plan)):
        p = os.path.join(TRANS, f"{cid}_{i:03d}.json")
        if os.path.exists(p):
            try:
                d = json.load(open(p, encoding="utf-8"))
                trans.update(d)
            except Exception:
                pass
    return trans


def parse_img_token(val):
    """从 ![]({{W:70%}}path) 或 ![](path) 解析路径与宽度。"""
    m = re.match(r"!\[[^\]]*\]\((.*)\)", val.strip())
    url = m.group(1) if m else val
    width = "55%"
    wm = re.match(r"\{\{W:([^}]+)\}\}(.*)", url, re.S)
    if wm:
        width, url = wm.group(1), wm.group(2)
    return url, width


class Ctx:
    def __init__(self, cid, chapnum):
        self.cid = cid
        self.chapnum = chapnum
        self.img_counter = 0
        self.images = {}  # marker -> (path,width)
        self.missing_units = []
        self.fig_counter = 0
        self.ex_counter = 0

    def restore_tokens(self, text, tokens):
        # 先处理图片 token -> 占位文本标记，避免 pandoc 生成无宽度图片
        def repl(m):
            tok = m.group(0)
            if tok not in tokens:
                return tok
            val = tokens[tok]
            kind = tok[1]
            if kind == "I":
                path, width = parse_img_token(val)
                marker = f"ZQIMG{self.img_counter:04d}ZQ"
                self.img_counter += 1
                self.images[marker] = (path, width)
                return marker
            if kind == "M":
                # 统一数学定界符并展开宏
                if val.startswith("$$") and val.endswith("$$"):
                    return "$$ " + expand_math(val[2:-2]) + " $$"
                if val.startswith(r"\[") and val.endswith(r"\]"):
                    return "$$ " + expand_math(val[2:-2]) + " $$"
                if val.startswith(r"\(") and val.endswith(r"\)"):
                    return "$" + expand_math(val[2:-2]) + "$"
                if val.startswith("$") and val.endswith("$"):
                    return "$" + expand_math(val[1:-1]) + "$"
                if val.startswith(r"\begin{"):
                    return "$$ " + expand_math(val) + " $$"
                return val
            return val
        s = re.sub(r"⟦([A-Z])(\d+)⟧", repl, text)
        # 清理可能遗漏的文本命令
        s = process_markdown_math(s)
        return s


def pandoc_convert(items):
    """items: list of (key, md). 返回 {key: typst_text}. 使用 pandoc 批量转换。"""
    if not items:
        return {}
    result = {}
    # 分批避免命令行/内存过大
    B = 400
    for start in range(0, len(items), B):
        batch = items[start:start + B]
        doc = []
        for idx, (key, md) in enumerate(batch):
            doc.append(f"KEYMARK{idx:04d}END\n\n{md}\n")
        md_path = os.path.join(SCRATCH, "pandoc_in.md")
        out_path = os.path.join(SCRATCH, "pandoc_out.typ")
        open(md_path, "w", encoding="utf-8").write("\n".join(doc))
        cmd = ["pandoc", md_path, "-f", "markdown-raw_html", "-t", "typst", "--wrap=none", "-o", out_path]
        r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
        if r.returncode != 0:
            print("PANDOC ERR", r.stderr[:1000])
        out = open(out_path, encoding="utf-8").read()
        # 按 marker 切分
        parts = re.split(r"KEYMARK(\d{4})END", out)
        # parts[0] 前导文本；之后交替编号/内容
        got = {}
        for i in range(1, len(parts) - 1, 2):
            if i + 1 < len(parts):
                got[int(parts[i])] = parts[i + 1].strip()
        for idx, (key, md) in enumerate(batch):
            result[key] = got.get(idx, "")
    return result


# ---------------- 结构渲染 ----------------

def typst_escape_text(s):
    # 用于参考文献等纯文本
    s = s.replace("\\", "\\\\").replace("#", "\\#").replace("*", "\\*").replace("_", "\\_")
    s = s.replace("$", "\\$").replace("@", "\\@").replace("<", "\\<").replace(">", "\\>")
    s = s.replace("`", "\\`").replace("[", "\\[").replace("]", "\\]")
    return s


_EXT_IMG_MAP = {
    "vox-cdn.com": "data/ext_8e224272.jpg",
    "cdn.sanity.io": "data/ext_fe79b80a.jpg",
    "pl_inequality.html": "data/shot_pl_inequality.png",
}


def _resolve_local_img(src, kind=""):
    if not src or not (src.startswith("http") or src.endswith(".html")):
        return src
    if "youtube.com/embed/" in src:
        vid = src.split("youtube.com/embed/")[1].split("?")[0].split("&")[0]
        cand = "data/yt_" + vid + ".jpg"
        if os.path.exists(os.path.join(OUTDIR, cand)):
            return cand
    for k, v in _EXT_IMG_MAP.items():
        if k in src and os.path.exists(os.path.join(OUTDIR, v)):
            return v
    return src


def render_figure_special(b, ctx, typst_img):
    imgs = b.get("images", [])
    if not imgs:
        return ""
    for im in imgs:
        im["src"] = _resolve_local_img(im.get("src", ""), im.get("kind", ""))
    ctx.fig_counter += 1
    fignum = f"{ctx.chapnum}.{ctx.fig_counter}"
    cap_zh = ctx.field_typst.get(("figcap", id(b)), "")
    caption = None
    if cap_zh:
        caption = f"图 {fignum}：{cap_zh}"
    # 图片排版
    if len(imgs) == 1:
        im = imgs[0]
        src = im["src"]
        w = im.get("width", "") or "80%"
        # 解析宽度
        if w.endswith("%"):
            width = w
        elif w.endswith("px"):
            try:
                px = float(w[:-2])
                width = f"{min(90, max(30, px / 5.0)):.0f}%"
            except Exception:
                width = "80%"
        else:
            width = "80%"
        if im.get("kind") == "iframe" or "shot_" in src or "yt_" in src:
            width = "78%" if len(imgs) == 1 and src.startswith("data/shot_") else "68%"
        content = f'#image("{src}", width: {width})'
    else:
        cols = ", ".join(["1fr"] * len(imgs))
        cells = []
        for im in imgs:
            src = im["src"]
            cells.append(f'[#image("{src}", width: 100%)]')
        content = f"#grid(columns: ({cols}), column-gutter: 1em, " + ", ".join(cells) + ")"
    return f"#ufig-box([{content}], caption: {('[' + caption + ']') if caption else 'none'})"


def render_blocks(blocks, ctx, typst, indent=""):
    """生成 Typst 文本（返回字符串列表）。"""
    lines = []
    for bi, b in enumerate(blocks):
        t = b["type"]
        if t == "heading":
            lvl = b.get("level", 2)
            txt = ctx.text_typst.get(("heading", id(b)), "")
            if lvl == 2:
                ctx.sec += 1
                ctx.sub = 0
                ctx.subsub = 0
                num = f"{ctx.chapnum}.{ctx.sec}"
            elif lvl == 3:
                ctx.sub += 1
                ctx.subsub = 0
                num = f"{ctx.chapnum}.{ctx.sec}.{ctx.sub}"
            else:
                ctx.subsub += 1
                num = f"{ctx.chapnum}.{ctx.sec}.{ctx.sub}.{ctx.subsub}"
            # 一级/二级标题样式
            if lvl == 2:
                lines.append(f"== {num} {txt}")
            elif lvl == 3:
                lines.append(f"=== {num} {txt}")
            else:
                lines.append(f"==== {num} {txt}")
            lines.append("")
        elif t == "p":
            txt = ctx.text_typst.get(("p", id(b)), "")
            if txt:
                lines.append(txt)
                lines.append("")
        elif t == "equation":
            rows = b.get("rows") or []
            env = b.get("env", "$$")
            if not rows:
                continue
            if b.get("numbered") or env in ("equation", "align", "gather", "multline", "eqnarray"):
                # 每行单独编号
                for ri, r in enumerate(rows):
                    if is_noise_row(r):
                        continue
                    body = ctx.eq_typst.get(("eq", id(b), ri), "")
                    if not body:
                        continue
                    if r.get("number") is not None:
                        num = f"({ctx.chapnum}.{r['number']})"
                        lines.append(f"#ueqno({body}, \"{num}\")")
                    else:
                        lines.append(f"#ueq({body})")
                    lines.append("")
            else:
                # 整体一个（或多行）公式
                body = ctx.eq_group_typst.get(("eqgrp", id(b)), "")
                if body:
                    lines.append(f"#ueq({body})")
                    lines.append("")
        elif t == "list":
            items = b.get("items", [])
            if not items:
                continue
            item_strs = [ctx.text_typst.get(("li", id(b), j), "") for j in range(len(items))]
            if b.get("ordered"):
                lt = b.get("ltype", "")
                if lt == "a":
                    numb = '"(a)"'
                elif lt == "A":
                    numb = '"(A)"'
                elif lt == "I":
                    numb = '"(I)"'
                else:
                    numb = '"1."'
                start = b.get("start")
                start_arg = ""
                if start:
                    try:
                        start_arg = f", start: {int(start)}"
                    except Exception:
                        start_arg = ""
                inner = ",\n  ".join("[" + s + "]" for s in item_strs if s)
                lines.append(f"#enum(numbering: {numb}{start_arg},\n  {inner}\n)")
                lines.append("")
            else:
                inner = ",\n  ".join("[" + s + "]" for s in item_strs if s)
                lines.append(f"#list(\n  {inner}\n)")
                lines.append("")
        elif t == "figure":
            fig = render_figure_special(b, ctx, None)
            if fig:
                lines.append(fig)
                lines.append("")
        elif t == "box":
            kind = b.get("kind", "example")
            title = ctx.text_typst.get(("boxtitle", id(b)), "") if b.get("title") else ""
            if kind == "exercise":
                ctx.ex_counter += 1
                label = f"习题 {ctx.ex_counter}"
            elif kind == "theorem":
                label = "定理"
            elif kind == "definition":
                label = "定义"
            else:
                label = "例"
            inner_lines = render_blocks(b.get("blocks", []), ctx, typst, indent + "  ")
            body = "\n".join(inner_lines).strip()
            title_arg = f"[{title}]" if title else "none"
            lines.append(f"#ubox(\"{label}\", {title_arg})[\n{body}\n]")
            lines.append("")
        elif t == "details":
            summary = ctx.text_typst.get(("sum", id(b)), "")
            inner_lines = render_blocks(b.get("blocks", []), ctx, typst, indent + "  ")
            body = "\n".join(inner_lines).strip()
            sarg = f"[{summary}]" if summary else "none"
            lines.append(f"#udetails({sarg})[\n{body}\n]")
            lines.append("")
        elif t == "quote":
            inner_lines = render_blocks(b.get("blocks", []), ctx, typst, indent + "  ")
            body = "\n".join(inner_lines).strip()
            lines.append("#quote(block: true)[\n" + body + "\n]")
            lines.append("")
        elif t == "center":
            txt = ctx.text_typst.get(("center", id(b)), "")
            if txt:
                lines.append("#align(center)[" + txt + "]")
                lines.append("")
        elif t == "todo":
            txt = ctx.text_typst.get(("todo", id(b)), "")
            if txt:
                lines.append(f"#utodo[{txt}]")
                lines.append("")
        elif t == "code":
            code = b.get("code", "")
            lang = b.get("lang", "") or ""
            fence = "```"
            while fence in code:
                fence += "`"
            lines.append(f"{fence}{lang}\n{code}\n{fence}")
            lines.append("")
        elif t == "html_table":
            lines.extend(render_html_table(b, ctx))
        elif t == "system_diagram":
            lines.extend(render_system_diagram(b, ctx))
        elif t == "script":
            pass
        else:
            pass
    return lines


def render_html_table(b, ctx):
    """处理少数 html 表格。"""
    raw = b.get("raw", "")
    # 仅含图片的表格 -> 并排图
    imgs = re.findall(r'<img[^>]+src="([^"]+)"', raw)
    if imgs and "acrobot" not in ctx.cid:
        # 映射 data/figures
        paths = []
        for p in imgs:
            if p.startswith("data/") and not os.path.exists(os.path.join(OUTDIR, p)):
                p = "data/" + os.path.basename(p.split("?")[0])
            paths.append(p)
        if paths:
            ctx.fig_counter += 1
            r = ctx.chapnum + "." + str(ctx.fig_counter)
            cells = ", ".join(f'[#image("{p}", width: 100%)]' for p in paths)
            return [f"#ufig-box([#grid(columns: ({', '.join(['1fr']*len(paths))}), column-gutter: 1em, {cells})], caption: none)", ""]
    # acrobot 稳定性表格：手工规则渲染
    if ctx.cid == "acrobot":
        return [ACROBOT_TABLE, ""]
    return []


ACROBOT_TABLE = r'''#block(width: 100%, above: 0.9em, below: 0.9em)[
  #set par(first-line-indent: 0em, justify: false)
  #set text(size: 8.8pt)
  #table(
    columns: (auto, auto, auto, auto, auto, auto),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    stroke: 0.5pt + rgb("#999999"),
    inset: 4pt,
    table.header(
      [], [$op("sign")(Re(lambda_1))$], [$op("sign")(Re(lambda_2))$],
      [李雅普诺夫意义稳定], [渐近稳定], [指数稳定],
    ),
    [非线性 $b = 0$，$bold(x)^* = [0, 0]^T$], [不适用], [不适用], [], [], [],
    [非线性 $b = 0$，$bold(x)^* = [pi, 0]^T$], [不适用], [不适用], [], [], [],
    [线性化 $b = 0$，$bold(x)^* = [0, 0]^T$], [$-1$], [$-1$], [是], [是], [是],
    [线性化 $b = 0$，$bold(x)^* = [pi, 0]^T$], [$+1$], [$-1$], [否], [否], [否],
    [线性化 $b > 0$，$bold(x)^* = [0, 0]^T$], [$-1$], [$-1$], [是], [是], [是],
    [线性化 $b > 0$，$bold(x)^* = [pi, 0]^T$], [$+1$], [$-1$], [否], [否], [否],
    [线性化 $b > 0$，$bold(x)^* = [pi, pi]^T$], [$-1$], [$-1$], [是], [是], [是],
  )
]'''


def render_system_diagram(b, ctx):
    did = b.get("id", "")
    # 用 CeTZ 重绘的三个系统框图（中文标签 + 中文注释）
    if did == "plant_diagram":
        return [CETZ_PLANT, ""]
    if did == "static_output_feedback_diagram":
        return [CETZ_STATIC, ""]
    if did == "belief_policy":
        return [CETZ_BELIEF, ""]
    return []


# CeTZ 框图（稍后由 template 中 cet 函数定义或此处直接 import）
CETZ_PLANT = r'''#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // 对象（Plant）框图：三个输入 u,w,v，一个输出 y
    rect((-1.6, -0.9), (1.6, 0.9), radius: 0.08)
    content((0, 0), [对象 #linebreak() (Plant)])
    // 输入箭头
    line((-3.4, 0.55), (-1.6, 0.55), mark: (end: "stealth"))
    content((-3.55, 0.55), $upright(u)$, anchor: "east")
    line((-3.4, 0.0), (-1.6, 0.0), mark: (end: "stealth"))
    content((-3.55, 0.0), $upright(w)$, anchor: "east")
    line((-3.4, -0.55), (-1.6, -0.55), mark: (end: "stealth"))
    content((-3.55, -0.55), $upright(v)$, anchor: "east")
    // 输出箭头
    line((1.6, 0), (3.4, 0), mark: (end: "stealth"))
    content((3.55, 0), $upright(y)$, anchor: "west")
  }),
  caption: none,
)'''


CETZ_STATIC = r'''#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // 静态输出反馈策略框图：输入 y，输出 u
    rect((-1.8, -0.75), (1.8, 0.75), radius: 0.08)
    content((0, 0), [策略 #linebreak()（静态输出反馈）])
    line((-3.2, 0), (-1.8, 0), mark: (end: "stealth"))
    content((-3.35, 0), $upright(y)$, anchor: "east")
    line((1.8, 0), (3.2, 0), mark: (end: "stealth"))
    content((3.35, 0), $upright(u)$, anchor: "west")
  }),
  caption: none,
)'''


CETZ_BELIEF = r'''#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    // 贝叶斯滤波器与信念策略组成的闭环框图
    rect((-4.2, -0.85), (-1.2, 0.85), radius: 0.08)
    content((-2.7, 0), [贝叶斯滤波器])
    rect((1.2, -0.85), (4.2, 0.85), radius: 0.08)
    content((2.7, 0), [信念策略])
    // 观测 y 与输入 u 进入贝叶斯滤波器
    line((-5.6, 0.45), (-4.2, 0.45), mark: (end: "stealth"))
    content((-5.75, 0.45), $upright(y)$, anchor: "east")
    line((-5.6, -0.45), (-4.2, -0.45), mark: (end: "stealth"))
    content((-5.75, -0.45), $upright(u)$, anchor: "east")
    // 滤波器输出信念 b(x) 到策略
    line((-1.2, 0), (1.2, 0), mark: (end: "stealth"))
    content((0, 0.28), $bold(b)(bold(x))$)
    // 策略输出 u
    line((4.2, 0), (5.6, 0), mark: (end: "stealth"))
    content((5.75, 0), $upright(u)$, anchor: "west")
  }),
  caption: none,
)'''


def render_chapter(cid, chapnum, filekey, title_zh):
    d = json.load(open(os.path.join(PREPARED, cid + ".json"), encoding="utf-8"))
    units = json.load(open(os.path.join(UNITS, cid + ".json"), encoding="utf-8"))
    trans = load_translations(cid)
    tokens = d.get("tokens", {})

    ctx = Ctx(cid, chapnum)
    ctx.sec = 0; ctx.sub = 0; ctx.subsub = 0
    ctx.text_typst = {}
    ctx.eq_typst = {}
    ctx.eq_group_typst = {}
    ctx.field_typst = {}

    # 1) 还原 token（对每个 unit） -> md
    unit_md = {}
    unit_zh = {}
    for u in units:
        uid = u["id"]
        zh = trans.get(uid)
        if zh is None:
            ctx.missing_units.append(uid)
            zh = u["text"]
        unit_zh[uid] = zh
        unit_md[uid] = ctx.restore_tokens(zh, tokens)

    # 2) 为所有字段准备 pandoc 转换任务
    jobs = []
    field_map = {}  # (kind, blockid, idx) -> jobkey
    job_n = 0

    def add_job(md):
        nonlocal job_n
        key = f"j{job_n:05d}"
        job_n += 1
        jobs.append((key, md))
        return key

    # 遍历 blocks，为每个可翻译字段建立 job，同时为公式行建立 job
    def walk_prepare(blocks):
        for b in blocks:
            t = b["type"]
            if t == "heading":
                # unit id 需与 prepare_units 中一致：bX.t；通过全局 map 建立 id->md
                pass
        return

    # 通过 unit id 直接批量转换所有 unit（之后按块映射回 unit id）
    # 需要知道每个 block 对应哪个 unit id：利用 prepare_units 相同遍历顺序重建映射
    # 重新实现 iter mapping with ids
    mapping = []  # (kind, block_obj_or_key, unit_id or None, eq rows)

    def collect(blocks, prefix="b"):
        for i, b in enumerate(blocks):
            p = f"{prefix}{i}"
            t = b["type"]
            if t in ("heading", "p", "center", "todo"):
                mapping.append((t, b, p + ".t"))
            elif t == "list":
                for j in range(len(b["items"])):
                    mapping.append(("li", (b, j), f"{p}.i{j}"))
            elif t == "box":
                if b.get("title"):
                    mapping.append(("boxtitle", b, p + ".title"))
                collect(b["blocks"], p + ".")
            elif t == "details":
                if b.get("summary"):
                    mapping.append(("sum", b, p + ".sum"))
                collect(b["blocks"], p + ".")
            elif t == "quote":
                collect(b["blocks"], p + ".")
            elif t == "figure":
                if b.get("caption"):
                    mapping.append(("figcap", b, p + ".cap"))
            elif t == "equation":
                rows = b.get("rows") or []
                env = b.get("env", "$$")
                rows2 = [r for r in rows if not is_noise_row(r)]
                if b.get("numbered") or env in ("equation", "align", "gather", "multline", "eqnarray"):
                    for ri, r in enumerate(rows):
                        if is_noise_row(r):
                            continue
                        key = add_job("$$ " + expand_math(r["latex"]) + " $$")
                        field_map[("eq", id(b), ri)] = key
                else:
                    if len(rows2) == 1:
                        key = add_job("$$ " + expand_math(rows2[0]["latex"]) + " $$")
                        field_map[("eqgrp", id(b))] = key
                    else:
                        # 多行合并为 aligned
                        body = r"\begin{aligned} " + r" \\ ".join(r["latex"] for r in rows2) + r" \end{aligned}"
                        key = add_job("$$ " + expand_math(body) + " $$")
                        field_map[("eqgrp", id(b))] = key

    # unit jobs
    unit_job = {}
    for u in units:
        uid = u["id"]
        unit_job[uid] = add_job(unit_md[uid])
    # block structural jobs
    collect(d["blocks"])

    conv = pandoc_convert(jobs)

    # 还原图片标记为 Typst image
    def fix_images(s):
        def repl(m):
            marker = m.group(0)
            if marker in ctx.images:
                path, width = ctx.images[marker]
                return f'#image("{path}", width: {width})'
            return marker
        return re.sub(r"ZQIMG\d{4}ZQ", repl, s)

    for uid, jk in unit_job.items():
        txt = conv.get(jk, "")
        txt = fix_images(txt)
        ctx.text_typst[("__unit__", uid)] = txt

    # map fields -> unit typst
    for kind, obj, uid in mapping:
        txt = ctx.text_typst.get(("__unit__", uid), "")
        if kind in ("heading", "p", "center", "todo"):
            ctx.text_typst[(kind, id(obj))] = txt
        elif kind == "li":
            b, j = obj
            ctx.text_typst[("li", id(b), j)] = txt
        elif kind == "boxtitle":
            ctx.text_typst[("boxtitle", id(obj))] = txt
        elif kind == "sum":
            ctx.text_typst[("sum", id(obj))] = txt
        elif kind == "figcap":
            ctx.text_typst[("figcap", id(obj))] = txt

    for k, jk in field_map.items():
        txt = fix_images(conv.get(jk, "")).strip()
        if k[0] == "eq":
            ctx.eq_typst[(k[0], k[1], k[2])] = txt
        else:
            ctx.eq_group_typst[k] = txt

    # 3) 渲染章节
    body_lines = render_blocks(d["blocks"], ctx, None)

    # 标题
    chap_title_line = f"= {title_zh}"
    out = []
    out.append(f"// {title_zh}")
    out.append('#import "template.typ": *')
    out.append("")
    out.append("#pagebreak(weak: true)")
    out.append("")
    out.append(chap_title_line)
    out.append("")
    out.extend(body_lines)

    # 章节参考文献？先省略，全局合并
    path = os.path.join(OUTDIR, filekey + ".typ")
    open(path, "w", encoding="utf-8").write("\n".join(out) + "\n")
    return path, ctx.missing_units


def build_bibliography():
    entries = OrderedDict()
    for cid, chapnum, filekey, title_zh in CHAPTERS:
        d = json.load(open(os.path.join(PREPARED, cid + ".json"), encoding="utf-8"))
        for r in d.get("references", []):
            key = r["key"]
            if key not in entries:
                txt = r["text"]
                # 清理 HTML 文本多余空格
                txt = re.sub(r"\s+([,.;:])", r"\1", txt)
                entries[key] = txt
    lines = ["// 参考文献", '#import "template.typ": *', "", "#pagebreak(weak: true)", "", "= 参考文献", ""]
    for key, txt in entries.items():
        esc = typst_escape_text(txt)
        lines.append(f'#uref-entry("{typst_escape_text(key)}")[{esc}]')
        lines.append("")
    open(os.path.join(OUTDIR, "bibliography.typ"), "w", encoding="utf-8").write("\n".join(lines) + "\n")
    return len(entries)


def make_main():
    lines = [
        "// 欠驱动机器人 —— 中文 Typst 书稿主文件",
        "// Russ Tedrake, Underactuated Robotics (MIT 6.832)",
        "// 译：坟头草译",
        '#import "template.typ": *',
        "",
        '#set document(title: "欠驱动机器人：行走、奔跑、游泳、飞行与操作算法", author: "Russ Tedrake")',
        "",
        "#include \"frontmatter.typ\"",
        "",
    ]
    for cid, chapnum, filekey, title_zh in CHAPTERS:
        lines.append(f'#include "{filekey}.typ"')
    lines.append("")
    lines.append('#include "bibliography.typ"')
    open(os.path.join(OUTDIR, "main.typ"), "w", encoding="utf-8").write("\n".join(lines) + "\n")


def main():
    missing_total = 0
    for cid, chapnum, filekey, title_zh in CHAPTERS:
        if not os.path.exists(os.path.join(PREPARED, cid + ".json")):
            print("missing prepared", cid); continue
        path, missing = render_chapter(cid, chapnum, filekey, title_zh)
        if missing:
            missing_total += len(missing)
            print(f"{cid}: missing translations {len(missing)}")
        else:
            print(f"{cid}: ok")
    nrefs = build_bibliography()
    make_main()
    print("bibliography entries:", nrefs, "missing units total:", missing_total)


if __name__ == "__main__":
    main()
