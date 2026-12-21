# -*- coding: utf-8 -*-
"""Assemble Typst chapters from extracted JSON + translation caches."""
import json, re, pathlib, glob

ROOT = pathlib.Path(__file__).resolve().parents[3]
PRJ = ROOT / 'pipeline_typst/goodresearchpractice'
EXT = ROOT / 'work/typst/goodresearchpractice/extracted'
TR = ROOT / 'work/typst/goodresearchpractice/translated'

CH_TITLES = {
    1: '非 GxP 研究环境中的质量',
    2: '良好研究实践的指南与倡议',
    3: '借鉴循证医学原理优化非临床研究实践',
    4: '临床前研究设计的一般原则',
    5: '化解临床前生物医学研究中探索与验证之间的张力',
    6: '盲法与随机化',
    7: '失控？实验研究中对照组基线变异性的管理',
    8: '研究工具的质量',
    9: '遗传背景与性别：对药理学研究结果可推广性的影响',
    10: '将稳健性融入转化研究',
    11: '开展、报告与组织体外研究的最低信息与质量标准',
    12: '体内研究的最低信息',
    13: 'P 值漫谈：局部证据与全局误差',
    14: '电子实验记录本与实验设计助手',
    15: '数据存储',
    16: '荟萃分析研究的设计',
    17: '出版者在促进数据质量与可重复性中的责任',
    18: '生物医学研究中的质量治理',
    19: '良好研究实践：来自动物护理与使用的经验',
    20: '研究合作与研究质量：对立还是相辅相成？',
    21: '在研究实践中实施质量的成本',
}

# figure data: (ch, finalnum) -> (kind, file_or_fn, width, caption)
#   kind: 'img' -> file ; 'cetz' -> key in figures.typ cetz-figs
FIGS = {}

def F(ch, num, kind, src, width='84%'):
    FIGS[(ch, str(num))] = {'kind': kind, 'src': src, 'width': width, 'cap': ''}

F(1, '1.1', 'cetz', 'a1', '82%')
F(1, '1.2', 'cetz', 'a2', '78%')
F(3, '3.1', 'cetz', 'b1', '88%')
F(4, '4.1', 'cetz', 'c1', '86%')
F(7, '7.1', 'img', 'f07_1', '86%')
F(7, '7.2', 'img', 'f07_2', '56%')
F(7, '7.3', 'img', 'f07_3', '90%')
F(8, '8.1', 'cetz', 'd1', '86%')
F(8, '8.2', 'img', 'f08_2', '64%')
F(8, '8.3', 'img', 'f08_3', '90%')
F(8, '8.4', 'img', 'f08_4', '88%')
F(8, '8.5', 'img', 'f08_5', '92%')
F(9, '9.1', 'img', 'f09_1', '94%')
F(10, '10.1', 'cetz', 'e1', '84%')
F(13, '13.1', 'img', 'f13_1', '86%')
F(13, '13.2', 'img', 'f13_2', '86%')
F(13, '13.3', 'img', 'f13_3', '84%')
F(13, '13.4', 'img', 'f13_4', '86%')
F(13, '13.5', 'img', 'f13_5', '86%')
F(13, '13.6', 'img', 'f13_6', '86%')
F(13, '13.7', 'img', 'f13_7', '46%')
F(13, '13.8', 'img', 'f13_8', '80%')
F(14, '14.1', 'img', 'f14_1', '86%')
F(14, '14.2', 'img', 'f14_2', '88%')
F(16, '16.1', 'img', 'f16_1', '64%')
F(17, '17.1', 'img', 'f17_1', '86%')
F(17, '17.2', 'img', 'f17_2', '86%')
F(17, '17.3', 'img', 'f17_3', '76%')
F(18, '18.1', 'cetz', 'r1', '86%')
F(18, '18.2', 'cetz', 'r2', '86%')
F(18, '18.3', 'img', 'f18_3', '78%')
F(18, '18.4', 'img', 'f18_4', '80%')
F(18, '18.5', 'img', 'f18_5', '82%')
F(18, '18.6', 'img', 'f18_6', '82%')

# table old-number -> final number mapping (when order preserved, identity)
TBLMAP = {6: {'1': '1', '2': '7', '3': '8', '4': '9'}}
FIGMAP = {}

# explicit figure captions (Chinese) where caption block translation is unavailable
CAP_OVERRIDE = {
    (1, '1.1'): 'ALCOA+ 数据完整性原则及其与质量体系核心要素的关系。',
    (1, '1.2'): '质量风险矩阵示意：纵轴为质量风险，横轴为业务风险，用于权衡质量与业务双重风险并确定风险等级。',
    (3, '3.1'): '将循证医学的五个步骤用于非临床药理学研究的示意。',
    (4, '4.1'): '探索性（假说生成）研究与验证性（假说检验）研究的比较。',
    (8, '8.1'): '生物学假说示例及其与“靶点—疾病”关联的关系。',
    (9, '9.1'): '临床前研究设计流程示例（考虑性别差异的试验设计）。',
    (10, '10.1'): '异质性的程度影响项目/研究成本与转化稳健性：均一性与异质性之间需要权衡。',
    (14, '14.1'): '（a）传统数据流：纸质实验记录本是科研数据流的组成部分并服务于科研工作；（b）现代数据流：电子工具扩展并改善了数据管理。',
    (14, '14.2'): '以电子实验记录本/实验室信息管理系统（eLN/LIMS）为中心的实验室工作流程。',
    (18, '18.1'): '质量治理的目的与概念：随时间推移，数据质量可能停留在“适用”区间、滑向“不可接受”，或因过度工程质量措施而耗费资源。',
    (18, '18.2'): '质量研究数据带来高质量决策，进而释放最佳创新潜力。',
    (18, '18.3'): '以“情感联系至关重要”为核心、与质量标准相关的情绪联结要素示意。',
    (18, '18.4'): '将视觉化与类比运用于研究数据质量的示例：由阿斯利康制药公司（AstraZeneca）提供的“地球是平的”海报，意在触发科学家对“创造性”的直观理解。',
    (18, '18.5'): '大型组织中质量解决方案设计阶段的治理模型示例：质量部门作为质量任务力量的“解决方案”提供者，与科研社区中的质量倡导者（质量冠军）协作。',
    (18, '18.6'): '以戴明循环（计划—执行—检查—处理）表示的成熟质量体系关键特征。',
    (13, '13.7'): '多重检验漫画，引自 XKCD，https://xkcd.com/882/ 。',
    (13, '13.8'): '推断示意图：现实世界系统（研究总体）经抽样得到样本，借助统计模型由数据推断出期望结论。',
    (1, '1.3'): '',
}


def load_trans(ch):
    cn = f'c{ch:02d}'
    f = TR / f'cache_{cn}.json'
    return json.load(open(f, encoding='utf-8')) if f.exists() else {}


def load_tbl(ch):
    cn = f'c{ch:02d}'
    f = TR / f'cachetbl_{cn}.json'
    return json.load(open(f, encoding='utf-8')) if f.exists() else {}


TABLES = {(t['ch'], t['num']): t for t in json.load(open(TR / 'tables_en.json', encoding='utf-8'))['tables']}

HT_OVR = {('c03', '69'): '克服障碍并进一步借鉴循证医学原理'}


def esc(s):
    s = s or ''
    s = s.replace('\\', '\\\\')
    for c in ['#', '*', '_', '$', '@', '<', '>', '[', ']', '~', '`']:
        s = s.replace(c, '\\' + c)
    return s


class Asm:
    def __init__(self, ch, d, trans, tbl):
        self.ch = ch
        self.d = d
        self.blocks = d['blocks']
        self.trans = trans
        self.tbl = tbl
        self.fn = d.get('footnotes') or {}
        self.lines = []
        self.outline = []
        self.fignum = {}  # block idx -> final num
        self.skip = set()
        self._prepare()

    def tr(self, key, default):
        v = self.trans.get(key)
        return v if v else default

    def foot(self, text):
        text = re.sub(r'(?<!\\)#', r'\\#', text)
        text = re.sub(r'(?<!\\)\*', r'\\*', text)
        text = re.sub(r'(?<!\\)_', r'\\_', text)
        def rep(m):
            n = m.group(1)
            fz = self.trans.get(f'c{self.ch:02d}.fn.{n}', '')
            if not fz:
                fz = self.fn.get(n, '')
            if not fz:
                return ''
            return '#footnote[' + self.foot_text_esc(fz) + ']'
        return re.sub(r'⟦FN(\d+)⟧', rep, text)

    def foot_text_esc(self, s):
        s = esc(s)
        if s.count('[') != s.count(']'):
            s = s.replace('[', '\\[').replace(']', '\\]')
        return s

    def _prepare(self):
        ch = self.ch
        bl = self.blocks
        # ---------- per-chapter special handling ----------
        if ch == 1:
            self.skip |= {32}
        elif ch == 4:
            for i, b in enumerate(bl):
                if b['type'] == 'small' and b['text'].strip() == '(continued)':
                    self.skip.add(i)
        elif ch == 5:
            for i, b in enumerate(bl):
                if b['type'] == 'small':
                    self.skip.add(i)
        elif ch == 6:
            pass
        elif ch == 7:
            for i, b in enumerate(bl):
                if b['type'] == 'figure':
                    if b['page'] == 114:
                        self.fignum[i] = '7.2'
                    elif b['page'] == 113:
                        self.fignum[i] = '7.1'
                if b['type'] == 'caption':
                    if b['page'] == 114:
                        self.fignum[i] = '7.2'
                    elif b['page'] == 118:
                        self.fignum[i] = '7.3'
                if b['type'] == 'table' and b['page'] == 118:
                    self.skip.add(i)
                if b['type'] == 'small' and b['page'] == 118:
                    self.skip.add(i)
        elif ch == 8:
            for i, b in enumerate(bl):
                if b['type'] == 'figure' and b['page'] == 141:
                    self.fignum[i] = '8.5'
                if b['type'] == 'small' and b['page'] == 134:
                    if i == 40:
                        pass
                    else:
                        self.skip.add(i)
                    if i == 44:
                        self.skip.add(i)
                elif b['type'] == 'small':
                    self.skip.add(i)
                if b['type'] == 'caption' and b['page'] == 134:
                    self.skip.add(i)
        elif ch == 9:
            first = True
            for i, b in enumerate(bl):
                if b['type'] == 'figure':
                    if first:
                        self.fignum[i] = '9.1'
                        first = False
                    else:
                        self.skip.add(i)
                if b['type'] == 'small':
                    self.skip.add(i)
        elif ch == 10:
            for i, b in enumerate(bl):
                if b['type'] == 'small' and b['page'] == 172:
                    self.skip.add(i)
        elif ch == 11:
            for i, b in enumerate(bl):
                if b['type'] == 'small' and 'IHC immunohistochemistry' in b['text']:
                    self.skip.add(i)
        elif ch == 12:
            seen = False
            for i, b in enumerate(bl):
                if b['type'] == 'table':
                    if not seen:
                        seen = True
                        self.fignum[i] = '12.1'
                    else:
                        self.skip.add(i)
                elif b['type'] in ('caption', 'small'):
                    self.skip.add(i)
        elif ch == 13:
            cmap = {67: '13.1', 97: '13.2', 104: '13.3', 126: '13.4', 132: '13.5', 154: '13.6', 164: '13.7', 213: '13.8'}
            for i, b in enumerate(bl):
                if b['type'] == 'caption' and i in cmap:
                    self.fignum[i] = cmap[i]
                elif b['type'] in ('small', 'figure'):
                    self.skip.add(i)
                elif b['type'] == 'caption':
                    self.skip.add(i)
        elif ch == 14:
            for i, b in enumerate(bl):
                if b['type'] == 'small':
                    self.skip.add(i)
        elif ch == 15:
            for i, b in enumerate(bl):
                if b['type'] == 'small':
                    self.skip.add(i)
        elif ch == 17:
            for i, b in enumerate(bl):
                if b['type'] == 'small' and i in (6, 22, 28, 30):
                    self.skip.add(i)
                if b['type'] == 'table' and b['page'] == 328:
                    self.skip.add(i)
        elif ch == 18:
            self.skip |= {26, 27, 28}
            figs = [i for i, b in enumerate(bl) if b['type'] == 'figure']
            # p360 has 4 figure blocks; first one -> fig 3, rest skipped
            done = set()
            for i in figs:
                b = bl[i]
                p = b['page']
                if p == 353:
                    self.fignum[i] = '18.1'
                elif p == 354:
                    self.fignum[i] = '18.2'
                elif p == 360:
                    if '360' not in done:
                        self.fignum[i] = '18.3'
                        done.add('360')
                    else:
                        self.skip.add(i)
                elif p == 361:
                    self.fignum[i] = '18.4'
                elif p == 363:
                    self.fignum[i] = '18.5'
                elif p == 364:
                    self.fignum[i] = '18.6'
            for i, b in enumerate(bl):
                if b['type'] == 'small':
                    self.skip.add(i)
        elif ch == 19:
            for i, b in enumerate(bl):
                if b['type'] in ('caption', 'small'):
                    if b['type'] == 'small':
                        self.skip.add(i)
                    else:
                        self.fignum[i] = '19.1'
        elif ch == 21:
            for i, b in enumerate(bl):
                if b['type'] == 'small' and i == 0:
                    self.skip.add(i)
                elif b['type'] == 'table':
                    self.fignum[i] = '21.1'
                elif b['type'] == 'caption' and b['page'] == 421:
                    self.fignum[i] = '21.2'
                elif b['type'] == 'small' and b['page'] == 421:
                    self.skip.add(i)

    def table_typ(self, num, tid=None, caption_override=None):
        key = (self.ch, str(num))
        spec = TABLES.get(key)
        if not spec:
            spec = TABLES.get((self.ch, f'{self.ch}.{num}'))
        if not spec:
            return ''
        num = spec['num']
        base = f"T{self.ch:02d}.{spec['num']}"
        capen = spec['caption']
        cap = self.tbl.get(base + '.cap', '')
        if caption_override:
            cap = caption_override
        if not cap:
            cap = capen
        cap = self.foot(cap)
        note = self.tbl.get(base + '.note', '')
        ncols = len(spec['widths'])
        cells = []
        widths = ', '.join(f'{w:.4f}fr' for w in spec['widths'])
        spans = set()
        cs = spec.get('colspans') or {}
        for rk, (nrows, ncols2) in cs.items():
            r0, c0 = map(int, rk.split(','))
            for rr in range(r0, r0 + nrows):
                for cc in range(c0, c0 + ncols2):
                    if (rr, cc) != (r0, c0):
                        spans.add((rr, cc))
        rows_typ = []
        for r, row in enumerate(spec['rows']):
            cell_typ = []
            for c, cell in enumerate(row):
                if (r, c) in spans:
                    continue
                zh = self.tbl.get(f'{base}.r{r}c{c}', cell)
                zh = self.foot(zh)
                # escape cell text
                z = esc(zh)
                spanarg = ''
                if f'{r},{c}' in cs:
                    nrows, ncols2 = cs[f'{r},{c}']
                    spanarg = f'colspan: {ncols2}, '
                txt = f'[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: {spec["font"]}pt)[{z}]]'
                if r < spec['header']:
                    cell_typ.append(f'table.cell({spanarg}fill: c-soft, inset: (x: 4pt, y: 3.4pt))[{txt}]')
                else:
                    cell_typ.append(f'table.cell({spanarg}inset: (x: 4pt, y: 3.2pt))[{txt}]')
            rows_typ.append('      ' + ', '.join(cell_typ) + ',')
        body = '\n'.join(rows_typ)
        tbl = f'''#table(
    columns: ({widths}),
    stroke: none,
    align: (left + top,),
    table.hline(stroke: 0.9pt),
    table.header(
{chr(10).join(rows_typ[:0])}    ),
    ..{str(rows_typ)},
    table.hline(stroke: 0.9pt),
  )'''
        # simpler: build explicit flat array, header rows separated by hline
        flat = []
        for r, row in enumerate(spec['rows']):
            if r == spec['header']:
                flat.append('table.hline(stroke: 0.5pt),')
            cell_typ = []
            for c, cell in enumerate(row):
                if (r, c) in spans:
                    continue
                zh = self.tbl.get(f'{base}.r{r}c{c}', cell)
                zh = self.foot(zh)
                z = esc(zh)
                spanarg = ''
                if f'{r},{c}' in cs:
                    nrows, ncols2 = cs[f'{r},{c}']
                    spanarg = f'colspan: {ncols2}, '
                txt = f'#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: {spec["font"]}pt)[{z}]'
                if r < spec['header']:
                    cell_typ.append(f'table.cell({spanarg}fill: c-soft, inset: (x: 4pt, y: 3.4pt))[{txt}]')
                else:
                    cell_typ.append(f'table.cell({spanarg}inset: (x: 4pt, y: 3.2pt))[{txt}]')
            flat.append('      ' + ', '.join(cell_typ) + ',')
        body = '\n'.join(flat)
        note_typ = f'[{esc(self.foot(note))}]' if note else 'none'
        return (f'#tableblock("{num}", [{esc(cap)}], table(columns: ({widths}), stroke: none, align: (left + top,),\n'
                f'  table.hline(stroke: 0.9pt),\n{body}\n  table.hline(stroke: 0.9pt),\n), note: {note_typ})')

    def fig_typ(self, num, capid=None, cap_idx=None):
        key = (self.ch, str(num))
        spec = FIGS.get(key)
        if not spec:
            key = (self.ch, f'{self.ch}.{num}')
            spec = FIGS.get(key)
        if not spec:
            return ''
        num = str(key[1])
        cap = CAP_OVERRIDE.get(key, '')
        if not cap and cap_idx is not None:
            cap = self.trans.get(cap_idx, '')
        cap = cap or f'图 {num}'
        cap = self.foot(cap)
        if spec['kind'] == 'img':
            return f'#figimg("{num}", [{esc(cap)}], "figures/{spec["src"]}.png", width: {spec["width"]})'
        else:
            return f'#figcetz("{num}", [{esc(cap)}], cetz-figs.{spec["src"]}, width: {spec["width"]})'

    def render(self):
        bl = self.blocks
        ch = self.ch
        out = []
        # chapter header
        meta = self.d
        title_zh = CH_TITLES[ch]
        out.append(f'#chap({ch}, [{esc(title_zh)}])')
        if meta.get('authors'):
            out.append(f'#byline([{esc(meta["authors"])}])')
        affil = [a for a in meta.get('affil', []) if not a.startswith('# The Author') and 'Good Research Practice in Non-Clinical' not in a and not a.startswith('https://doi.org/10.1007/164')]
        if affil:
            out.append('#affil-note((' + ', '.join(f'[{esc(a)}]' for a in affil) + ',))')
        # outline from headings
        oitems = []
        for i, b in enumerate(bl):
            if b['type'] == 'heading' and b.get('num'):
                tz = HT_OVR.get((f'c{ch:02d}', str(i)), self.tr(f'c{ch:02d}.b{i:03d}.h', b['title']))
                oitems.append((b['num'], tz))
        if oitems:
            rows = ', '.join(f'([{esc(n)}], [{esc(t)}])' for n, t in oitems)
            out.append(f'#chap-outline(({rows},))')
        buf_bul = []
        buf_ref = []
        def flush_bul():
            nonlocal buf_bul
            if buf_bul:
                out.append('#glist(' + ', '.join(f'[{esc(x)}]' for x in buf_bul) + ')')
                buf_bul = []
        def flush_ref():
            nonlocal buf_ref
            if buf_ref:
                out.append('#refs-list((' + ', '.join(f'[{esc(x)}]' for x in buf_ref) + ',))')
                buf_ref = []

        i = 0
        while i < len(bl):
            b = bl[i]
            if i in self.skip:
                i += 1
                continue
            t = b['type']
            # special replacements
            if ch == 1 and i == 29:
                out.append(self.fig_typ('1.1'))
            elif ch == 1 and i == 33:
                out.append(self.table_typ('1.1'))
                out.append('\n补充要素：以下是 ALCOA+ 原则的补充要素。\n')
                out.append(self.table_typ('1.2'))
            elif ch == 1 and i == 63:
                out.append(self.table_typ('1.3'))
            elif ch == 1 and i == 65:
                out.append(self.fig_typ('1.2'))
            elif ch == 6 and i == 41:
                out.append('')
                out.append(self.table_typ('6.2'))
                out.append('\n另一种做法是：生成一份所有待给药处理的清单（下表的首行），并用 Microsoft Excel 的 RAND() 函数生成一列随机数（数量等于研究中的受试者总数）；该函数返回大于或等于 0 且小于 1 的随机实数，且不需要参数：\n')
                out.append(self.table_typ('6.3'))
                out.append('\n下一步是根据随机数行中的数值，对处理行进行排序（按升序或降序），再加上一行受试者编号：\n')
                out.append(self.table_typ('6.4'))
            elif ch == 6 and i == 50:
                out.append(self.table_typ('6.5'))
            elif ch == 6 and i == 52:
                out.append(self.table_typ('6.6'))
            elif ch == 6 and i == 61:
                out.append(self.table_typ('6.7'))
            elif ch == 6 and i == 70:
                out.append(self.table_typ('6.8'))
            elif ch == 6 and i == 151:
                out.append(self.table_typ('6.9'))
            elif ch == 8 and i == 40:
                out.append(self.fig_typ('8.4', cap_idx='c08.b044.cap'))
            elif ch == 12:
                if t == 'table' and i in self.fignum:
                    out.append(self.table_typ('12.1'))
            elif ch == 13 and t == 'caption' and i in self.fignum:
                out.append(self.fig_typ(self.fignum[i], cap_idx=f'c{ch:02d}.b{i:03d}.cap'))
            elif ch == 19 and i == 51:
                out.append(self.table_typ('19.1'))
            elif ch == 21 and i == 137:
                out.append(self.table_typ('21.2'))
            elif ch == 21 and i == 118:
                out.append(self.table_typ('21.1'))
            elif t == 'heading':
                num = b.get('num', '')
                if num == '' or b['title'].strip() == 'References':
                    flush_bul(); flush_ref()
                    out.append('#sec-plain([参考文献])')
                else:
                    tz = HT_OVR.get((f'c{ch:02d}', str(i)), self.tr(f'c{ch:02d}.b{i:03d}.h', b['title']))
                    lv = b['level']
                    fn = {2: 'sec', 3: 'subsec', 4: 'subsubsec'}.get(lv, 'subsubsec')
                    out.append(f'#{fn}("{num}", [{esc(tz)}])')
            elif t == 'para':
                flush_bul(); flush_ref()
                tx = self.tr(f'c{ch:02d}.b{i:03d}', b['text'])
                if ch == 18 and ('不 不' in tx or '不不' in tx):
                    i += 1
                    continue
                if ch == 17 and tx.startswith('专栏') is False and tx.strip().startswith('Box'):
                    pass
                out.append(self.foot(tx))
            elif t == 'abstract':
                flush_bul(); flush_ref()
                tx = self.tr(f'c{ch:02d}.b{i:03d}', b['text'])
                out.append('#abstract-box[\n' + self.foot(tx) + '\n]')
            elif t == 'keywords':
                flush_bul(); flush_ref()
                tx = self.tr(f'c{ch:02d}.b{i:03d}', b['text'])
                out.append('#kw-line[' + self.foot(tx) + ']')
            elif t == 'bullet':
                for j, it in enumerate(b['items']):
                    buf_bul.append(self.foot(self.tr(f'c{ch:02d}.b{i:03d}.{j}', it)))
            elif t == 'figure':
                flush_bul(); flush_ref()
                if ch == 13:
                    pass
                else:
                    num = self.fignum.get(i, b.get('num') or '')
                    if ch == 7 and i in self.fignum:
                        cap_idx = f'c{ch:02d}.b035.cap' if b['page'] == 114 else f'c{ch:02d}.b{i:03d}.cap'
                        out.append(self.fig_typ(num, cap_idx=cap_idx))
                    else:
                        cap_idx = f'c{ch:02d}.b{i:03d}.cap'
                        out.append(self.fig_typ(num, cap_idx=cap_idx))
            elif t == 'caption':
                if ch == 7 and i == 66:
                    flush_bul(); flush_ref()
                    out.append(self.fig_typ('7.3', cap_idx=f'c{ch:02d}.b{i:03d}.cap'))
                else:
                    pass
            elif t == 'table':
                flush_bul(); flush_ref()
                if ch == 12:
                    pass
                elif ch == 21:
                    pass
                else:
                    orig = b.get('num') or ''
                    num = TBLMAP.get(ch, {}).get(orig, orig)
                    out.append(self.table_typ(num))
            elif t == 'small':
                if ch in (17,):
                    flush_bul(); flush_ref()
                    tx = self.tr(f'c{ch:02d}.b{i:03d}', b['text'])
                    out.append(self.foot(tx))
                elif ch == 3:
                    tx = self.tr(f'c{ch:02d}.b{i:03d}', b['text'])
                    out.append(self.foot(tx))
                else:
                    flush_bul(); flush_ref()
                    tx = self.tr(f'c{ch:02d}.b{i:03d}', b['text'])
                    if tx:
                        out.append(self.foot(tx))
            elif t == 'ref':
                flush_bul()
                buf_ref.append(b['text'])
            elif t == 'oa':
                flush_bul(); flush_ref()
                out.append('#oa-note()')
            i += 1
        flush_bul(); flush_ref()
        return '\n\n'.join(x for x in out if x is not None and x != '')

    def write(self):
        fn = PRJ / 'chapters' / f'ch{self.ch:02d}.typ'
        fn.write_text('#import "../template.typ": *\n#import "../figures.typ": *\n\n' + self.render() + '\n', encoding='utf-8')


def main():
    for ch in range(1, 22):
        d = json.load(open(EXT / f'ch{ch:02d}.json', encoding='utf-8'))
        trans = load_trans(ch)
        tbl = load_tbl(ch)
        a = Asm(ch, d, trans, tbl)
        a.write()
        print('assembled ch', ch, len(a.lines))


if __name__ == '__main__':
    main()
