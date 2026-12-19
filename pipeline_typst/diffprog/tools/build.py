# -*- coding: utf-8 -*-
import re, json, subprocess, pathlib, shutil, sys, os, tempfile
from collections import defaultdict

ROOT = pathlib.Path(__file__).resolve().parents[3]
PROJ = ROOT / "pipeline_typst/diffprog"
RAW = ROOT / "work/typst/diffprog/raw/src"
ZH = ROOT / "work/typst/diffprog/tex_zh"
TOOLS = PROJ / "tools"
PREAMBLE = TOOLS / "preamble.tex"
OUT = PROJ / "chapters"

CHAPTERS = [
    # num, key, src_rel, zh_file, title_zh, part
    (1, "intro", "chapters/intro/intro_main.tex", "ch01_intro.tex", "引言", 0),
    (2, "diff", "chapters/diff/diff.tex", "ch02_diff.tex", "微分", 1),
    (3, "proba", "chapters/proba_learning/proba_learning.tex", "ch03_proba.tex", "概率学习", 1),
    (4, "neural_nets", "chapters/neural_nets/neural_nets_main.tex", "ch04_neural_nets.tex", "参数化程序", 2),
    (5, "control_flows", "chapters/control_flows/control_flows.tex", "ch05_control_flows.tex", "控制流", 2),
    (6, "data_struct", "chapters/data_struct/data_struct.tex", "ch06_data_struct.tex", "数据结构", 2),
    (7, "finite_diff", "chapters/num_diff/num_diff_main.tex", "ch07_num_diff.tex", "有限差分", 3),
    (8, "auto_diff", "chapters/auto_diff/auto_diff.tex", "ch08_auto_diff.tex", "自动微分", 3),
    (9, "higher", "chapters/higher_order/higher_order.tex", "ch09_higher_order.tex", "二阶自动微分", 3),
    (10, "gm", "chapters/graphical_models/graphical_models.tex", "ch10_graphical_models.tex", "图模型推断即微分", 3),
    (11, "imp_diff", "chapters/diff_thru_opt/implicit_diff_main.tex", "ch11_implicit_diff.tex", "通过优化求微分", 3),
    (12, "grad_est", "chapters/diff_thru_int/grad_est_main.tex", "ch12_grad_est.tex", "通过积分求微分", 3),
    (13, "ode", "chapters/diff_thru_int/ode.tex", "ch13_ode.tex", "常微分方程与伴随法", 3),
    (14, "smoothing", "chapters/smoothing/smoothing.tex", "ch14_smoothing.tex", "基于优化的平滑", 4),
    (15, "conv", "chapters/convolution/convolution.tex", "ch15_convolution.tex", "基于积分的平滑", 4),
    (16, "optim_basics", "chapters/optim/basics.tex", "ch16_optim_basics.tex", "优化基础", 5),
    (17, "optim", "chapters/optim/first_order.tex", "ch17_first_order.tex", "一阶优化", 5),
    (18, "optim2", "chapters/optim/second_order.tex", "ch18_second_order.tex", "二阶优化", 5),
    (19, "duality", "chapters/duality/duality.tex", "ch19_duality.tex", "对偶", 5),
]

PARTS = {
    0: ("part:intro", "引论", "引论"),
    1: ("part:prelim", "第一部分", "基础"),
    2: ("part:dp", "第二部分", "可微程序"),
    3: ("part:cd", "第三部分", "通过程序求微分"),
    4: ("part:smoothing", "第四部分", "平滑程序"),
    5: ("part:optim", "第五部分", "优化可微程序"),
}

BOX_KINDS = {
    "def": ("定义", 1), "prop": ("命题", 1), "thm": ("定理", 1),
    "cor": ("推论", 1), "lem": ("引理", 1), "exm": ("例", 1), "rem": ("注", 1),
}

# ---------------- balanced parsing helpers ----------------
def match_brace(s, i):
    """i points at '{'; return index after matching '}'"""
    assert s[i] == '{'
    depth = 0
    j = i
    while j < len(s):
        c = s[j]
        if c == '\\':
            j += 2
            continue
        if c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0:
                return j + 1
        j += 1
    return len(s)

def read_arg(s, i):
    """read optional [] then {..}; return (arg, next_i)"""
    n = len(s)
    while i < n and s[i].isspace(): i += 1
    if i < n and s[i] == '[':
        depth = 0; j = i
        while j < n:
            if s[j] == '[': depth += 1
            elif s[j] == ']':
                depth -= 1
                if depth == 0:
                    j += 1; break
            j += 1
        i = j
        while i < n and s[i].isspace(): i += 1
    if i < n and s[i] == '{':
        j = match_brace(s, i)
        return s[i+1:j-1], j
    return "", i

def find_command(s, cmd, start=0):
    """Find \\cmd and read its brace arg. Return (arg, cmd_start, end)."""
    m = re.search(r'\\' + re.escape(cmd) + r'(?![A-Za-z])', s[start:])
    if not m: return None
    p = start + m.start()
    e = start + m.end()
    # optional arg
    while e < len(s) and s[e].isspace(): e += 1
    if e < len(s) and s[e] == '[':
        _, e2 = read_arg(s, e)
        e = e2
        while e < len(s) and s[e].isspace(): e += 1
    if e < len(s) and s[e] == '{':
        j = match_brace(s, e)
        return s[e+1:j-1], p, j
    return None

def iter_envs(s, name, start=0):
    """Yield (start,end,content) for \\begin{name}...\\end{name} non-nested."""
    begin = '\\begin{' + name + '}'
    end = '\\end{' + name + '}'
    pos = start
    while True:
        b = s.find(begin, pos)
        if b < 0: break
        e = s.find(end, b + len(begin))
        if e < 0: break
        yield b, e + len(end), s[b + len(begin):e]
        pos = e + len(end)

def extract_label(s):
    """Remove first \\label{...} from s, return (label, s_without)."""
    m = re.search(r'\\label\{([^}]+)\}', s)
    if not m: return None, s
    return m.group(1), s[:m.start()] + s[m.end():]

def extract_labels(s):
    labs = re.findall(r'\\label\{([^}]+)\}', s)
    s = re.sub(r'\\label\{[^}]+\}', '', s)
    return labs, s

# ---------------- numbering map ----------------
def build_label_map(tex, chapnum):
    """Return dict label -> {kind, num, chap}; and per-type counters."""
    lm = {}
    # chapter label: any chap: label near top or first occurrence
    m = re.search(r'\\label\{((?:chap|[a-z_]+:chap):[^}]+)\}', tex[:3000])
    if m:
        lm[m.group(1)] = {"kind": "chap", "num": str(chapnum), "chap": chapnum}
    # headings
    sec = sub = subsub = 0
    pat = re.compile(r'\\(section|subsection|subsubsection)(\*?)\s*')
    pos = 0
    while True:
        m = pat.search(tex, pos)
        if not m: break
        kind, star = m.group(1), m.group(2)
        i = m.end()
        _, i = read_arg(tex, i)
        # look for label within next 300 chars
        seg = tex[i:i+300]
        lm_m = re.search(r'\\label\{([^}]+)\}', seg)
        if not star:
            if kind == 'section':
                sec += 1; sub = 0; subsub = 0
                num = f"{chapnum}.{sec}"
            elif kind == 'subsection':
                sub += 1; subsub = 0
                num = f"{chapnum}.{sec}.{sub}"
            else:
                subsub += 1
                num = f"{chapnum}.{sec}.{sub}.{subsub}"
            if lm_m:
                lm[lm_m.group(1)] = {"kind": "sec" if kind=='section' else ("ssec" if kind=='subsection' else "sssec"), "num": num, "chap": chapnum}
        else:
            if lm_m:
                lm[lm_m.group(1)] = {"kind": "sec" if kind=='section' else ("ssec" if kind=='subsection' else "sssec"), "num": num if False else "", "chap": chapnum, "star": True}
        pos = i

    # boxes
    counters = defaultdict(int)
    for m in re.finditer(r'\\begin\{box(def|prop|thm|cor|lem|exm|rem)\}', tex):
        k = m.group(1)
        p = m.end()
        if p < len(tex) and tex[p] == '{':
            j = match_brace(tex, p); p = j
        e = tex.find('\\end{box' + k + '}', p)
        if e < 0: continue
        body = tex[p:e]
        counters[k] += 1
        num = f"{chapnum}.{counters[k]}"
        labs = re.findall(r'\\label\{([^}]+)\}', body)
        for lab in labs:
            lm[lab] = {"kind": k, "num": num, "chap": chapnum}

    # figures / tables / algorithms / equations: parse in document order per type
    def scan_figures():
        fig = 0
        pos = 0
        pat = re.compile(r'\\begin\{figure\*?\}')
        while True:
            m = pat.search(tex, pos)
            if not m: break
            b = m.start(); envname = 'figure*' if m.group(0).endswith('*}') else 'figure'
            e = tex.find('\\end{' + envname + '}', b)
            if e < 0: break
            content = tex[m.end():e]
            pos = e + len(envname) + 7
            # subfigures: one main figure
            if '\\begin{subfigure}' in content:
                fig += 1; num = f"{chapnum}.{fig}"
                labs = re.findall(r'\\label\{([^}]+)\}', content)
                for lab in labs: lm[lab] = {"kind": "fig", "num": num, "chap": chapnum}
            elif '\\begin{minipage}' in content:
                # each minipage caption increments figure counter
                found_any = False
                for _,_,mip in iter_envs(content, 'minipage'):
                    caps = []
                    p = 0
                    while True:
                        r = find_command(mip, 'caption', p)
                        if not r: break
                        cap, a, z = r
                        caps.append(cap); p = z
                    if caps:
                        found_any = True
                        for cap in caps:
                            fig += 1; num = f"{chapnum}.{fig}"
                            labs = re.findall(r'\\label\{([^}]+)\}', cap)
                            for lab in labs: lm[lab] = {"kind": "fig", "num": num, "chap": chapnum}
                    labs = re.findall(r'\\label\{([^}]+)\}', mip)
                    if labs and found_any:
                        # labels directly in minipage belong to the latest fig num
                        for lab in labs: lm[lab] = {"kind": "fig", "num": f"{chapnum}.{fig}", "chap": chapnum}
                if not found_any:
                    fig += 1; num = f"{chapnum}.{fig}"
                    for lab in re.findall(r'\\label\{([^}]+)\}', content):
                        lm[lab] = {"kind": "fig", "num": num, "chap": chapnum}
            else:
                fig += 1; num = f"{chapnum}.{fig}"
                for lab in re.findall(r'\\label\{([^}]+)\}', content):
                    lm[lab] = {"kind": "fig", "num": num, "chap": chapnum}
    scan_figures()

    tab = 0; pos = 0
    pat = re.compile(r'\\begin\{table\*?\}')
    while True:
        m = pat.search(tex, pos)
        if not m: break
        envname = 'table*' if m.group(0).endswith('*}') else 'table'
        b = m.start(); e = tex.find('\\end{' + envname + '}', m.end())
        if e < 0: break
        content = tex[m.end():e]; pos = e + len(envname) + 7
        tab += 1; num = f"{chapnum}.{tab}"
        for lab in re.findall(r'\\label\{([^}]+)\}', content):
            lm[lab] = {"kind": "tab", "num": num, "chap": chapnum}

    # algorithms
    alg = 0; pos = 0
    for b,e,content in iter_envs(tex, 'algorithm'):
        alg += 1; num = f"{chapnum}.{alg}"
        for lab in re.findall(r'\\label\{([^}]+)\}', content):
            lm[lab] = {"kind": "algo", "num": num, "chap": chapnum}
        # line labels: count State/For/If/While lines (non-Statex)
        line = 0
        algbody_m = re.search(r'\\begin\{algorithmic\}(?:\[[^\]]*\])?(.*?)\\end\{algorithmic\}', content, re.S)
        if algbody_m:
            for rawline in algbody_m.group(1).split('\\\\'):
                pass
            # better tokenize commands
            body = algbody_m.group(1)
            toks = re.finditer(r'\\(Statex|State|For|If|Else|While|EndFor|EndIf|EndWhile|Comment|label)\b', body)
            for t in toks:
                kw = t.group(1)
                if kw in ('State','For','If','While'):
                    line += 1
                elif kw == 'Statex':
                    pass
                elif kw == 'label':
                    r = read_arg(body, t.end()) if False else None
            # labels attached to lines: approximate using parse_algorithm later; collect labels and map when parsed
        # handled in algorithm parser via global line label scan
    # equation/align
    eq = 0
    pat = re.compile(r'\\begin\{(equation|align)\}(.*?)\\end\{\1\}', re.S)
    for m in pat.finditer(tex):
        env, body = m.group(1), m.group(2)
        labs = re.findall(r'\\label\{([^}]+)\}', body)
        if labs:
            # only increment if there is at least one label or not \nonumber
            eq += 1; num = f"{chapnum}.{eq}"
            for lab in labs: lm[lab] = {"kind": "eq", "num": num, "chap": chapnum}
        elif '\\nonumber' not in body and env == 'equation':
            eq += 1
        elif env == 'align' and '\\nonumber' not in body and '\\tag' not in body:
            eq += 1
    return lm

# ---------------- LaTeX cleanup / refs ----------------
def clean_common(s):
    # remove spacing commands
    s = re.sub(r'\\hspace\*?\{[^}]*\}', r'\\quad ', s)
    s = re.sub(r'\\vspace\*?\{[^}]*\}', '', s)
    # strip textcolor brace groups (simple nested one level)
    for _ in range(3):
        s = re.sub(r'\\textcolor\{[^}]*\}\{([^{}]*)\}', r'\1', s)
    s = re.sub(r'\\color\{[^}]*\}', '', s)
    s = re.sub(r'\\color\s+[A-Za-z]+', '', s)
    s = s.replace(r'\begin{small}', '').replace(r'\end{small}', '')
    s = s.replace(r'\nonumber', '')
    s = s.replace(r'\displaystyle', '')
    s = s.replace(r'\newpage', '\n')
    s = s.replace(r'\clearpage', '\n')
    s = s.replace(r'\noindent', '')
    # texttt inside mbox
    s = re.sub(r'\\mbox\{\\texttt\{([^{}]*)\}\}', lambda m: r'\text{' + m.group(1) + '}', s)
    # basic mbox with nested math: leave; pandoc handles many
    return s

def label_display(key, lm, part_labels):
    if key in part_labels:
        return part_labels[key]
    if key in lm:
        e = lm[key]; kind = e['kind']; num = e['num']; ch = e['chap']
        if kind == 'chap': return f"第 {num} 章"
        if kind in ('sec','ssec','sssec'):
            if not num: return f"第 {ch} 章"
            return f"第 {num} 节" if kind=='sec' else f"第 {num} 小节"
        if kind == 'fig': return f"图 {num}"
        if kind == 'tab': return f"表 {num}"
        if kind == 'eq': return f"式 ({num})"
        if kind == 'algo': return f"算法 {num}"
        if kind in BOX_KINDS: return f"{BOX_KINDS[kind][0]} {num}"
        if kind == 'line': return f"第 {num} 行"
    return "??"

def rewrite_refs(s, lm, part_labels):
    def repl_cref(m):
        cmd = m.group(1); keys = [k.strip() for k in m.group(2).split(',') if k.strip()]
        outs = []
        for k in keys:
            disp = label_display(k, lm, part_labels)
            outs.append(f"⟦REF:{k}⟧")
        # robust: we'll let final pass swap display; encode display in marker
        # return markers with display encoded? store alternative by creating REF{k}|{disp}
        res = []
        for k in keys:
            disp = label_display(k, lm, part_labels)
            res.append(f"⟦REF|{k}|{disp}⟧")
        return "、".join(res)
    s = re.sub(r'\\([cC]ref)\{([^}]+)\}', repl_cref, s)
    def repl_eqref(m):
        k = m.group(1).strip(); disp = label_display(k, lm, part_labels)
        if disp.startswith('式 '): disp = disp[2:]
        elif disp == '??': disp = '??'
        return f"⟦REF|{k}|{disp}⟧"
    s = re.sub(r'\\eqref\{([^}]+)\}', repl_eqref, s)
    def repl_ref(m):
        k = m.group(1).strip(); disp = label_display(k, lm, part_labels)
        # for \ref just number/display
        return f"⟦REF|{k}|{disp}⟧"
    s = re.sub(r'\\ref\{([^}]+)\}', repl_ref, s)
    return s

# ---------------- construct parsing ----------------
def resolve_image(path):
    p = path.strip()
    if p.startswith('chapters/'):
        p = '/images/' + p[len('chapters/'):]
    elif not p.startswith('images/'):
        p = '/images/' + p
    candidates = [p]
    if not re.search(r'\.(pdf|png|jpg|jpeg|svg|webp)$', p, re.I):
        candidates = [p + '.pdf', p + '.png', p + '.svg', p + '.jpg']
    for c in candidates:
        if (PROJ / c).exists():
            return c
    return candidates[0]

def img_width_opt(opts):
    m = re.search(r'width\s*=\s*([0-9.]+)?\\linewidth', opts)
    if m:
        v = m.group(1)
        return f"{round(float(v)*100)}%" if v else "100%"
    m = re.search(r'width\s*=\s*([0-9.]+)\s*(cm|mm|in|pt)', opts)
    if m:
        return f"{m.group(1)}{m.group(2)}"
    m = re.search(r'scale\s*=\s*([0-9.]+)', opts)
    if m:
        return ("scale", float(m.group(1)))
    return "100%"

def parse_images(content):
    imgs = []
    for m in re.finditer(r'\\includegraphics(\[[^\]]*\])?\{([^}]+)\}', content):
        opts = m.group(1) or ''
        opts = opts[1:-1] if opts.startswith('[') else opts
        imgs.append({"path": resolve_image(m.group(2)), "width": img_width_opt(opts)})
    return imgs

def parse_caption_label(content):
    r = find_command(content, 'caption')
    if not r:
        return None, None, content
    cap, a, z = r
    lab, cap = extract_label(cap)
    # label may follow caption immediately
    rest = content[z:]
    lab2, _ = extract_label(rest[:200])
    if not lab and lab2: lab = lab2
    return cap, lab, content[:a] + content[z:]

def parse_figure_block(content, chapnum, figstart):
    """Return list of figure spec dicts and next fig number."""
    specs = []
    fig = figstart
    if '\\begin{subfigure}' in content:
        fig += 1; num = f"{chapnum}.{fig}"
        subs = []
        clean = content
        for b,e,sub in reversed(list(iter_envs(content, 'subfigure'))):
            imgs = parse_images(sub)
            cap, lab, _ = parse_caption_label(sub)
            labs = []
            if lab: labs.append(lab)
            # labels in sub
            for l in re.findall(r'\\label\{([^}]+)\}', sub):
                if l not in labs: labs.append(l)
            subs.append({"images": imgs, "caption": cap, "labels": labs})
            clean = clean[:b] + clean[e:]
        subs.reverse()
        cap, lab, _ = parse_caption_label(clean)
        labs = []
        if lab: labs.append(lab)
        for l in re.findall(r'\\label\{([^}]+)\}', clean):
            if l not in labs: labs.append(l)
        specs.append({"kind": "subfigs", "num": f"{chapnum}.{fig}", "images": parse_images(clean), "subfigs": subs, "caption": cap or "", "labels": labs})
        return specs, fig
    if '\\begin{minipage}' in content:
        found_caps = False
        mips = list(iter_envs(content, 'minipage'))
        specs.append({"kind": "minigrid", "items": []})
        for _,_,mip in mips:
            imgs = parse_images(mip)
            if not imgs: continue
            cap, lab, _ = parse_caption_label(mip)
            if cap is not None:
                found_caps = True
                fig += 1; num = f"{chapnum}.{fig}"
                labs = [lab] if lab else []
                for l in re.findall(r'\\label\{([^}]+)\}', mip):
                    if l not in labs: labs.append(l)
                specs[-1]["items"].append({"num": num, "images": imgs, "caption": cap, "labels": labs})
        if found_caps:
            return specs, fig
        # fallback single
        specs = []
    fig += 1; num = f"{chapnum}.{fig}"
    imgs = parse_images(content)
    cap, lab, _ = parse_caption_label(content)
    labs = [lab] if lab else []
    for l in re.findall(r'\\label\{([^}]+)\}', content):
        if l not in labs: labs.append(l)
    specs.append({"kind": "single", "num": num, "images": imgs, "caption": cap or "", "labels": labs})
    return specs, fig

def parse_table_block(content, chapnum, tabnum):
    cap, lab, rest = parse_caption_label(content)
    labs = [lab] if lab else []
    for l in re.findall(r'\\label\{([^}]+)\}', content):
        if l not in labs: labs.append(l)
    # extract tabular including argument
    m = re.search(r'\\begin\{tabular\}', content)
    if m:
        b = m.start()
        e = content.find('\\end{tabular}', b)
        tabular = content[b:e+len('\\end{tabular}')] if e>=0 else ''
    else:
        tabular = content
    return {"num": f"{chapnum}.{tabnum}", "caption": cap or "", "labels": labs, "tabular": tabular}

def parse_equation_block(env, body, chapnum, eqnum):
    labs = re.findall(r'\\label\{([^}]+)\}', body)
    body = re.sub(r'\\label\{[^}]+\}', '', body)
    body = body.replace(r'\nonumber', '')
    tags = re.findall(r'\\tag\{([^}]*)\}', body)
    # replace \tag{X} with qquad text
    body = re.sub(r'\\tag\{([^}]*)\}', lambda m: r'\qquad\text{（' + m.group(1).strip() + r'）}', body)
    return {"env": env, "num": f"{chapnum}.{eqnum}" if eqnum else None, "labels": labs, "latex": body, "tags": tags}

def parse_algorithm_block(content, chapnum, algnum, lm):
    # caption
    cap, lab, rest = parse_caption_label(content)
    labs = [lab] if lab else []
    # remove line labels from spec-level labels
    _algm = re.search(r'\\begin\{algorithmic\}(?:\[[^\]]*\])?(.*?)\\end\{algorithmic\}', content, re.S)
    _inline = set(re.findall(r'\\label\{([^}]+)\}', _algm.group(1))) if _algm else set()
    for l in re.findall(r'\\label\{([^}]+)\}', content):
        if l not in labs and l not in _inline: labs.append(l)
    m = re.search(r'\\begin\{algorithmic\}(\[[^\]]*\])?(.*?)\\end\{algorithmic\}', content, re.S)
    body = m.group(2) if m else ''
    # tokenize lines: split on commands (State, Statex, For, If, Else, While, EndFor, EndIf, EndWhile)
    lines = []
    level = 0; lineno = 0
    # We scan commands at brace depth 0 (relative), but arguments can contain commands? rarely.
    token_re = re.compile(r'\\(Statex|State|For|If|Else|While|EndFor|EndIf|EndWhile)\b')
    matches = list(token_re.finditer(body))
    for idx, match in enumerate(matches):
        kw = match.group(1)
        start = match.end()
        nxt = matches[idx+1].start() if idx+1 < len(matches) else len(body)
        seg = body[start:nxt]
        # read arg for For/If/While
        cond = ''
        if kw in ('For','If','While'):
            arg, end = read_arg(seg, 0)
            cond = arg
            rest = seg[end:]
        else:
            rest = seg
        # separate Comment
        comment = None
        cm = find_command(rest, 'Comment')
        if cm:
            comment, a, z = cm
            rest = rest[:a] + rest[z:]
        line_labs, rest = extract_labels(rest)
        # determine effective label: if label came before next state belongs to this line
        if kw == 'EndFor' or kw == 'EndIf' or kw == 'EndWhile':
            level = max(0, level - 1)
            for l in line_labs:
                lm.setdefault(l, {"kind":"line","num":str(lineno),"chap":chapnum})
            continue
        if kw in ('For','If','Else','While'):
            if kw in ('For','If','While'):
                lineno += 1
                for l in line_labs: lm[l] = {"kind":"line","num":str(lineno),"chap":chapnum}
                lines.append({"kw": kw, "cond": cond, "text": "", "comment": comment, "level": level, "num": lineno, "labels": line_labs})
                level += 1
            else: # Else
                lines.append({"kw": "Else", "cond": "", "text": "", "comment": comment, "level": max(0, level-1), "num": None, "labels": line_labs})
            continue
        if kw == 'Statex':
            lines.append({"kw": kw, "cond": "", "text": rest.strip(), "comment": comment, "level": level, "num": None, "labels": line_labs})
            continue
        if kw == 'State':
            lineno += 1
            for l in line_labs: lm[l] = {"kind":"line","num":str(lineno),"chap":chapnum}
            lines.append({"kw": kw, "cond": "", "text": rest.strip(), "comment": comment, "level": level, "num": lineno, "labels": line_labs})
            continue
    return {"num": f"{chapnum}.{algnum}", "caption": cap or "", "labels": labs, "lines": lines}

# ---------------- batch pandoc conversion ----------------
def preprocess_for_pandoc(s, lm, part_labels):
    s = rewrite_refs(s, lm, part_labels)
    s = s.replace(r'\begin{blockarray}', r'\begin{pmatrix}').replace(r'\end{blockarray}', r'\end{pmatrix}')
    s = s.replace(r'\begin{block}', '').replace(r'\end{block}', '')
    s = clean_common(s)
    return s

def pandoc_convert_body(tex_body, workdir):
    master = "\\input{" + PREAMBLE.as_posix() + "}\n\\begin{document}\n" + tex_body + "\n\\end{document}\n"
    fp = workdir / "master.tex"
    fp.write_text(master, encoding="utf-8")
    res = subprocess.run(["pandoc", "-f", "latex", "-t", "typst", "--wrap=none", str(fp)], capture_output=True, text=True, encoding="utf-8")
    if res.returncode != 0:
        raise RuntimeError("pandoc failed: " + res.stderr[:2000])
    out = res.stdout
    # strip preamble artifact
    out = re.sub(r'^\\\[SUBALG\\\]IndentEndIndent~\s*\n?', '', out)
    return out, res.stderr

def pandoc_snippets(snippets, workdir):
    """snippets: list of LaTeX strings. Return list of Typst strings."""
    if not snippets: return []
    parts = ["\\input{" + PREAMBLE.as_posix() + "}\n\\begin{document}\n"]
    for i, s in enumerate(snippets):
        parts.append(f"\n\n⟦SEP:{i}⟧\n\n{s}\n")
    parts.append("\n\\end{document}\n")
    fp = workdir / "snippets.tex"
    fp.write_text(''.join(parts), encoding="utf-8")
    res = subprocess.run(["pandoc", "-f", "latex", "-t", "typst", "--wrap=none", str(fp)], capture_output=True, text=True, encoding="utf-8")
    if res.returncode != 0:
        raise RuntimeError("pandoc snippets failed: " + res.stderr[:2000])
    out = res.stdout
    out = re.sub(r'^\\\[SUBALG\\\]IndentEndIndent~\s*\n?', '', out)
    pieces = re.split(r'⟦SEP:(\d+)⟧', out)
    # pieces: [pre, idx, text, idx, text...]
    result = {}
    for k in range(1, len(pieces)-1, 2):
        idx = int(pieces[k]); txt = pieces[k+1].strip()
        result[idx] = txt
    return [result.get(i, "") for i in range(len(snippets))], res.stderr

# ---------------- Typst rendering helpers ----------------
def typst_escape_label_anchor(lab):
    return f"<{lab}>" if lab else ""

def render_figure_spec(spec, caption_typ, subcaps=None):
    out = []
    def img_code(im, width_override=None):
        w = im["width"]
        if width_override:
            w = width_override
        if isinstance(w, tuple) and w[0] == 'scale':
            sc = w[1]
            # compute natural width via pdfinfo-like using pymupdf if available
            p = PROJ / im["path"]
            pts = 300.0
            try:
                import fitz
                doc = fitz.open(str(p))
                pts = min(doc[0].rect.width * sc, 430.0)
                doc.close()
            except Exception:
                pts = 430.0 * min(sc, 1.0)
            return f'#image("{im["path"]}", width: {round(pts,1)}pt)'
        return f'#image("{im["path"]}", width: {w})'
    def caption_block(num, cap):
        return f'#align(center)[#text(size: 10pt)[*图 {num}* #h(0.4em) {cap}]]'
    def label_anchors(labs):
        return ' '.join(f'<{l}>' for l in labs if l)
    if spec["kind"] == "single":
        imgs = spec["images"]
        if len(imgs) == 1:
            body = f'#align(center)[{img_code(imgs[0], "88%" if imgs[0]["width"] == "100%" else None)}]'
        else:
            cols = ', '.join(f'[{img_code(im, "100%")}]' for im in imgs)
            body = f'#grid(columns: {len(imgs)}, align: center, column-gutter: 0.6em, {cols})'
        out.append("#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[\n" + body + "\n#v(0.35em)\n" + caption_block(spec["num"], caption_typ) + "\n] " + label_anchors(spec["labels"]))
    elif spec["kind"] == "subfigs":
        # grid 2 columns with subfigures
        cells = []
        for i, sub in enumerate(spec["subfigs"]):
            sc = subcaps[i] if subcaps else (sub.get("caption") or "")
            ims = sub["images"]
            imcode = img_code(ims[0], "100%") if ims else ""
            letter = chr(ord('a') + i)
            labs = label_anchors(sub.get("labels", []))
            cells.append(f'[#align(center)[{imcode}]\n#align(center)[#text(size: 9pt)[({letter}) {sc}]] {labs}]')
        n = 2 if len(cells) > 1 else 1
        body = f'#grid(columns: {n}, align: center, column-gutter: 1em, row-gutter: 0.8em, ' + ', '.join(cells) + ')'
        out.append("#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[\n" + body + "\n#v(0.45em)\n" + caption_block(spec["num"], caption_typ) + "\n] " + label_anchors(spec["labels"]))
    elif spec["kind"] == "minigrid":
        cells = []
        for it in spec["items"]:
            cap = caption_typ[it["num"]] if isinstance(caption_typ, dict) else it.get("caption", "")
            im = it["images"][0]
            cells.append(f'[#align(center)[{img_code(im, "100%")}]\n#v(0.3em)\n#align(center)[#text(size: 9.5pt)[*图 {it["num"]}* #h(0.4em) {cap}]] {label_anchors(it["labels"])}]')
        n = 2 if len(cells) > 1 else 1
        out.append("#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[\n" + f'#grid(columns: {n}, align: center, column-gutter: 1.2em, ' + ', '.join(cells) + ')\n]')
    return '\n'.join(out)

def render_box_marker(content):
    """Replace #block[ ⟦BOXSTART:...⟧TITLE⟦ENDTITLE⟧ body ] with #thmbox ..."""
    kindmap_zh = {"def":"定义","prop":"命题","thm":"定理","cor":"推论","lem":"引理","exm":"例","rem":"注"}
    token = "⟦BOXSTART:"
    while True:
        idx = content.find(token)
        if idx < 0: break
        # find nearest preceding "#block["
        bstart = content.rfind("#block[", 0, idx)
        if bstart < 0:
            content = content[:idx] + content[idx+len(token):]
            continue
        # parse header line until ⟦ENDTITLE⟧
        endtitle = content.find("⟦ENDTITLE⟧", idx)
        if endtitle < 0: break
        header = content[idx+len(token):endtitle]
        parts = header.split(":", 3)
        if len(parts) < 4:
            break
        bkind, num, lab = parts[0], parts[1], parts[2] + (":" + parts[3] if len(parts) > 3 else "")
        # Actually format type:num:label where label contains colons. split first 2 colons:
        h2 = header.split(":", 2)
        bkind, num, lab = h2[0], h2[1], (h2[2] if len(h2)>2 else "")
        # title is after endtitle until newline? Wait marker format: type:num:label⟧TITLE⟦ENDTITLE
        # We put label before ⟦ENDTITLE? In preprocess: ⟦BOXSTART:type:num:lab⟧TITLE⟦ENDTITLE!
        pass
    return content

# simpler box replace: parse marker format ⟦BOXSTART:kind:num:lab⟧TITLE⟦ENDTITLE⟧
def replace_boxes(content):
    out = content
    while True:
        idx = out.find("⟦BOXSTART:")
        if idx < 0: break
        # find block start
        bstart = out.rfind("#block[", 0, idx)
        if bstart < 0:
            out = out[:idx] + out[idx+len("⟦BOXSTART:"):]
            continue
        # closing bracket for #block[
        # balanced bracket scanning from bstart+len('#block[')
        p = bstart + len('#block[') - 1  # at '['
        depth = 0; j = p; in_str = False; in_math = False
        while j < len(out):
            c = out[j]
            if in_math:
                if c == '\\':
                    j += 2
                    continue
                if c == '$':
                    in_math = False
                j += 1
                continue
            if in_str:
                if c == '\\':
                    j += 2
                    continue
                if c == '"':
                    in_str = False
                j += 1
                continue
            if c == '\\':
                j += 2
                continue
            if c == '"':
                in_str = True
            elif c == '$':
                in_math = True
            elif c == '[':
                depth += 1
            elif c == ']':
                depth -= 1
                if depth == 0:
                    break
            j += 1
        block = out[bstart:j+1]
        # parse header
        mt = re.search(r'⟦BOXSTART:([^⟧]+)⟧(.*?)⟦ENDTITLE⟧', block, re.S)
        if not mt:
            # remove marker
            out = block.replace("⟦BOXSTART:", "", 1)
            out = out[:bstart] + out[bstart:] # fallback
            break
        header = mt.group(1)
        # header = kind:num:label
        hparts = header.split(":", 2)
        bkind = hparts[0]; num = hparts[1] if len(hparts)>1 else ""; lab = (hparts[2] if len(hparts)>2 else "").replace('\\_', '_')
        title = mt.group(2).strip()
        body_start = bstart + len("#block[")
        inner = out[body_start:j]  # inside brackets
        # remove header marker + title from inner
        inner = re.sub(r'⟦BOXSTART:[^⟧]+⟧.*?⟦ENDTITLE⟧', '', inner, count=1, flags=re.S)
        # remove duplicate labels inside body (we attach after)
        labs = [x.strip() for x in lab.split(',') if x.strip()]
        for _l in labs:
            inner = inner.replace(f"<{_l}>", "", 1)
        inner = inner.strip()
        zh_kind = {"def":"定义","prop":"命题","thm":"定理","cor":"推论","lem":"引理","exm":"例","rem":"注"}.get(bkind, bkind)
        # Split title + body: put title as bold at start with period
        full = f'#thmbox("{zh_kind}", "{num}")[\n#strong[{title}]#h(0.5em) {inner}\n]'
        if labs:
            full += f' <{labs[0]}>'
            for _extra in labs[1:]:
                full += f'\n#box(width: 0pt)[] <{_extra}>'
        out = out[:bstart] + full + out[j+1:]
    return out

def replace_simple_markers(content, key, rendered):
    for i, rep in enumerate(rendered):
        content = content.replace(f"⟦{key}:{i}⟧", rep)
    return content

def replace_refs_final(content):
    def repl(m):
        key = m.group(1).replace('\\_', '_'); disp = m.group(2)
        return f'#link(<{key}>)[{disp}]'
    content = re.sub(r'⟦REF\|([^|⟧]+)\|([^⟧]*)⟧', repl, content)
    return content

# ---------------- main chapter conversion ----------------
_GLOBAL_LM = None

def build_global_lm(use_orig=False):
    """Label map covering every chapter, so cross-chapter references resolve."""
    global _GLOBAL_LM
    if _GLOBAL_LM is not None and not use_orig:
        return _GLOBAL_LM
    merged = {}
    for num, key, src_rel, zh_file, title_zh, pid in CHAPTERS:
        zh_path = ZH / zh_file
        tex = (RAW / src_rel).read_text(encoding='utf-8') if (use_orig or not zh_path.exists()) else zh_path.read_text(encoding='utf-8')
        for lab, entry in build_label_map(tex, num).items():
            merged.setdefault(lab, entry)
    _GLOBAL_LM = merged
    return merged

def convert_chapter(num, key, src_rel, zh_file, title_zh, part_id, use_orig=False, verbose=True):
    zh_path = ZH / zh_file
    if use_orig or not zh_path.exists():
        # translate structure only; use original text for testing
        tex = (RAW / src_rel).read_text(encoding='utf-8')
    else:
        tex = zh_path.read_text(encoding='utf-8')
    # strip database/comment lines? keep
    # chapter header
    ch_label = None
    m = re.search(r'\\chapter(\*?)\s*', tex)
    chap_star = False
    if m:
        chap_star = bool(m.group(1))
        title, end = read_arg(tex, m.end())
        # find label immediately after chapter
        rest = tex[end:end+250]
        lm_m = re.search(r'\\label\{([^}]+)\}', rest)
        if lm_m: ch_label = lm_m.group(1)
        body = tex[:m.start()] + tex[end:]
    else:
        body = tex
    # Build full label map from original body (with chapter labels)
    lm = build_label_map(tex, num)
    for lab, entry in build_global_lm(use_orig).items():
        lm.setdefault(lab, entry)
    if ch_label:
        lm[ch_label] = {"kind":"chap","num":str(num),"chap":num}
    part_labels = {v[0]: v[1] for v in PARTS.values()}
    # tmp workdir
    tmpdir = ROOT / "work/typst/diffprog/tmp" / f"ch{num:02d}"
    tmpdir.mkdir(parents=True, exist_ok=True)

    snippets = []  # list of latex strings to convert
    snippet_map = {}  # id -> (kind, payload)

    def add_snip(latex, kind, payload):
        idx = len(snippets)
        snippets.append(latex)
        snippet_map[idx] = (kind, payload)
        return idx

    # 1. extract algorithms
    algo_specs = []
    alg_i = 0
    # iterate matches and replace
    pattern_alg = re.compile(r'\\begin\{algorithm\}(\[[^\]]*\])?(.*?)\\end\{algorithm\}', re.S)
    def repl_alg(m):
        nonlocal alg_i
        content = m.group(2)
        alg_i += 1
        spec = parse_algorithm_block(content, num, alg_i, lm)
        # convert caption & line contents later
        algo_specs.append(spec)
        return f"\n\n⟦ALGOBLOCK:{len(algo_specs)-1}⟧\n\n"
    body = pattern_alg.sub(repl_alg, body)

    # 2. extract figures
    fig_specs = []
    fig_i = [0]
    pattern_fig = re.compile(r'\\begin\{(figure\*?)\}(.*?)\\end\{\1\}', re.S)
    def repl_fig(m):
        content = m.group(2)
        specs, nextn = parse_figure_block(content, num, fig_i[0])
        fig_i[0] = nextn
        idx = len(fig_specs)
        fig_specs.append({"specs": specs, "id": idx})
        return f"\n\n⟦FIGBLOCK:{idx}⟧\n\n"
    body = pattern_fig.sub(repl_fig, body)

    # 3. extract tables
    table_specs = []
    tab_i = [0]
    pattern_tab = re.compile(r'\\begin\{(table\*?)\}(.*?)\\end\{\1\}', re.S)
    def repl_tab(m):
        content = m.group(2)
        tab_i[0] += 1
        spec = parse_table_block(content, num, tab_i[0])
        idx = len(table_specs); table_specs.append(spec)
        return f"\n\n⟦TABLEBLOCK:{idx}⟧\n\n"
    body = pattern_tab.sub(repl_tab, body)

    # 4. extract numbered equations/aligns globally (including inside boxes)
    eq_specs = []
    eq_counter = [0]
    pattern_eq = re.compile(r'\\begin\{(equation|align)\}(.*?)\\end\{\1\}', re.S)
    def repl_eq(m):
        env, b = m.group(1), m.group(2)
        labs = re.findall(r'\\label\{([^}]+)\}', b)
        use_num = None
        if labs:
            # use number from label map
            eq_counter[0] += 1
            use_num = eq_counter[0]
        else:
            if '\\nonumber' in b and '\\tag' not in b:
                use_num = None
            elif '\\tag' in b:
                use_num = None
            else:
                eq_counter[0] += 1; use_num = None if env == 'align' else eq_counter[0]
        spec = parse_equation_block(env, b, num, use_num)
        # recompute number from lm if label
        if labs and labs[0] in lm:
            spec["num_display"] = lm[labs[0]]["num"]
        else:
            spec["num_display"] = f"{num}.{eq_counter[0]}" if use_num else None
        idx = len(eq_specs); eq_specs.append(spec)
        return f"\n\n⟦EQBLOCK:{idx}⟧\n\n"
    body = pattern_eq.sub(repl_eq, body)

    # 5. preprocess boxes into BOXMETA with markers
    box_counters = defaultdict(int)
    def repl_box(m):
        bkind = m.group(1)
        p = m.end()
        title, p2 = read_arg(m.group(0), 0)  # not used
        # parse directly from current match string
        s_local = m.group(0)
        bm = re.match(r'\\begin\{box' + bkind + r'\}\s*', s_local)
        title, p3 = read_arg(s_local, bm.end())
        inner = s_local[p3:s_local.rfind('\\end{box' + bkind + '}')]
        box_counters[bkind] += 1
        all_labs = re.findall(r'\\label\{([^}]+)\}', inner)
        lbl = all_labs[0] if all_labs else None
        inner = re.sub(r'\\label\{[^}]+\}', '', inner)
        if lbl and lbl in lm:
            numstr = lm[lbl]["num"]
        elif all_labs and all_labs[-1] in lm:
            numstr = lm[all_labs[-1]]["num"]
        else:
            numstr = f"{num}.{box_counters[bkind]}"
        labfield = ','.join(all_labs)
        return f"\\begin{{BOXMETA}}{{⟦BOXSTART:{bkind}:{numstr}:{labfield}⟧{title}⟦ENDTITLE⟧}}\n{inner}\n\\end{{BOXMETA}}"
    body = re.sub(r'\\begin\{box(def|prop|thm|cor|lem|exm|rem)\}.*?\\end\{box\1\}', repl_box, body, flags=re.S)

    # 6. rewrite refs globally and clean
    body = rewrite_refs(body, lm, part_labels)
    body = preprocess_for_pandoc(body, {}, {})  # refs already done; just cleanup (rewrite_refs no patterns left)
    # 7. main pandoc
    main_typ, main_err = pandoc_convert_body(body, tmpdir)

    # 8. snippets: convert figure captions, subfigure captions, table tabulars, equation bodies, algorithm lines
    snip_defs = []  # (idx, kind, ref)
    # figure captions
    for fg in fig_specs:
        for spec in fg["specs"]:
            if spec["kind"] == "subfigs":
                # main caption
                si = add_snip(spec["caption"], "figcap", ("main", len(fig_specs), fg["id"], spec["num"]))
                spec["_cap_snip"] = si
                for sub in spec["subfigs"]:
                    if sub.get("caption"):
                        sub["_cap_snip"] = add_snip(sub["caption"], "subcap", None)
                # subfigure has no caption text in spec stored? handled by snip
            elif spec["kind"] == "minigrid":
                for it in spec["items"]:
                    it["_cap_snip"] = add_snip(it["caption"], "minicap", None)
            else:
                spec["_cap_snip"] = add_snip(spec["caption"], "cap", None)
    # table tabulars
    for spec in table_specs:
        spec["_tab_snip"] = add_snip(spec["tabular"], "tabular", None)
        spec["_cap_snip"] = add_snip(spec["caption"], "tabcap", None)
    # equations
    for spec in eq_specs:
        spec["_eq_snip"] = add_snip("\\[\n\\begin{aligned}\n" + spec["latex"] + "\n\\end{aligned}\n\\]", "eq", None)
    # algorithms: caption + line content + comments
    for spec in algo_specs:
        spec["_cap_snip"] = add_snip(spec["caption"], "algcap", None)
        for line in spec["lines"]:
            if line["kw"] in ('For','If','While'):
                line["_arg_snip"] = add_snip(line["cond"], "algarg", None)
            elif line["text"]:
                line["_text_snip"] = add_snip(line["text"], "algtext", None)
            else:
                line["_text_snip"] = None
            if line.get("comment"):
                line["_com_snip"] = add_snip(line["comment"], "algcom", None)
    # preprocess snippets for refs/cleanup; refs already? captions extracted after global rewrite! So rewrite refs in snippets now.
    conv_snips = []
    for s in snippets:
        s2 = rewrite_refs(s, lm, part_labels)
        s2 = preprocess_for_pandoc(s2, {}, {})
        conv_snips.append(s2)
    snip_out, snip_err = pandoc_snippets(conv_snips, tmpdir)

    # 9. build rendered constructs
    # figure rendering
    rendered_fig = []
    for fg in fig_specs:
        parts_out = []
        for spec in fg["specs"]:
            if spec["kind"] == "subfigs":
                cap_typ = snip_out[spec["_cap_snip"]]
                subcaps = []
                for sub in spec["subfigs"]:
                    sc = snip_out[sub["_cap_snip"]] if "_cap_snip" in sub else (sub.get("caption") or "")
                    # strip surrounding quotes? leave
                    subcaps.append(sc)
                parts_out.append(render_figure_spec(spec, cap_typ, subcaps))
            elif spec["kind"] == "minigrid":
                capdict = {it["num"]: snip_out[it["_cap_snip"]] for it in spec["items"]}
                parts_out.append(render_figure_spec(spec, capdict))
            else:
                cap_typ = snip_out[spec["_cap_snip"]]
                parts_out.append(render_figure_spec(spec, cap_typ))
        rendered_fig.append('\n\n'.join(parts_out))

    # tables
    rendered_tab = []
    for spec in table_specs:
        tab_typ = snip_out[spec["_tab_snip"]]
        # strip outer #figure(... kind: table)
        m = re.search(r'#figure\(\s*(align\(center\)\[#table\(.*?\)\])\s*,?\s*kind:\s*table\s*\)', tab_typ, re.S)
        inner = ('#' + m.group(1)) if m else tab_typ
        # ensure align center wrapper not needed inside our block
        cap_typ = snip_out[spec["_cap_snip"]]
        labs = ' '.join(f'<{l}>' for l in spec["labels"] if l)
        rendered_tab.append(f'''#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 {spec["num"]}* #h(0.4em) {cap_typ}]]
#v(0.4em)
#align(center)[{inner}]
] {labs}''')

    # equations
    rendered_eq = []
    for spec in eq_specs:
        raw = snip_out[spec["_eq_snip"]]
        # extract math between first $ and last $
        i0 = raw.find('$'); i1 = raw.rfind('$')
        math = raw[i0:i1+1] if i0 >= 0 and i1 > i0 else raw
        labs = ' '.join(f'<{l}>' for l in spec["labels"] if l)
        if spec.get("num_display"):
            rendered_eq.append(f'#eqblock("({spec["num_display"]})", {math}) {labs}')
        else:
            rendered_eq.append(f'#block(width: 100%, above: 0.6em, below: 0.6em)[#align(center)[{math}]] {labs}')

    # algorithms
    rendered_algo = []
    for spec in algo_specs:
        cap_typ = snip_out[spec["_cap_snip"]]
        rows = []
        for line in spec["lines"]:
            lvl = line["level"]
            kw = line["kw"]
            if kw in ('For','If','While'):
                arg = snip_out[line["_arg_snip"]]
                # strip surrounding $? keep math
                display = {"For": f"*对于* {arg} *执行：*", "If": f"*如果* {arg} *则：*", "While": f"*当* {arg} *时：*"}[kw]
            elif kw == 'Else':
                display = "*否则：*"
            elif kw == 'Statex':
                txt = snip_out[line["_text_snip"]] if line.get("_text_snip") is not None else ""
                display = txt
            else:
                txt = snip_out[line["_text_snip"]] if line.get("_text_snip") is not None else ""
                display = txt
            if line.get("comment"):
                com = snip_out[line["_com_snip"]]
                display += f" #h(0.8em) #text(size: 9pt)[▷ {com}]"
            for l in line.get("labels", []):
                display += f" <{l}>"
            numstr = str(line["num"]) if line["num"] is not None else ""
            content_cell = f"#pad(left: {round(lvl*1.25,2)}em)[{display}]"
            rows.append(f"    [{numstr}], [{content_cell}],")
        rows_typ = "\n".join(rows)
        labs = ' '.join(f'<{l}>' for l in spec["labels"] if l)
        rendered_algo.append(f'''#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 {spec["num"]}* #h(0.8em) {cap_typ}],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
{rows_typ}
)
] {labs}''')

    # 10. postprocess main typ
    typ = main_typ
    # shift pandoc headings down one level (chapter is level 1, section -> level 2)
    lines = typ.split('\n')
    shifted = []
    for ln in lines:
        if re.match(r'^=+ ', ln):
            shifted.append('=' + ln)
        else:
            shifted.append(re.sub(r'#heading\(level:\s*(\d+)', lambda m: '#heading(level: ' + str(int(m.group(1))+1), ln))
    typ = '\n'.join(shifted)
    # boxes
    typ = replace_boxes(typ)
    # proof English
    typ = typ.replace("#emph[Proof.]", "#strong[证明.]")
    typ = typ.replace("#emph[Proof] ", "#strong[证明.] ")
    # placeholder blocks: pandoc may wrap them? They appear on own line text; replace
    for idx, rep in enumerate(rendered_fig):
        typ = typ.replace(f"⟦FIGBLOCK:{idx}⟧", rep)
    for idx, rep in enumerate(rendered_tab):
        typ = typ.replace(f"⟦TABLEBLOCK:{idx}⟧", rep)
    for idx, rep in enumerate(rendered_eq):
        typ = typ.replace(f"⟦EQBLOCK:{idx}⟧", rep)
    for idx, rep in enumerate(rendered_algo):
        typ = typ.replace(f"⟦ALGOBLOCK:{idx}⟧", rep)
    typ = replace_refs_final(typ)
    # resolve any standalone images not inside figure environments
    typ = re.sub(r'image\("chapters/([^"]+)"', lambda m: 'image("' + resolve_image('chapters/' + m.group(1)) + '"', typ)
    typ = typ.replace('times.circle', 'times.o').replace('plus.circle', 'plus.o').replace('minus.circle', 'minus.o').replace('eq.circle', 'eq.o').replace('dot.circle', 'dot.c')
    typ = typ.replace(' sect ', ' inter ').replace('$sect$', '$inter$')
    typ = re.sub(r'(?<![A-Za-z])sect(?![A-Za-z])', 'inter', typ)
    # remove leftover raw markers / cleanup
    typ = typ.replace("⟦ENDTITLE⟧", "")
    # drop empty #block wrappers? no
    # add title heading at top
    if key == 'notation':
        heading = f'#heading(level: 1, numbering: none)[{title_zh}] ' + (f'<{ch_label}>' if ch_label else '')
    else:
        heading = f'= {title_zh}\n' + (f'<{ch_label}>' if ch_label else '')
    # remove duplicate chapter label line in body? likely top body started with \label{chap:...}; pandoc outputs <label> alone at start; strip if duplicate
    if ch_label:
        typ = typ.lstrip()
        if typ.startswith(f'<{ch_label}>'):
            typ = typ[len(f'<{ch_label}>'):].lstrip()
    typ = '#import "../template.typ": *\n\n' + heading + "\n\n" + typ.strip() + "\n"
    # clean heading levels? pandoc section -> == (level 2), good.
    # clean the algorithm placeholders often surrounded by blank lines; okay.
    if verbose:
        print(f"ch{num:02d} {key}: fig_specs={len(fig_specs)} table={len(table_specs)} eq={len(eq_specs)} algo={len(algo_specs)} chars={len(typ)}")
        if main_err.strip():
            errs = [l for l in main_err.splitlines() if 'Could not convert' in l]
            if errs: print("  main warnings:", len(errs))
            for l in errs[:3]: print("   ", l[:160])
        if snip_err.strip():
            errs = [l for l in snip_err.splitlines() if 'Could not convert' in l]
            if errs:
                print("  snippet warnings:", len(errs))
                for l in errs[:3]: print("   ", l[:160])
    # write
    OUT.mkdir(parents=True, exist_ok=True)
    outpath = OUT / f"ch{num:02d}_{key}.typ"
    outpath.write_text(typ, encoding="utf-8")
    return outpath, lm

def build_frontmatter():
    OUT.mkdir(parents=True, exist_ok=True)
    # abstract
    abs_tex = (ZH / "abstract.tex").read_text(encoding='utf-8') if (ZH/"abstract.tex").exists() else (RAW/"abstract.tex").read_text(encoding='utf-8')
    tmp = ROOT / "work/typst/diffprog/tmp/front"; tmp.mkdir(parents=True, exist_ok=True)
    abs_typ, _ = pandoc_convert_body(clean_common(abs_tex), tmp)
    (OUT / "abstract.typ").write_text(abs_typ.strip() + "\n", encoding='utf-8')
    # acknowledgement
    ack_tex = (ZH / "ack.tex").read_text(encoding='utf-8') if (ZH/"ack.tex").exists() else (RAW/"ack.tex").read_text(encoding='utf-8')
    m = re.search(r'\\chapter\*?\{([^}]*)\}', ack_tex)
    ack_title = "致谢"
    if m:
        ack_tex = ack_tex[:m.start()] + ack_tex[m.end():]
        # if translated keep title
        if any('\u4e00' <= c <= '\u9fff' for c in m.group(1)): ack_title = m.group(1)
    ack_typ, _ = pandoc_convert_body(clean_common(ack_tex), tmp)
    (OUT / "ack.typ").write_text(f'#heading(level: 1, numbering: none)[{ack_title}]\n\n' + ack_typ.strip() + "\n", encoding='utf-8')
    print("frontmatter built")

def build_parts():
    parts_dir = PROJ / "parts"; parts_dir.mkdir(parents=True, exist_ok=True)
    bypart = defaultdict(list)
    for item in CHAPTERS:
        bypart[item[5]].append(item)
    for pid, items in bypart.items():
        lab, p1, p2 = PARTS[pid]
        lines = ['#import "../template.typ": *', '']
        if pid != 0:
            lines.append(f'#part-page("{p1}", "{p2}") <{lab}>')
            lines.append('')
        for num, key, src_rel, zh, title, part in items:
            lines.append(f'#include "../chapters/ch{num:02d}_{key}.typ"')
            lines.append('')
        (parts_dir / f"part{pid}.typ").write_text("\n".join(lines), encoding='utf-8')
    print("parts built")

def main():
    args = sys.argv[1:]
    use_orig = '--orig' in args
    nums = [int(a) for a in args if a.isdigit()]
    build_frontmatter()
    for item in CHAPTERS:
        num, key, src_rel, zh_file, title_zh, pid = item
        if nums and num not in nums: continue
        if key == 'notation': continue
        convert_chapter(num, key, src_rel, zh_file, title_zh, pid, use_orig=use_orig)

if __name__ == '__main__':
    main()
