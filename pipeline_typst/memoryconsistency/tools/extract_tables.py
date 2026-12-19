# -*- coding: utf-8 -*-
"""从原书 PDF 中提取表格，生成 Typst table 代码（保留合并单元格与底色）。
用法：python tools/extract_tables.py <pdf> <out.json>
"""
import sys, json, re
import pymupdf

SPECIAL = {'\\': '\\\\', '#': '\\#', '$': '\\$', '[': '\\[', ']': '\\]',
           '*': '\\*', '_': '\\_', '<': '\\<', '@': '\\@', '`': '\\`'}

def esc(s):
    # 去掉连字符断行与多余空白
    s = s.replace('\u00ad', '')
    lines = [re.sub(r'\s+', ' ', l).strip() for l in s.splitlines()]
    lines = [l for l in lines if l]
    if not lines:
        return ''
    txt = ''
    for i, l in enumerate(lines):
        if i:
            txt += ' \\ '
        txt += ''.join(SPECIAL.get(ch, ch) for ch in l)
    return txt

def is_shaded(pix, bbox, scale=2):
    x0, y0, x1, y1 = [v * scale for v in bbox]
    pts = [(x1 - 3, y0 + 3), (x0 + 3, y0 + 3), (x1 - 3, y1 - 3), (x0 + 3, y1 - 3)]
    vals = []
    for x, y in pts:
        x, y = int(min(max(x, 0), pix.width - 1)), int(min(max(y, 0), pix.height - 1))
        i = (y * pix.width + x) * pix.n
        vals.append(sum(pix.samples[i:i + 3]) / 3)
    vals.sort()
    return vals[1] < 246  # 多数角落非白即视为底色

def extract_table(page, table, scale=2):
    pix = page.get_pixmap(matrix=pymupdf.Matrix(scale, scale), alpha=False)
    # 收集所有列/行边界
    xs, ys = set(), set()
    cells = []
    for r in table.rows:
        for c in r.cells:
            if c:
                xs.add(round(c[0], 1)); xs.add(round(c[2], 1))
                ys.add(round(c[1], 1)); ys.add(round(c[3], 1))
    # 行边界包含所有 rows bbox
    for r in table.rows:
        ys.add(round(r.bbox[1], 1)); ys.add(round(r.bbox[3], 1))
    xs = sorted(xs); ys = sorted(ys)
    # 过滤过近的边界（防止误提取）
    def dedup(a, tol=1.5):
        out = []
        for v in a:
            if not out or v - out[-1] > tol:
                out.append(v)
        return out
    xs = dedup(xs); ys = dedup(ys)
    ncol = len(xs) - 1; nrow = len(ys) - 1
    def idx(a, v):
        best = min(range(len(a)), key=lambda i: abs(a[i] - v))
        return best
    grid = [[None] * ncol for _ in range(nrow)]
    for r in table.rows:
        for c in r.cells:
            if not c:
                continue
            c0, c1 = idx(xs, round(c[0], 1)), idx(xs, round(c[2], 1))
            r0, r1 = idx(ys, round(c[1], 1)), idx(ys, round(c[3], 1))
            if c1 <= c0: c1 = c0 + 1
            if r1 <= r0: r1 = r0 + 1
            txt = page.get_text('text', clip=pymupdf.Rect(*c)).strip()
            sh = is_shaded(pix, c, scale)
            grid[r0][c0] = (r1 - r0, c1 - c0, txt, sh)
    # 生成 Typst
    lines = ['#table(', f'  columns: {ncol},', '  align: (left + center,)*%d,' % 0 if False else '  align: center,', '  stroke: 0.4pt + luma(130),', '  inset: 2.8pt,']
    for ri in range(nrow):
        row_items = []
        for ci in range(ncol):
            cell = grid[ri][ci]
            if cell is None:
                # 被合并覆盖或真空
                continue
            rs, cs, txt, sh = cell
            opts = []
            if rs > 1: opts.append(f'rowspan: {rs}')
            if cs > 1: opts.append(f'colspan: {cs}')
            if sh: opts.append('fill: rgb("#d8e8dc")')
            body = esc(txt)
            if body:
                row_items.append(f'table.cell({", ".join(opts)})[{body}]' if opts else f'[{body}]')
            else:
                row_items.append(f'table.cell({", ".join(opts)})[]' if opts else '[]')
        # 需要标记被占据的槽位为跳过：简单方法用 table.cell 占位，但 Typst 中合并后的后续位置仍要占列
        # 用占位标记避免错位：我们在生成时按位置迭代，若 grid[ri][ci] 是 None 但属于合并区域，则跳过
        lines.append('  ' + ', '.join(row_items) + ',')
    lines.append(')')
    return '\n'.join(lines), nrow, ncol, [[(c[0],c[1],c[2],c[3]) if c else None for c in row] for row in grid]

def main():
    pdf, outp = sys.argv[1], sys.argv[2]
    doc = pymupdf.open(pdf)
    out = {}
    # 只处理有 "Table X.Y:" 的页
    for pno in range(doc.page_count):
        page = doc[pno]
        caps = []
        for m in re.finditer(r'Table\s+(\d+\.\d+):', page.get_text()):
            # 找 bbox
            hit = page.search_for(m.group(0).replace(' ', ' '))
            # 更稳妥：搜索 Table 编号
            hit = page.search_for(f'Table {m.group(1)}:')
            if hit:
                caps.append((m.group(1), hit[0].y0))
        if not caps:
            continue
        tabs = page.find_tables().tables
        if not tabs:
            continue
        for tid, cy in caps:
            # 选择位于题注下方最近的表
            cands = [t for t in tabs if t.bbox[1] >= cy - 2]
            if not cands:
                continue
            t = min(cands, key=lambda t: t.bbox[1] - cy)
            typ, nr, nc, grid = extract_table(page, t)
            out[tid] = {'page': pno + 1, 'rows': nr, 'cols': nc, 'typst': typ, 'grid': grid}
    json.dump(out, open(outp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print('extracted', len(out), 'tables')
    for k in sorted(out, key=lambda x: tuple(map(int, x.split('.')))):
        if int(k.split('.')[0]) >= 7:
            print(k, out[k]['page'], out[k]['rows'], out[k]['cols'])

if __name__ == '__main__':
    main()
