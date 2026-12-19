# -*- coding: utf-8 -*-
"""从 Russ Tedrake《Underactuated Robotics》HTML 源码抽取结构化块（保留 LaTeX 数学与图注）。"""
import os, re, json, glob, sys
from bs4 import BeautifulSoup, NavigableString, Tag, Comment, Doctype, ProcessingInstruction

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
BOOK_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "raw", "underactuated-master", "book")
OUT_DIR = os.path.join(ROOT, "work", "typst", "underactuated", "extracted")
os.makedirs(OUT_DIR, exist_ok=True)

# 章节顺序（与 index.html 目录一致）
CHAPTERS = [
    ("intro", "1", "Fully-actuated vs Underactuated Systems"),
    ("pend", "2", "The Simple Pendulum"),
    ("acrobot", "3", "Acrobots, Cart-Poles, and Quadrotors"),
    ("simple_legs", "4", "Simple Models of Walking and Running"),
    ("humanoids", "5", "Highly-articulated Legged Robots"),
    ("stochastic", "6", "Model Systems with Stochasticity"),
    ("dp", "7", "Dynamic Programming"),
    ("lqr", "8", "Linear Quadratic Regulators"),
    ("lyapunov", "9", "Lyapunov Analysis"),
    ("trajopt", "10", "Trajectory Optimization"),
    ("policy_search", "11", "Policy Search"),
    ("planning", "12", "Sampling-based motion planning"),
    ("robust", "13", "Robust and Stochastic Control"),
    ("feedback_motion_planning", "14", "Feedback Motion Planning"),
    ("output_feedback", "15", "Output Feedback (aka Pixels-to-Torques)"),
    ("limit_cycles", "16", "Algorithms for Limit Cycles"),
    ("contact", "17", "Planning and Control through Contact"),
    ("sysid", "18", "System Identification"),
    ("state_estimation", "19", "State Estimation"),
    ("rl_policy_search", "20", "Model-Free Policy Search"),
    ("imitation", "21", "Imitation Learning"),
    ("drake", "A", "Drake"),
    ("multibody", "B", "Multi-Body Dynamics"),
    ("optimization", "C", "Optimization and Mathematical Programming"),
    ("playbook", "D", "An Optimization Playbook"),
    ("misc", "E", "Miscellaneous"),
]

BLOCK_TAGS = {
    "p", "figure", "section", "subsection", "subsubsection", "example", "exercise",
    "theorem", "definition", "details", "ul", "ol", "pre", "table", "blockquote",
    "center", "div", "hr", "todo", "script", "h1", "h2", "h3", "iframe",
}

DISPLAY_RE = re.compile(
    r"\$\$(?P<dd>.*?)\$\$"
    r"|\\\[(?P<br>.*?)\\\]"
    r"|\\begin\{(?P<env>equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}(?P<body>.*?)\\end\{(?P=env)\}",
    re.S,
)
INLINE_RE = re.compile(r"(?<!\$)\$(?!\$)(?P<m>.*?)(?<!\$)\$(?!\$)|\\\((?P<m2>.*?)\\\)", re.S)
NUMBERED_ENVS = {"equation", "align", "gather", "multline", "eqnarray"}


def norm_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s).strip()


def script_to_md(txt: str) -> str:
    """把 <script>document.write(...)</script> 渲染为 markdown 链接。"""
    m = re.search(r"notebook_link\s*\(([^)]*)\)", txt, re.S)
    if not m:
        return ""
    args = []
    for mm in re.finditer(r"""(['"])(.*?)\1""", m.group(1)):
        args.append(mm.group(2))
    # 也可能 link_text= 写法
    if not args:
        return ""
    ch = args[0] if len(args) > 0 else ""
    nb = args[1] if len(args) > 1 else ch
    link_text = ""
    lm = re.search(r"link_text\s*=\s*(['\"])(.*?)\1", m.group(1))
    if lm:
        link_text = lm.group(2)
    else:
        # 第三个位置参数为 link_text 的情况
        if len(args) > 2:
            link_text = args[2]
    path = f"book/{ch}/{nb}.ipynb"
    url = "https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/" + "/".join(path.split("/"))
    if link_text:
        return f"[{link_text}]({url})"
    return f"[在 Colab 中打开笔记本]({url})"


def inline(node) -> str:
    """把节点渲染成 markdown 行内文本（保留 $...$、\\(...\\)、$$...$$ 原样）。"""
    if isinstance(node, NavigableString):
        if isinstance(node, (Comment, Doctype, ProcessingInstruction)):
            return ""
        return str(node)
    if not isinstance(node, Tag):
        return ""
    tag = node.name
    if tag == "script":
        return script_to_md(node.string or node.get_text())
    if tag in ("em", "i"):
        return "*" + inline_children(node) + "*"
    if tag in ("b", "strong"):
        return "**" + inline_children(node) + "**"
    if tag in ("code", "tt"):
        t = node.get_text().replace("`", "\\`")
        return f"`{t}`"
    if tag == "a":
        txt = inline_children(node)
        href = node.get("href", "")
        if href.startswith("#") or href.startswith("javascript"):
            return txt
        if href.startswith("mailto:") or href.startswith("http") or href.startswith("www"):
            return f"[{txt}]({href})"
        # 相对链接（其他章节等）
        return f"[{txt}]({href})"
    if tag == "elib":
        txt = node.get_text()
        keys = [k.strip() for k in re.split(r"[+,]", txt) if k.strip()]
        part = node.get("part")
        res = "[" + ", ".join(keys) + "]"
        if part:
            res += f", {part}"
        return res
    if tag == "drake":
        return "Drake"
    if tag == "br":
        return "\\\n"
    if tag == "sup":
        t = inline_children(node)
        return f"^{t}^"
    if tag == "sub":
        t = inline_children(node)
        return f"~{t}~"
    if tag == "img":
        src = node.get("src", "")
        w = node.get("width", "")
        if w:
            return f"![]({{{{W:{w}}}}}{src})"
        return f"![]({src})"
    if tag == "iframe":
        return ""
    if tag == "sidenote":
        t = norm_ws(inline_children(node))
        t = re.sub(r"^[†*]+\s*", "", t)
        return f"（注：{t}）"
    if tag == "todo":
        return "（待补：" + norm_ws(inline_children(node)) + "）"
    return inline_children(node)


def inline_children(node) -> str:
    return "".join(inline(c) for c in node.children if not isinstance(c, (Comment, Doctype, ProcessingInstruction)))


def normalize_md(s: str) -> str:
    """规整空白：正文折叠空白，数学内部折叠为单空格（保留数学原样性）。"""
    if not s:
        return ""
    parts = []
    pos = 0
    # 按显示公式与行内公式切分，避免破坏数学
    token_re = re.compile(
        r"\$\$.*?\$\$|\\\[.*?\\\]|\\begin\{(?:equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}.*?\\end\{(?:equation\*?|align\*?|gather\*?|multline\*?|eqnarray\*?|aligned|array)\}"
        r"|(?<!\$)\$(?!\$).*?(?<!\$)\$(?!\$)|\\\(.*?\\\)",
        re.S,
    )
    for m in token_re.finditer(s):
        if m.start() > pos:
            parts.append(("t", s[pos:m.start()]))
        tok = m.group(0)
        parts.append(("m", norm_ws(tok)))
        pos = m.end()
    if pos < len(s):
        parts.append(("t", s[pos:]))
    out = []
    for kind, txt in parts:
        if kind == "t":
            txt = re.sub(r"\s+", " ", txt)
        out.append(txt)
    res = "".join(out)
    res = re.sub(r"\^†\^\s*（注：", "（注：", res)
    res = re.sub(r"\s+([,.;:!?])", r"\1", res)
    res = re.sub(r" +", " ", res)
    return res.strip()


def split_display(md: str):
    """把一段 markdown 切成 ('text', ...) 与 ('eq', {latex, env, numbered, labels}) 序列。"""
    out = []
    pos = 0
    for m in DISPLAY_RE.finditer(md):
        if m.start() > pos:
            out.append(("text", md[pos:m.start()]))
        if m.group("dd") is not None:
            latex, env = m.group("dd"), "$$"
        elif m.group("br") is not None:
            latex, env = m.group("br"), "\\["
        else:
            latex, env = m.group("body"), m.group("env")
        labels = re.findall(r"\\label\{([^}]+)\}", latex)
        numbered = env in NUMBERED_ENVS
        out.append(("eq", {"latex": latex.strip(), "env": env, "numbered": env in NUMBERED_ENVS, "labels": labels}))
        pos = m.end()
    if pos < len(md):
        out.append(("text", md[pos:]))
    return out


def emit_text_blocks(md: str, blocks: list):
    """将 markdown 文本按显示公式切成段落/公式块。"""
    md = normalize_md(md)
    if not md:
        return
    for kind, val in split_display(md):
        if kind == "text":
            t = val.strip()
            # 去掉孤立标点/句号
            if t and t not in (".", "。", ","):
                blocks.append({"type": "p", "text": t})
        else:
            blocks.append({"type": "equation", **val})


def render_list(node, blocks):
    ordered = node.name == "ol"
    start = node.get("start")
    ltype = node.get("type", "")
    items = []
    for li in node.find_all("li", recursive=False):
        txt = normalize_md(inline_children(li))
        items.append(txt)
    blocks.append({"type": "list", "ordered": ordered, "ltype": ltype, "start": start, "items": items})


def render_table(node, blocks):
    # 简单表格：转成 rows/cells；含图片或脚本的表格保留特殊结构
    rows = []
    for tr in node.find_all("tr"):
        cells = []
        for td in tr.find_all(["td", "th"], recursive=False):
            cells.append({
                "html": str(td),
                "text": normalize_md(inline_children(td)),
                "is_header": td.name == "th",
                "colspan": td.get("colspan"),
                "rowspan": td.get("rowspan"),
            })
        rows.append(cells)
    blocks.append({"type": "html_table", "rows": rows, "raw": str(node)})


def render_figure(node, blocks):
    imgs = []
    for img in node.find_all("img"):
        imgs.append({"kind": "img", "src": img.get("src", ""), "width": img.get("width", "")})
    for ifr in node.find_all("iframe"):
        imgs.append({"kind": "iframe", "src": ifr.get("src", ""), "width": ifr.get("width", ""), "height": ifr.get("height", "")})
    # 可能 figure 内含 img width 直接
    cap = node.find("figcaption")
    caption = normalize_md(inline_children(cap)) if cap else ""
    # 如果只有脚本（system_html 等），保留
    if not imgs:
        sc = node.find("script")
        if sc:
            imgs.append({"kind": "script", "src": normalize_md(sc.get_text() or ""), "width": ""})
    blocks.append({"type": "figure", "images": imgs, "caption": caption})


def walk_nodes(nodes, blocks):
    buf = []

    def flush():
        nonlocal buf
        if buf:
            md = "".join(buf)
            buf = []
            emit_text_blocks(md, blocks)

    nodes = list(nodes)
    for child in nodes:
        if isinstance(child, NavigableString):
            if isinstance(child, (Comment, Doctype, ProcessingInstruction)):
                continue
            t = str(child)
            if t.strip():
                buf.append(t)
            continue
        if not isinstance(child, Tag):
            continue
        tag = child.name
        if tag not in BLOCK_TAGS:
            buf.append(inline(child))
            continue
        if tag == "p":
            flush()
            md = inline_children(child)
            emit_text_blocks(md, blocks)
        elif tag in ("h1", "h2", "h3"):
            flush()
            lvl = {"h1": 1, "h2": 2, "h3": 3}[tag]
            txt = normalize_md(inline_children(child))
            if txt:
                blocks.append({"type": "heading", "level": lvl, "text": txt})
        elif tag in ("section", "subsection", "subsubsection"):
            flush()
            h = child.find(["h1", "h2", "h3"], recursive=False)
            lvl = {"section": 2, "subsection": 3, "subsubsection": 4}[tag]
            if h is not None:
                txt = normalize_md(inline_children(h))
                if txt:
                    blocks.append({"type": "heading", "level": lvl, "text": txt})
            rest = [c for c in list(child.children) if c is not h]
            walk_nodes(rest, blocks)
        elif tag in ("example", "exercise", "theorem", "definition"):
            flush()
            h = child.find(["h1", "h2"], recursive=False)
            title = normalize_md(inline_children(h)) if h else ""
            rest = [c for c in list(child.children) if c is not h]
            sub_blocks = []
            walk_nodes(rest, sub_blocks)
            blocks.append({"type": "box", "kind": tag, "title": title, "blocks": sub_blocks, "id": child.get("id")})
        elif tag == "details":
            flush()
            sm = child.find("summary")
            summary = normalize_md(inline_children(sm)) if sm else ""
            rest = [c for c in list(child.children) if c is not sm]
            sub_blocks = []
            walk_nodes(rest, sub_blocks)
            blocks.append({"type": "details", "summary": summary, "blocks": sub_blocks})
        elif tag in ("ul", "ol"):
            flush()
            render_list(child, blocks)
        elif tag == "pre":
            flush()
            code = child.get_text()
            lang = ""
            code_el = child.find("code")
            if code_el and code_el.get("class"):
                for cl in code_el.get("class"):
                    if cl not in ("sourceCode",):
                        lang = cl
            blocks.append({"type": "code", "lang": lang, "code": code.strip("\n")})
        elif tag == "table":
            flush()
            render_table(child, blocks)
        elif tag == "figure":
            flush()
            render_figure(child, blocks)
        elif tag == "blockquote":
            flush()
            sub_blocks = []
            walk_nodes(list(child.children), sub_blocks)
            blocks.append({"type": "quote", "blocks": sub_blocks})
        elif tag == "center":
            flush()
            cimgs = child.find_all("img")
            if cimgs and not child.find(["p", "ul", "ol", "pre", "table"]):
                blocks.append({"type": "figure", "images": [{"kind": "img", "src": im.get("src", ""), "width": im.get("width", "")} for im in cimgs], "caption": ""})
            else:
                md = normalize_md(inline_children(child))
                if md:
                    blocks.append({"type": "center", "text": md})
        elif tag == "hr":
            flush()
            blocks.append({"type": "hr"})
        elif tag == "todo":
            flush()
            txt = normalize_md(child.get_text())
            if txt:
                blocks.append({"type": "todo", "text": txt})
        elif tag == "script":
            flush()
            txt = script_to_md(child.string or child.get_text())
            if txt:
                blocks.append({"type": "p", "text": txt})
            else:
                blocks.append({"type": "script", "text": (child.string or child.get_text()).strip()})
        elif tag == "div":
            flush()
            if child.get("id") in ("plant_diagram", "static_output_feedback_diagram", "belief_policy"):
                blocks.append({"type": "system_diagram", "id": child.get("id"), "raw": str(child)})
                continue
            imgs = child.find_all("img")
            if imgs and not child.find(["p", "ul", "ol", "pre", "table"]):
                blocks.append({"type": "figure", "images": [{"kind": "img", "src": im.get("src", ""), "width": im.get("width", "")} for im in imgs], "caption": ""})
                continue
            if child.find("script") and "jsyaml" in str(child):
                blocks.append({"type": "system_diagram", "id": child.get("id") or "", "raw": str(child)})
                continue
            # 普通 div：继续递归其子节点
            walk_nodes(list(child.children), blocks)
        elif tag == "iframe":
            flush()
            blocks.append({"type": "figure", "images": [{"kind": "iframe", "src": child.get("src", ""), "width": child.get("width", ""), "height": child.get("height", "")}], "caption": ""})
        else:
            buf.append(inline(child))
    flush()


def walk(container, blocks):
    walk_nodes(list(container.children), blocks)


def clean_blocks(blocks):
    """移除空块、合并连续 todo 等。"""
    out = []
    for b in blocks:
        if b["type"] == "p" and not b.get("text", "").strip():
            continue
        if b["type"] == "heading" and not b.get("text", "").strip():
            continue
        if b["type"] == "list":
            b["items"] = [it for it in b["items"] if it]
            if not b["items"]:
                continue
        if b["type"] in ("box", "details", "quote"):
            b["blocks"] = clean_blocks(b["blocks"])
        out.append(b)
    # 去掉末尾 hr / 空
    while out and out[-1]["type"] == "hr":
        out.pop()
    return out


def extract_chapter(cid, num, en_title):
    fn = os.path.join(BOOK_DIR, cid + ".html")
    soup = BeautifulSoup(open(fn, encoding="utf-8").read(), "lxml")
    ch = soup.find("chapter")
    title_en = en_title
    if ch is None:
        return {"id": cid, "number": num, "title_en": title_en, "blocks": []}
    h1 = ch.find("h1", recursive=False)
    if h1 is not None:
        title_en = norm_ws(h1.get_text())
    blocks = []
    for c in list(ch.children):
        pass
    walk(ch, blocks)
    # 删除 chapter 标题本身（walk 会捕获 h1 为 heading level 1）
    if blocks and blocks[0]["type"] == "heading" and blocks[0]["level"] == 1:
        title_en = blocks[0]["text"]
        blocks = blocks[1:]
    blocks = clean_blocks(blocks)
    # 参考文献
    refs = []
    ref_div = soup.find("div", id="references")
    if ref_div:
        for li in ref_div.find_all("li"):
            key = li.get("id", "")
            if not key:
                continue
            txt = norm_ws(li.get_text(" "))
            # 去掉行首 key 之外内容？li 内容本身即条目
            refs.append({"key": key, "text": txt})
    return {"id": cid, "number": num, "title_en": title_en, "blocks": blocks, "references": refs}


def main():
    all_chapters = []
    for cid, num, en in CHAPTERS:
        data = extract_chapter(cid, num, en)
        path = os.path.join(OUT_DIR, cid + ".json")
        with open(path, "w", encoding="utf-8") as f:
            json.dump(data, f, ensure_ascii=False, indent=1)
        # 统计
        def count_blocks(bs):
            c = {}
            for b in bs:
                c[b["type"]] = c.get(b["type"], 0) + 1
                for k in ("blocks",):
                    if k in b:
                        cc = count_blocks(b[k])
                        for kk, vv in cc.items():
                            c[kk] = c.get(kk, 0) + vv
            return c
        c = count_blocks(data["blocks"])
        print(f"{cid:24s} {num:>2s} blocks={len(data['blocks']):4d} refs={len(data['references']):3d} {c}")
        all_chapters.append({"id": cid, "number": num, "title_en": data["title_en"], "refs": len(data["references"])})
    with open(os.path.join(OUT_DIR, "_manifest.json"), "w", encoding="utf-8") as f:
        json.dump(all_chapters, f, ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
