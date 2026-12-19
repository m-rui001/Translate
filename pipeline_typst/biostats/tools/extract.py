# -*- coding: utf-8 -*-
"""Extract MSMB Quarto HTML chapters into structured JSON with translatable segments."""
import re, json, pathlib, sys, os
from bs4 import BeautifulSoup, NavigableString, Tag, Comment

ROOT = pathlib.Path(__file__).resolve().parents[3]
RAW = ROOT / 'work/typst/biostats/raw/book'
OUT = ROOT / 'work/typst/biostats/extracted'
OUT.mkdir(parents=True, exist_ok=True)

CHAPTERS = [
    ('00', 'Introduction', '引言'),
    ('01', 'Generative Models for Discrete Data', '离散数据的生成模型'),
    ('02', 'Statistical Modeling', '统计建模'),
    ('03', 'Data visualization', '数据可视化'),
    ('04', 'Mixture Models', '混合模型'),
    ('05', 'Clustering', '聚类'),
    ('06', 'Testing', '假设检验'),
    ('07', 'Multivariate Analysis', '多元分析'),
    ('08', 'High-Throughput Count Data & Generalized Linear Models', '高通量计数数据与广义线性模型'),
    ('09', 'Multivariate methods for heterogeneous data', '异质数据的多元方法'),
    ('10', 'Networks and Trees', '网络与树'),
    ('11', 'Image data', '图像数据'),
    ('12', 'Supervised Learning', '监督学习'),
    ('13', 'Design of High Throughput Experiments and their Analyses', '高通量实验设计及其分析'),
    ('14', 'Statistical Concordance', '统计术语索引'),
    ('15', 'Acknowledgements', '致谢'),
    ('16', 'References', '参考文献'),
]

PLACEHOLDER_RE = re.compile(r'⟦(M|C|FN|CIT|IMG)(\d+)⟧')


class Extractor:
    def __init__(self, ch_id):
        self.ch_id = ch_id
        self.segs = {}       # id -> {src, zh, kind, maps}
        self.blocks = []
        self.footnotes = {}  # fnid -> seg id (paragraph) or blocks
        self.maps = {}
        self.seq = 0
        self.seqmap = 0
        self.warnings = []

    def new_seg(self, kind, src, maps=None):
        self.seq += 1
        sid = f'c{self.ch_id}-{self.seq:04d}'
        self.segs[sid] = {'id': sid, 'kind': kind, 'src': src, 'zh': '', 'maps': maps or {}}
        return sid

    def tok(self, prefix, value):
        key = (prefix, value)
        for k, v in self.maps.items():
            if v == key:
                return f'⟦{prefix}{k}⟧'
        self.seqmap += 1
        self.maps[self.seqmap] = key
        return f'⟦{prefix}{self.seqmap}⟧'

    # ---------------- inline serialization ----------------
    def collapse(self, s):
        s = s.replace('\xa0', ' ')
        s = re.sub(r'[ \t\r\n]+', ' ', s)
        return s

    def serialize_inline(self, el, maps):
        """Serialize children of el to a compact string with placeholders."""
        out = []
        for child in el.children:
            if isinstance(child, NavigableString):
                out.append(self.collapse(str(child)))
                continue
            if not isinstance(child, Tag):
                continue
            name = child.name
            cls = child.get('class', [])
            if name in ('script', 'style', 'button'):
                continue
            if 'math' in cls and 'inline' in cls:
                raw = child.get_text()
                m = re.search(r'\\\((.*)\\\)', raw, re.S)
                latex = m.group(1).strip() if m else raw.strip()
                tok = self.tok('M', latex)
                maps[tok] = latex
                out.append(tok)
                continue
            if 'math' in cls and 'display' in cls:
                raw = child.get_text()
                m = re.search(r'\\\[(.*)\\\]', raw, re.S)
                latex = m.group(1).strip() if m else raw.strip()
                tok = self.tok('M', 'DISP:' + latex)
                maps[tok] = 'DISP:' + latex
                out.append(tok)
                continue
            if name == 'code' and not child.find('pre'):
                c = child.get_text()
                tok = self.tok('C', c)
                maps[tok] = c
                out.append(tok)
                continue
            if name == 'a' and 'footnote-ref' in cls:
                href = child.get('href', '')
                fnid = href.lstrip('#')
                tok = f'⟦FN0:{fnid}⟧'
                out.append(tok)
                continue
            if name == 'sup':
                # footnote ref inside sup?
                a = child.find('a', class_='footnote-ref')
                if a:
                    fnid = a.get('href', '').lstrip('#')
                    out.append(f'⟦FN0:{fnid}⟧')
                    continue
                inner = self.serialize_inline(child, maps)
                out.append('<sup>' + inner + '</sup>')
                continue
            if 'citation' in cls:
                txt = self.collapse(child.get_text(' ', strip=True))
                tok = self.tok('CIT', txt)
                maps[tok] = txt
                out.append(tok)
                continue
            if name == 'span' and ('header-section-number' in cls or 'chapter-number' in cls):
                # numbering handled separately
                continue
            if name == 'a':
                href = child.get('href', '')
                inner = self.serialize_inline(child, maps)
                if 'quarto-xref' in cls:
                    out.append(inner)
                elif href.startswith('#'):
                    # internal anchor: keep text only unless footnote
                    out.append(inner)
                else:
                    out.append(f'<a href="{href}">' + inner + '</a>')
                continue
            if name in ('em', 'i', 'strong', 'b'):
                tag = 'em' if name in ('em', 'i') else 'strong'
                inner = self.serialize_inline(child, maps)
                out.append(f'<{tag}>' + inner + f'</{tag}>')
                continue
            if name == 'br':
                out.append('<br/>')
                continue
            if name == 'img':
                src = child.get('src', '')
                tok = self.tok('IMG', src)
                maps[tok] = src
                out.append(tok)
                continue
            if name == 'span' and 'margin-aside' in cls:
                inner = self.serialize_inline(child, maps)
                out.append(inner)
                continue
            # generic recurse
            out.append(self.serialize_inline(child, maps))
        s = ''.join(out)
        s = re.sub(r'[ \t]+', ' ', s)
        s = re.sub(r' *<br/> *', '<br/>', s)
        s = re.sub(r'\n+', ' ', s)
        # tidy spaces around tags a bit
        s = re.sub(r' *([，。；：、！？]) *', r'\1', s)
        return s.strip()

    def add_text_seg(self, kind, el, maps=None):
        if maps is None:
            maps = {}
        src = self.serialize_inline(el, maps)
        if not src:
            return None
        sid = self.new_seg(kind, src, maps)
        return sid

    # ---------------- block extraction ----------------
    def extract_blocks(self, container):
        res = []
        for child in container.children:
            if isinstance(child, Comment):
                continue
            if isinstance(child, NavigableString):
                if child.strip():
                    self.warnings.append(f'loose text at {self.ch_id}: {child.strip()[:60]}')
                continue
            if not isinstance(child, Tag):
                continue
            res.extend(self.handle(child))
        return res

    def handle(self, el):
        name = el.name
        cls = el.get('class', [])
        if name in ('script', 'style', 'button', 'header', 'footer'):
            return []
        if name == 'figure':
            return self.handle_figure(el)
        if name == 'div' and 'quarto-float' in cls and not ('quarto-layout' in cls):
            return self.handle_figure(el)
        if name == 'div' and 'quarto-layout-panel' in cls:
            return self.handle_figure(el)
        if name == 'div' and 'quarto-layout-panel' not in cls and 'quarto-layout-row' in cls:
            return self.handle_figure(el)
        if name == 'section':
            return self.extract_blocks(el)
        if name == 'div' and 'references' in cls:
            return self.handle_references(el)
        if name == 'div' and 'callout' in cls and 'callout-body' not in cls:
            return self.handle_callout(el)
        if name == 'div' and 'cell' in cls and 'cell-output' not in cls:
            return self.handle_cell(el)
        if name == 'div' and 'column-margin' in cls:
            return self.handle_margin(el)
        if name == 'div' and ('cell-output' in cls or 'cell-output-display' in cls):
            return self.handle_cell_output(el)
        if name == 'div' and 'sourceCode' in cls:
            return [{'kind': 'code', 'code': self.code_text(el), 'outputs': []}]
        if name == 'div' and 'page-columns' in cls:
            return self.extract_blocks(el)
        if name == 'div' and not cls:
            return self.extract_blocks(el)
        if name == 'div' and 'warning' in cls:
            return [{'kind': 'output', 'text': el.get_text('\n', strip=False).strip('\n')}]
        if name == 'div' and ('quarto-title' in cls or 'quarto-title-meta' in cls):
            return []
        if name == 'div':
            # generic fallback
            if el.find(['p', 'div', 'ul', 'ol', 'section', 'figure', 'table']):
                return self.extract_blocks(el)
            return self.handle_p(el)
        if name in ('h1', 'h2', 'h3', 'h4', 'h5'):
            return self.handle_heading(el)
        if name == 'p':
            return self.handle_p(el)
        if name in ('code', 'span', 'a', 'strong', 'em', 'br', 'sup', 'small', 'label', 'center'):
            return self.handle_p(el)
        if name in ('ul', 'ol'):
            return self.handle_list(el)
        if name == 'table':
            return self.handle_table(el)
        if name == 'blockquote':
            return self.handle_blockquote(el)
        if name == 'pre':
            txt = el.get_text()
            return [{'kind': 'output', 'text': txt}]
        if name == 'hr':
            return []
        if name == 'img':
            return self.handle_img(el)
        if name == 'p' or name == 'center':
            return self.handle_p(el)
        self.warnings.append(f'unhandled <{name} class={cls}> in {self.ch_id}')
        return []

    def code_text(self, el):
        code = el.find('code')
        target = code if code else el
        return target.get_text().rstrip('\n')

    def handle_cell(self, el):
        blocks = []
        outs = []
        for child in el.children:
            if not isinstance(child, Tag):
                continue
            cls = child.get('class', [])
            if 'column-margin' in cls or 'cell-output-display' in cls or 'sourceCode' in cls or 'cell-output' in cls or 'code-copy-outer-scaffold' in cls:
                bs = self.handle_cell_output(child)
                blocks.extend(bs)
            else:
                blocks.extend(self.handle(child))
        # merge code + following output blocks? keep separate but tag outputs
        return blocks

    def handle_cell_output(self, el):
        cls = el.get('class', [])
        blocks = []
        if 'code-copy-outer-scaffold' in cls or 'sourceCode' in cls:
            src = el.find('div', class_='sourceCode')
            if src is None:
                src = el
            return [{'kind': 'code', 'code': self.code_text(src), 'outputs': []}]
        if 'column-margin' in cls:
            return self.handle_margin(el)
        # recurse through children to find pre, figure, img, text
        has_block = False
        for child in el.children:
            if not isinstance(child, Tag):
                continue
            ccls = child.get('class', [])
            if child.name == 'pre':
                blocks.append({'kind': 'output', 'text': child.get_text()})
                has_block = True
            elif child.name in ('figure',) or ('quarto-float' in ccls) or ('quarto-layout' in ccls) or child.name == 'img':
                blocks.extend(self.handle(child))
                has_block = True
            elif child.name == 'div':
                bs = self.handle_cell_output(child)
                blocks.extend(bs)
                has_block = True
            elif child.name in ('span', 'code') and 'math' in ccls and 'display' in ccls:
                blocks.extend(self.handle_math_el(child))
                has_block = True
        if not has_block:
            # pre-like or plain output
            txt = el.get_text('\n', strip=False)
            if txt.strip():
                blocks.append({'kind': 'output', 'text': txt})
        return blocks

    def handle_margin(self, el):
        blocks = []
        for child in el.children:
            if not isinstance(child, Tag):
                continue
            cls = child.get('class', [])
            if child.get('id', '').startswith('fn'):
                fnid = child.get('id')
                # footnote: translate its paragraphs as footnote blocks
                fn_blocks = []
                for p in child.find_all('p', recursive=False) or [child]:
                    # remove leading sup number
                    for sup in p.find_all('sup', recursive=False):
                        if re.fullmatch(r'\d+\s*', sup.get_text()):
                            sup.decompose()
                    s = self.add_text_seg('fn', p)
                    if s:
                        fn_blocks.append({'kind': 'p', 'seg': s})
                self.footnotes[fnid] = fn_blocks
            elif 'margin-aside' in cls:
                s = self.add_text_seg('aside', child)
                if s:
                    blocks.append({'kind': 'aside', 'seg': s})
            elif child.name in ('figure', 'img') or 'quarto-float' in cls:
                blocks.extend(self.handle_figure(child))
            elif child.name == 'div':
                inner = self.handle_margin_inner(child)
                blocks.extend(inner)
        return blocks

    def handle_margin_inner(self, el):
        cls = el.get('class', [])
        if 'cell-output-display' in cls:
            return self.handle_cell_output(el)
        if el.find(['figure', 'img']):
            return self.handle_figure(el)
        txt = el.get_text(' ', strip=True)
        if txt:
            s = self.add_text_seg('aside', el)
            return [{'kind': 'aside', 'seg': s}] if s else []
        return []

    def handle_figure(self, el):
        # find images (ignore tiny callout icons)
        imgs = el.find_all('img')
        if not imgs and el.name == 'img':
            imgs = [el]
        srcs = []
        widths = {}
        for img in imgs:
            src = img.get('src', '')
            if not src or 'devil.png' in src or 'book_icon.png' in src:
                continue
            if src not in srcs:
                srcs.append(src)
                try:
                    widths[src] = int(float(img.get('width')))
                except Exception:
                    widths[src] = None
        if not srcs:
            # might be a figure with table or code
            if el.find('table'):
                return self.handle_table(el.find('table'))
            return []
        # captions
        subcaps = []
        for fc in el.find_all('figcaption'):
            fcls = fc.get('class', [])
            if 'quarto-subfloat-caption' in fcls or 'subfloat-caption' in fcls:
                seg = self.add_text_seg('figcap', fc)
                subcaps.append(seg)
        # main caption: figcaption not subfloat
        maincap = None
        for fc in el.find_all('figcaption'):
            fcls = fc.get('class', [])
            if 'quarto-subfloat-caption' in fcls or 'subfloat-caption' in fcls:
                continue
            maincap = fc
            break
        if maincap is None:
            # title attribute on lightbox may hold caption (for standalone img)
            maincap = None
        cap_seg = self.add_text_seg('figcap', maincap) if maincap is not None else None
        if cap_seg:
            # strip "Figure 3.1:" prefix from src; keep prefix info for rendering
            src = self.segs[cap_seg]['src']
            m = re.match(r'^(Figure|Table)\s*([\d.]+)\s*[:：]\s*(.*)$', src, re.S)
            if m:
                self.segs[cap_seg]['src'] = m.group(3)
                self.segs[cap_seg]['num'] = m.group(2)
                self.segs[cap_seg]['label'] = m.group(1)
                # re-render later with zh
        return [{'kind': 'figure', 'images': srcs, 'widths': widths, 'caption': cap_seg, 'subcaps': subcaps}]

    def handle_img(self, el):
        return self.handle_figure(el)

    def handle_math_el(self, el):
        raw = el.get_text()
        m = re.search(r'\\\[(.*)\\\]', raw, re.S)
        latex = m.group(1).strip() if m else raw.strip()
        return [{'kind': 'math', 'latex': latex}]

    def handle_heading(self, el):
        level = int(el.name[1])
        num = ''
        numel = el.find('span', class_='header-section-number')
        if numel:
            num = numel.get_text(strip=True)
        maps = {}
        src = self.serialize_inline(el, maps)
        # remove leading num if still there
        if num and src.startswith(num):
            src = src[len(num):].strip()
        sid = self.new_seg('heading', src, maps)
        return [{'kind': 'heading', 'level': level, 'num': num, 'seg': sid}]

    def handle_p(self, el):
        # display math only?
        display = el.find_all('span', class_='math display')
        if display and not el.find_all(['em', 'strong', 'code', 'a']):
            # if all text other than display math and numbering is empty
            other = self.collapse(el.get_text()).replace(display[0].get_text(), '').strip()
            if not other or re.fullmatch(r'[\s.]*', other):
                res = []
                for d in display:
                    res.extend(self.handle_math_el(d))
                return res
        if display and len(display) == 1 and not el.find(['img']):
            # mixed display math + text: split into inline p before, math, after
            raw = display[0].get_text()
            m = re.search(r'\\\[(.*)\\\]', raw, re.S)
            latex = m.group(1).strip() if m else raw.strip()
            children = list(el.children)
            anchor = display[0]
            while anchor.parent is not el:
                anchor = anchor.parent
            idx = children.index(anchor)
            # serialize children before/after preserving inline markup
            class _Wrap:
                def __init__(self, nodes):
                    self._nodes = nodes
                @property
                def children(self):
                    return self._nodes
            bmap, amap = {}, {}
            before = self.serialize_inline(_Wrap(children[:idx]), bmap)
            after = self.serialize_inline(_Wrap(children[idx+1:]), amap)
            res = []
            if before:
                sid = self.new_seg('p', before, bmap)
                res.append({'kind': 'p', 'seg': sid})
            res.append({'kind': 'math', 'latex': latex})
            if after:
                sid = self.new_seg('p', after, amap)
                res.append({'kind': 'p', 'seg': sid})
            return res
        if display:
            res = []
            for d in display:
                res.extend(self.handle_math_el(d))
            # remaining text?
            rest = self.collapse(''.join(
                str(c) for c in el.children if isinstance(c, NavigableString))).strip()
            if rest:
                sid = self.new_seg('p', rest, {})
                res.append({'kind': 'p', 'seg': sid})
            return res
        if el.find('img') and not el.get_text(strip=True):
            return self.handle_figure(el)
        maps = {}
        src = self.serialize_inline(el, maps)
        if not src:
            return []
        # skip "Page built at" footer
        if src.startswith('Page built at'):
            return []
        sid = self.new_seg('p', src, maps)
        cls = el.get('class', [])
        if 'dedication' in cls:
            return [{'kind': 'dedication', 'seg': sid}]
        return [{'kind': 'p', 'seg': sid}]

    def handle_list(self, el):
        ordered = el.name == 'ol'
        items = []
        for li in el.find_all('li', recursive=False):
            blocks = []
            for child in li.children:
                if isinstance(child, NavigableString):
                    if child.strip():
                        sid = self.new_seg('li', self.collapse(str(child)), {})
                        blocks.append({'kind': 'p', 'seg': sid})
                    continue
                if not isinstance(child, Tag):
                    continue
                if child.name in ('ul', 'ol'):
                    blocks.extend(self.handle_list(child))
                elif child.name == 'p':
                    if child.find('span', class_='math display'):
                        blocks.extend(self.handle_p(child))
                    else:
                        maps = {}
                        src = self.serialize_inline(child, maps)
                        if src:
                            sid = self.new_seg('li', src, maps)
                            blocks.append({'kind': 'p', 'seg': sid})
                else:
                    bs = self.handle(child)
                    blocks.extend(bs)
            items.append(blocks)
        return [{'kind': 'list', 'ordered': ordered, 'items': items}]

    def handle_table(self, el):
        # unwrap container if it's a figure with table
        cap_seg = None
        cap = None
        parent = el.find_parent(['div', 'figure'])
        # find caption associated (caption tag inside table or figcaption in parent)
        c = el.find('caption')
        if c:
            cap = c
        if cap is not None:
            maps = {}
            src = self.serialize_inline(cap, maps)
            cap_seg = self.new_seg('tablecap', src, maps)
        rows = []
        header_flags = []
        for tr in el.find_all('tr'):
            row = []
            ishead = False
            for cell in tr.find_all(['th', 'td'], recursive=False):
                if cell.name == 'th':
                    ishead = True
                maps = {}
                src = self.serialize_inline(cell, maps)
                sid = self.new_seg('cell', src, maps)
                row.append(sid)
            if row:
                rows.append(row)
                header_flags.append(ishead)
        return [{'kind': 'table', 'rows': rows, 'header': header_flags, 'caption': cap_seg}]

    def handle_blockquote(self, el):
        bs = self.extract_blocks(el)
        return [{'kind': 'quote', 'blocks': bs}]

    def handle_callout(self, el):
        cls = el.get('class', [])
        kind = 'note'
        for k in ('warning', 'note', 'important', 'tip', 'caution'):
            if f'callout-{k}' in cls:
                kind = k
                break
        title_el = el.find('div', class_='callout-title-container')
        title_seg = None
        if title_el:
            title_seg = self.add_text_seg('callout-title', title_el)
        body = el.find('div', class_='callout-body-container')
        if body is None:
            body = el
        body_blocks = self.extract_blocks(body)
        return [{'kind': 'callout', 'ctype': kind, 'title': title_seg, 'blocks': body_blocks}]

    def handle_references(self, el):
        entries = []
        for e in el.find_all('div', class_='csl-entry'):
            txt = self.collapse(e.get_text('', strip=False))
            txt = re.sub(r'([.”’)])([A-Z])', r'\1 \2', txt)
            txt = re.sub(r'([.?!])([“"(])', r'\1 \2', txt)
            entries.append(txt)
        return [{'kind': 'references', 'entries': entries}]


def main():
    all_data = {}
    for ch_id, title_en, title_zh in CHAPTERS:
        fn = RAW / f'{ch_id}-chap.html'
        if not fn.exists():
            continue
        soup = BeautifulSoup(fn.read_text(encoding='utf-8'), 'lxml')
        main_el = soup.find('main')
        # remove scripts/styles
        for x in main_el.select('script, style'):
            x.decompose()
        ex = Extractor(ch_id)
        # capture title
        h1 = main_el.find('h1')
        title_src = ex.collapse(h1.get_text(' ', strip=True)) if h1 else title_en
        # strip leading chapter number
        title_src = re.sub(r'^\d+\s+', '', title_src)
        # remove header element from copy so it's not extracted
        if h1:
            hd = h1.find_parent('header')
            if hd:
                hd.decompose()
        blocks = ex.extract_blocks(main_el)
        data = {
            'ch': ch_id,
            'title_en': title_en,
            'title_zh': title_zh,
            'title_src': title_src,
            'segments': ex.segs,
            'blocks': blocks,
            'footnotes': ex.footnotes,
            'warnings': ex.warnings,
        }
        (OUT / f'ch{ch_id}.json').write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding='utf-8')
        nseg = len(ex.segs)
        chars = sum(len(s['src']) for s in ex.segs.values())
        print(f'{ch_id}: blocks={len(blocks)} segs={nseg} chars={chars} fns={len(ex.footnotes)} warns={len(ex.warnings)}')
        for w in ex.warnings[:8]:
            print('   WARN', w)
        all_data[ch_id] = {'title_en': title_en, 'title_zh': title_zh, 'title_src': title_src}
    (OUT / 'meta.json').write_text(json.dumps(all_data, ensure_ascii=False, indent=1), encoding='utf-8')


if __name__ == '__main__':
    main()
