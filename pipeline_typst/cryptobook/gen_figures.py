# -*- coding: utf-8 -*-
"""把参考译本中的 TikZ 插图转换为 CeTZ 代码，生成 figures.typ。"""
import os, re, glob, math, subprocess, tempfile
REF = r'E:/Translate/work/typst/cryptobook/raw/ref-zh'
OUT = r'E:/Translate/pipeline_typst/cryptobook'
PT = 0.0352778  # cm per pt

# ---------- 收集 figure 标签 -> 子图文件列表 ----------
def collect_figures():
    mp = {}
    for f in glob.glob(os.path.join(REF, 'chapters/**/*.tex'), recursive=True):
        s = open(f, encoding='utf-8').read()
        for m in re.finditer(r'\\begin\{figure\*?\}(.*?)\\end\{figure\*?\}', s, re.S):
            blk = m.group(1)
            files = re.findall(r'\\input\{(figures/[^}]+)\}', blk)
            if not files: continue
            labs = re.findall(r'\\label\{([^}]+)\}', blk)
            if labs:
                mp[labs[-1]] = files
            # 子图标签
            for sm in re.finditer(r'\\subfigure(?:\[[^\]]*\])?\{(.*?)\}', blk, re.S):
                sub = sm.group(1)
                sl = re.search(r'\\label\{([^}]+)\}', sub)
                sf = re.findall(r'\\input\{(figures/[^}]+)\}', sub)
                if sl and sf:
                    mp[sl.group(1)] = sf
    return mp

# ---------- 数学表达式批量转换为 Typst ----------
def convert_math_batch(exprs):
    """exprs: list of LaTeX math (without $). 返回等长列表 Typst 数学（含 $）."""
    if not exprs: return []
    uniq = []
    seen = {}
    for e in exprs:
        e = e.strip()
        if e not in seen:
            seen[e] = len(uniq); uniq.append(e)
    md = '\n\n'.join('$' + e + '$' for e in uniq)
    p = subprocess.run(['pandoc', '-f', 'markdown', '-t', 'typst'], input=md, capture_output=True, text=True, encoding='utf-8')
    paras = [x.strip() for x in p.stdout.split('\n\n') if x.strip()]
    conv = {}
    if len(paras) != len(uniq):
        # 回退：逐个转换
        for e in uniq:
            r = subprocess.run(['pandoc', '-f', 'markdown', '-t', 'typst'], input='$'+e+'$', capture_output=True, text=True, encoding='utf-8')
            conv[e] = r.stdout.strip() or ('$' + e + '$')
    else:
        for e, t in zip(uniq, paras):
            conv[e] = t.strip()
    # 清理 Pandoc 在 Typst 数学中的多余转义
    for k, v in list(conv.items()):
        v = v.replace(r'\(', '(').replace(r'\)', ')').replace(r'\[', '[').replace(r'\]', ']')
        v = v.replace('\\,', ',').replace('\\;', ';')
        v = re.sub(r'\\#', '#', v)
        v = re.sub(r'#scale\([^)]*\)\[([^\]]*)\]', r'\1', v)
        conv[k] = v
    return [conv[e.strip()] for e in exprs]

# ---------- 读取 TikZ 并解析 ----------
def get_brace(s, i):
    """s[i]=='{'，返回 (内容, 结束位置后一位)。"""
    depth = 0; j = i
    while j < len(s):
        if s[j] == '{': depth += 1
        elif s[j] == '}':
            depth -= 1
            if depth == 0: return s[i+1:j], j+1
        j += 1
    return s[i+1:], len(s)

def parse_coord(txt):
    m = re.match(r'\s*\(?\s*(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)\s*\)?', txt)
    if not m: return None
    return float(m.group(1)), float(m.group(2))

def parse_tikz(path):
    s = open(path, encoding='utf-8').read()
    # 去注释
    s = re.sub(r'(?m)%.*$', '', s)
    m = re.search(r'\\begin\{tikzpicture\}(\[[^\]]*\])?(.*?)\\end\{tikzpicture\}', s, re.S)
    if not m: return None
    opts = m.group(1) or ''
    body = m.group(2)
    def optnum(name, default):
        mm = re.search(name + r'\s*=\s*(-?\d+(?:\.\d+)?)', opts)
        return float(mm.group(1)) if mm else default
    xu = optnum('x', 1.0); yu = optnum('y', 1.0)
    xs = optnum('xscale', 1.0); ys = optnum('yscale', 1.0)
    sx = xu * xs * PT; sy = yu * ys * PT
    # 拆分命令（以 ; 结尾）
    cmds = []
    buf = ''; depth = 0
    for ch in body:
        buf += ch
        if ch == '{': depth += 1
        elif ch == '}': depth -= 1
        elif ch == ';' and depth == 0:
            cmds.append(buf[:-1].strip()); buf = ''
    if buf.strip(): cmds.append(buf.strip())
    items = []  # ('line', pts, opts) / ('node', x,y,opts,text)
    math_exprs = []
    for cmd in cmds:
        mm = re.match(r'\\(draw|path|fill|node)\b(.*)', cmd, re.S)
        if not mm: continue
        kind = mm.group(1); rest = mm.group(2)
        # 收集开头连续的 [...] 选项
        allopts = ''
        while True:
            r = rest.lstrip()
            if r.startswith('['):
                depth = 0; j = 0
                while j < len(r):
                    if r[j] == '[': depth += 1
                    elif r[j] == ']':
                        depth -= 1
                        if depth == 0: break
                    j += 1
                allopts += ' ' + r[1:j]
                rest = r[j+1:]
            else:
                rest = r; break
        # 节点：形如 (x,y) node [..] {text}
        if 'node' in rest:
            nm = re.match(r'\s*\(([^)]+)\)\s*node\b', rest)
            if nm:
                pt = parse_coord(nm.group(1))
                after = rest[nm.end():]
                nopts = ''
                while True:
                    a = after.lstrip()
                    if a.startswith('['):
                        depth=0; j=0
                        while j < len(a):
                            if a[j]=='[': depth+=1
                            elif a[j]==']':
                                depth-=1
                                if depth==0: break
                            j+=1
                        nopts += ' ' + a[1:j]; after = a[j+1:]
                    else: after = a; break
                after = after.lstrip()
                if after.startswith('{'):
                    text, _ = get_brace(after, 0)
                else:
                    # 无花括号文本
                    text = after.strip()
                if pt:
                    items.append(('node', pt[0]*sx, pt[1]*sy, allopts+' '+nopts, text))
                    for mm2 in re.finditer(r'\$([^$]+)\$', text):
                        math_exprs.append(mm2.group(1))
                continue
            # 没有前置坐标的 node（如 edge node），跳过
            continue
        if kind == 'path':
            continue
        # 路径：至少两个坐标
        coords = []
        for cm in re.finditer(r'\(([^()]*)\)', rest):
            pt = parse_coord(cm.group(1))
            if pt: coords.append((pt[0]*sx, pt[1]*sy))
        if len(coords) >= 2:
            # 线段/折线
            if 'cycle' in rest:
                allopts += ' cycle'
            items.append(('line', coords, allopts))
        elif len(coords) == 1 and 'circle' in rest:
            pass
    return items, math_exprs

def node_to_typst(text, math_map):
    # 处理文本中的 $...$ 数学；非数学文本直接作为内容输出
    out = []
    parts = text.split('$')
    for i, part in enumerate(parts):
        if i % 2 == 1:
            out.append(math_map.get(part.strip(), '$' + part + '$'))
        else:
            t = part
            t = re.sub(r'\\textbf\{([^{}]*)\}', r'\1', t)
            t = re.sub(r'\\emph\{([^{}]*)\}', r'_\1_', t)
            t = re.sub(r'\\textit\{([^{}]*)\}', r'_\1_', t)
            t = re.sub(r'\\texttt\{([^{}]*)\}', r'#raw("\1")', t)
            t = t.replace('\\ ', ' ').replace('\\,', ' ')
            t = t.replace(r'\_', '_').replace(r'\&', '&').replace(r'\%', '%')
            t = t.replace('{', '').replace('}', '')
            t = re.sub(r'\s+', ' ', t).strip()
            if t:
                t = t.replace('#', '\\#').replace('*', '\\*').replace('_', '\\_')
                out.append(t)
    return ''.join(out) if out else ''

def parse_color(opts):
    # fill={rgb, 255:red, 155; green, 155; blue, 155 }, fill opacity=1
    m = re.search(r'fill=\{rgb,\s*(\d+):red,\s*[;, ]\s*(\d+):green,\s*[;, ]\s*(\d+):blue[^}]*\}', opts)
    if m: return f'rgb({m.group(1)}, {m.group(2)}, {m.group(3)})'
    if 'fill=white' in opts: return 'white'
    if 'fill=black' in opts: return 'black'
    return None

def parse_draw_opts(opts):
    # 返回 (stroke_str, fill_str, mark_str, close_bool)
    stroke = []
    fill = parse_color(opts)
    mark = None
    if '[->]' in opts or '->' in opts.replace(' ', ''):
        mark = '(end: "stealth")'
    if '<-' in opts.replace(' ', ''):
        if mark: mark = '(start: "stealth", end: "stealth")'
        else: mark = '(start: "stealth")'
    # line width
    lw = re.search(r'line width\s*=\s*([\d.]+)pt', opts)
    thick = lw.group(1)+'pt' if lw else '0.7pt'
    dash = 'dash: "dashed", ' if 'dash' in opts else ''
    # 颜色
    col = re.search(r'color=\{rgb,\s*(\d+):red,\s*[;, ]\s*(\d+):green,\s*[;, ]\s*(\d+):blue[^}]*\}', opts)
    color = f'rgb({col.group(1)}, {col.group(2)}, {col.group(3)})' if col else 'black'
    if 'draw opacity=0' in opts.replace(' ', '') or 'draw=none' in opts.replace(' ', ''):
        stroke_s = 'none'
    else:
        stroke_s = f'(paint: {color}, thickness: {thick}, {dash})'
    return stroke_s, fill, mark

def items_to_cetz(items, math_map):
    lines = ['align(center, canvas({', '  import draw: *']
    # 找节点数量/大小，决定默认字号
    for it in items:
        if it[0] == 'line':
            _, coords, opts = it
            stroke_s, fill, mark = parse_draw_opts(opts)
            pts = ', '.join(f'({x:.3f}, {y:.3f})' for x, y in coords)
            close = 'close: true, ' if ('cycle' in opts or (len(coords) > 2 and coords[0] == coords[-1])) else ''
            args = []
            if stroke_s != 'none': args.append(f'stroke: {stroke_s}')
            else: args.append('stroke: none')
            if fill: args.append(f'fill: {fill}')
            if mark: args.append(f'mark: {mark}')
            lines.append(f'  line({pts}, {close}' + ', '.join(args) + ')')
        elif it[0] == 'node':
            _, x, y, opts, text = it
            anchor = 'center'
            am = re.search(r'anchor\s*=\s*(north west|north east|south west|south east|north|south|east|west|center)', opts)
            if am:
                anchor = am.group(1).replace(' ', '-')
            size = '9pt'
            if 'small' in opts: size = '8pt'
            if 'tiny' in opts: size = '6.2pt'
            if 'large' in opts: size = '10pt'
            content = node_to_typst(text, math_map)
            if not content: continue
            # 处理居中/左对齐
            align_opt = ''
            lines.append(f'  content(({x:.3f}, {y:.3f}), anchor: "{anchor}", text(size: {size}{align_opt})[{content}])')
    lines.append('}))')
    return '\n'.join(lines)

def main():
    figs = collect_figures()
    # 收集所有数学表达式
    all_math = []
    parsed = {}
    for lab, files in figs.items():
        its_list = []
        for frel in files:
            p = os.path.join(REF, frel + ('' if frel.endswith('.tex') else '.tex'))
            if not os.path.exists(p): continue
            res = parse_tikz(p)
            if res:
                its_list.append(res)
                all_math.extend(res[1])
        parsed[lab] = its_list
    math_map = {}
    if all_math:
        conv = convert_math_batch(all_math)
        for a, b in zip(all_math, conv):
            math_map[a.strip()] = b
    entries = []
    for lab, its_list in sorted(parsed.items()):
        blocks = []
        for items, _ in its_list:
            blocks.append(items_to_cetz(items, math_map))
        if len(blocks) == 1:
            code = blocks[0]
        elif len(blocks) > 1:
            cols = ', '.join(['1fr'] * len(blocks))
            code = f'grid(columns: ({cols},), column-gutter: 10pt, ' + ', '.join(blocks) + ')'
        else:
            continue
        entries.append(f'  "{lab}": {code},')
    out = ['// 由参考译本中的 TikZ 插图自动转换生成的 CeTZ 插图集合',
           '// 说明：坐标与图形结构对应原图；复杂的曲线图作了折线近似。',
           '#import "@preview/cetz:0.5.3": canvas, draw',
           '',
           '#let fig-map = (']
    out += entries
    out += [')', '']
    open(os.path.join(OUT, 'figures.typ'), 'w', encoding='utf-8').write('\n'.join(out))
    print('figures', len(entries), 'math', len(math_map))

if __name__ == '__main__':
    main()
