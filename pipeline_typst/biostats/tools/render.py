# -*- coding: utf-8 -*-
"""Render extracted + translated chapters into Chinese Typst source."""
import json, re, glob, os, shutil, pathlib, html, sys

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/biostats/extracted'
TR = ROOT / 'work/typst/biostats/translated/zh.json'
PIPE = ROOT / 'pipeline_typst/biostats'
FIG = PIPE / 'figures'
CHDIR = PIPE / 'chapters'
RAW = ROOT / 'work/typst/biostats/raw/book'
MATH_CACHE = ROOT / 'work/typst/biostats/math_typst.json'

MATH = json.loads(MATH_CACHE.read_text(encoding='utf-8'))
TOKEN_RE = re.compile(r'⟦[^⟦⟧\s]+⟧')
TAG_SPLIT = re.compile(r'(</?(?:em|strong|sup|a|br)\b[^>]*>|⟦[^⟦⟧\s]+⟧)')


def esc_markup(s):
    out = []
    for ch in s:
        if ch in '\\#$*_`<>@[]~':
            out.append('\\' + ch)
        else:
            out.append(ch)
    return ''.join(out).replace('//', '\\/\\/')


def extract_tag(latex):
    m = re.search(r'\\tag\*?\{([^{}]*)\}', latex)
    if m:
        return m.group(1).strip(), (latex[:m.start()] + latex[m.end():]).strip()
    return None, latex


def math_typst(latex, display=False):
    tag, body = extract_tag(latex)
    key = ('D|' if display else 'I|') + body
    res = MATH.get(key)
    if res is None:
        res = MATH.get('I|' + body) or MATH.get('D|' + body)
    if res is None:
        res = body
    return tag, res


class ChapterRenderer:
    def __init__(self, cid, data, cache):
        self.cid = cid
        self.data = data
        self.cache = cache
        self.segs = data['segments']
        self.fns = data.get('footnotes', {})
        self.imgmap = {}
        self.copy_images()

    def copy_images(self):
        used = []
        def walk(bs):
            for b in bs:
                if b['kind'] == 'figure':
                    used.extend(b['images'])
                if 'blocks' in b:
                    walk(b['blocks'])
                if b['kind'] == 'list':
                    for it in b['items']:
                        walk(it)
                if b['kind'] == 'quote':
                    walk(b['blocks'])
        walk(self.data['blocks'])
        seen = {}
        destdir = FIG / f'ch{self.cid}'
        destdir.mkdir(parents=True, exist_ok=True)
        for src in used:
            if src in self.imgmap:
                continue
            base = os.path.basename(src)
            if base in seen:
                stem, ext = os.path.splitext(base)
                base = f'{stem}_{seen[base]}{ext}'
                seen[os.path.splitext(os.path.basename(src))[0]] += 1
            else:
                seen[base] = 1
            srcp = RAW / src
            if not srcp.exists():
                print('MISSING IMG', src)
                continue
            dst = destdir / base
            if not dst.exists() or dst.stat().st_mtime < srcp.stat().st_mtime:
                shutil.copy2(srcp, dst)
            self.imgmap[src] = f'../figures/ch{self.cid}/{base}'

    def seg_zh(self, sid):
        s = self.segs[sid]
        z = self.cache.get(sid, {}).get('zh')
        if not z:
            z = s['src']
        return z, s.get('maps', {})

    def render_inline(self, text, maps, depth=0):
        if depth > 4:
            return esc_markup(text)
        text = re.sub(r'\*\*([^*]+)\*\*', r'<strong>\1</strong>', text)
        def _lt(m):
            latex = m.group(1)
            key = '⟦LATEX%d⟧' % (len(maps) + 100000)
            while key in maps:
                key = key[:-1] + 'x⟧'
            maps[key] = latex
            return key
        if '\\(' in text:
            text = re.sub(r'\\\((.+?)\\\)', _lt, text, flags=re.S)
        if '$' in text:
            def _dm(m):
                latex = m.group(1).strip()
                if not re.search(r'[A-Za-z\\=^_]', latex):
                    return m.group(0)
                key = '⟦LATEX%d⟧' % (len(maps) + 200000)
                while key in maps:
                    key = key[:-1] + 'x⟧'
                maps[key] = latex
                return key
            text = re.sub(r'\$([^$\n]+)\$', _dm, text)
        parts = TAG_SPLIT.split(text)
        stack = [('root', None, [])]
        for tok in parts:
            if not tok:
                continue
            if tok.startswith('⟦'):
                stack[-1][2].append(self.render_placeholder(tok, maps, depth))
            elif tok.startswith('<'):
                if tok.startswith('<br'):
                    stack[-1][2].append('#linebreak(); ')
                elif tok.startswith('</'):
                    if len(stack) > 1:
                        tag, attr, content = stack.pop()
                        inner = ''.join(content)
                        if tag == 'em':
                            out = '#emph[' + inner + '];'
                        elif tag == 'strong':
                            out = '#strong[' + inner + '];'
                        elif tag == 'sup':
                            out = '#super[' + inner + '];'
                        elif tag == 'a':
                            out = '#link("' + attr.replace('\\', '\\\\').replace('"', '\\"') + '")[' + inner + '];'
                        else:
                            out = inner
                        stack[-1][2].append(out)
                else:
                    m = re.match(r'<a\s+href="([^"]*)"', tok)
                    if tok.startswith('<em'):
                        stack.append(('em', None, []))
                    elif tok.startswith('<strong'):
                        stack.append(('strong', None, []))
                    elif tok.startswith('<sup'):
                        stack.append(('sup', None, []))
                    elif tok.startswith('<a'):
                        stack.append(('a', html.unescape(m.group(1)) if m else '', []))
                    else:
                        pass
            else:
                stack[-1][2].append(esc_markup(tok))
        while len(stack) > 1:
            tag, attr, content = stack.pop()
            stack[-1][2].append(''.join(content))
        return ''.join(stack[0][2])

    def render_placeholder(self, tok, maps, depth=0):
        if tok.startswith('⟦M') or tok.startswith('⟦LATEX'):
            v = maps.get(tok, '')
            if isinstance(v, str) and v.startswith('DISP:'):
                v = v[5:]
            tag, mt = math_typst(v, display=False)
            return '$' + mt + '$'
        if tok.startswith('⟦C'):
            c = maps.get(tok, '')
            c = c.replace('\\', '\\\\').replace('"', '\\"').replace('\n', '\\n').replace('\r', '')
            return '#raw("' + c + '");'
        if tok.startswith('⟦FN0:'):
            fnid = tok[len('⟦FN0:'):-1]
            blocks = self.fns.get(fnid, [])
            inners = []
            for b in blocks:
                if 'seg' in b:
                    zh, m = self.seg_zh(b['seg'])
                    inners.append(self.render_inline(zh, m, depth + 1))
            return '#footnote[' + '\n\n'.join(inners) + '];'
        if tok.startswith('⟦CIT'):
            c = maps.get(tok, '')
            c = re.sub(r'\(\s+', '(', c)
            c = re.sub(r'\s+\)', ')', c)
            c = re.sub(r'\s+([,.;:])', r'\1', c)
            return esc_markup(c)
        if tok.startswith('⟦IMG'):
            src = maps.get(tok, '')
            p = self.imgmap.get(src)
            if p:
                return '#image("' + p + '", width: 1.15em);'
            return ''
        return esc_markup(maps.get(tok, tok))

    def render_seg(self, sid):
        zh, maps = self.seg_zh(sid)
        return self.render_inline(zh, maps)

    def render_math(self, latex):
        tag, body = extract_tag(latex)
        _, mt = math_typst(latex, display=True)
        eq = '$\n' + mt + '\n$'
        if tag:
            return ('#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, '
                    + eq + ', text(size: 9pt)[' + esc_markup('(' + tag + ')') + '])]\n')
        return eq + '\n'

    def render_figure(self, b):
        imgs = []
        for src in b['images']:
            p = self.imgmap.get(src)
            if not p:
                continue
            if len(b['images']) == 1:
                w = (b.get('widths') or {}).get(src)
                if not b.get('caption'):
                    wp, hp = '45%', '8cm'
                elif w and w <= 260:
                    wp, hp = '40%', '9cm'
                elif w and w <= 350:
                    wp, hp = '52%', '10cm'
                elif w and w <= 420:
                    wp, hp = '62%', '11cm'
                else:
                    wp, hp = '72%', '13cm'
                imgs.append('image("' + p + '", width: ' + wp + ', height: ' + hp + ', fit: "contain")')
            else:
                imgs.append('image("' + p + '", width: 100%, height: 6cm, fit: "contain")')
        if not imgs:
            return ''
        multi_cap = len(imgs) > 1
        if multi_cap:
            imgs = [x.replace('height: 6cm', 'height: 6cm') for x in imgs]
        cap = 'none'
        if b.get('caption'):
            seg = self.segs[b['caption']]
            num = seg.get('num')
            zh, maps = self.seg_zh(b['caption'])
            txt = self.render_inline(zh, maps)
            if num:
                txt = '图 ' + esc_markup(num) + '　' + txt
            cap = '[' + txt + ']'
        imgstr = ',\n    '.join(imgs)
        if len(imgs) == 1:
            inner = imgs[0]
        else:
            ncol = min(len(imgs), 3)
            inner = 'grid(columns: (' + ', '.join(['1fr']*ncol) + '), column-gutter: 8pt, align: center + bottom,\n    ' + imgstr + ')'
        return ('#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[\n'
                '  #set par(first-line-indent: 0pt, justify: false)\n'
                '  #align(center, ' + inner.lstrip('#') + ')\n'
                + ('  #v(0.45em)\n  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 1.4em); #text(size: 9pt, fill: luma(55))[' + cap[1:-1] + ']]\n' if cap != 'none' else '')
                + ']\n')

    def render_callout(self, b):
        title = 'none'
        if b.get('title'):
            title = '[' + self.render_seg(b['title']) + ']'
        body = '\n\n'.join(self.render_block(x) for x in b['blocks'])
        return f'#callout("{b["ctype"]}", {title})[\n{body}\n]\n'

    def render_list(self, b):
        lines = []
        marker = '+' if b.get('ordered') else '-'
        for item in b['items']:
            # render item blocks; p -> inline
            chunks = []
            for x in item:
                if x['kind'] == 'p':
                    chunks.append(self.render_seg(x['seg']))
                elif x['kind'] == 'math':
                    chunks.append('\n' + self.render_math(x['latex']).strip() + '\n')
                else:
                    chunks.append('\n' + self.render_block(x))
            txt = ' '.join(c.strip() for c in chunks if c.strip())
            lines.append(f'{marker} {txt}')
        return '\n'.join(lines) + '\n'

    def render_table(self, b):
        rows = b['rows']
        ncol = max(len(r) for r in rows) if rows else 1
        out = []
        if b.get('caption'):
            out.append('#align(center)[#text(size: 9pt)[' + self.render_seg(b['caption']) + ']]')
        out.append(f'#table(\n  columns: {ncol},\n  align: left + horizon,\n  inset: 6pt,\n  stroke: 0.4pt + luma(180),\n')
        body_rows = []
        header_done = False
        for r, ishead in zip(rows, b['header']):
            cells = [self.render_seg(sid) for sid in r]
            cells += [''] * (ncol - len(cells))
            if ishead and not header_done:
                body_rows.append('  table.header(' + ', '.join('[' + (c if c.startswith('#strong[') else '#strong[' + c + ']') + ']' for c in cells) + '),')
                header_done = True
            else:
                body_rows.append('  ' + ', '.join('[' + c + ']' for c in cells) + ',')
        out.append('\n'.join(body_rows))
        out.append(')\n')
        return '\n'.join(out)

    def render_block(self, b):
        k = b['kind']
        if k == 'heading':
            lvl = b.get('level', 2)
            marks = '=' * min(lvl, 4)
            num = b.get('num', '')
            txt = self.render_seg(b['seg'])
            if num:
                txt = esc_markup(num) + '　' + txt
            return f'{marks} {txt}\n'
        if k == 'p':
            if self.segs[b['seg']]['src'].lstrip().startswith('<em>Page built at'):
                return ''
            return self.render_seg(b['seg']) + '\n'
        if k == 'dedication':
            return '#align(center)[#emph[' + self.render_seg(b['seg']) + ']]\n'
        if k == 'aside':
            return '#aside-note[' + self.render_seg(b['seg']) + ']\n'
        if k == 'code':
            code = b['code'].rstrip('\n')
            fence = raw_fence(code, 'r')
            return fence + '\n'
        if k == 'output':
            txt = b['text'].rstrip('\n')
            if not txt.strip():
                return ''
            return raw_fence(txt, '') + '\n'
        if k == 'math':
            return self.render_math(b['latex']) + '\n'
        if k == 'figure':
            return self.render_figure(b)
        if k == 'callout':
            return self.render_callout(b)
        if k == 'list':
            return self.render_list(b)
        if k == 'table':
            return self.render_table(b)
        if k == 'quote':
            inn = '\n'.join(self.render_block(x) for x in b['blocks'])
            return '#block(width: 92%, inset: (left: 14pt), stroke: (left: 1.6pt + luma(170)), above: 0.7em, below: 0.7em)[\n#set par(first-line-indent: 0pt)\n' + inn + ']\n'
        if k == 'references':
            if self.cid == '16':
                lines = []
                for e in b['entries']:
                    lines.append('#par(hanging-indent: 2em, leading: 1.35em)[#text(size: 8.8pt)[' + self.render_inline(e, {}) + ']]')
                return '\n\n'.join(lines) + '\n'
            # per-chapter references: compact list, skip duplicate heavy block? render compactly
            lines = ['#block(above: 1.2em, below: 0.8em)[']
            lines.append('#set par(first-line-indent: 0pt, leading: 1.35em)')
            lines.append('#text(size: 9pt, weight: "bold", fill: accent)[参考文献]')
            lines.append('#v(0.3em)')
            for e in b['entries']:
                lines.append('#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[' + self.render_inline(e, {}) + ']]')
            lines.append(']')
            return '\n'.join(lines) + '\n'
        return ''

    def render_chapter(self, title_zh=None, title_num=None):
        d = self.data
        lines = ['#import "../template.typ": *\n']
        title = title_zh or d['title_zh']
        if title_num is None:
            title_num = None if self.cid in ('00', '14', '15', '16') else str(int(self.cid))
        if self.cid == '16':
            lines.append('= 参考文献\n')
        elif self.cid == '14':
            lines.append('= 统计术语索引\n')
        elif self.cid == '15':
            lines.append('= 致谢\n')
        elif self.cid == '00':
            lines.append('= 引言\n')
        else:
            lines.append(f'= 第 {title_num} 章　{title}\n')
        for b in d['blocks']:
            out = self.render_block(b)
            if out:
                lines.append('\n' + out)
        return '\n'.join(lines) + '\n'


def raw_fence(text, lang=''):
    runs = re.findall(r'`+', text)
    n = max([len(r) for r in runs] + [2]) + 1
    f = '`' * n
    return f + lang + '\n' + text.rstrip('\n') + '\n' + f


def main():
    cache = json.loads(TR.read_text(encoding='utf-8')) if TR.exists() else {}
    meta = json.loads((EXT / 'meta.json').read_text(encoding='utf-8'))
    CHDIR.mkdir(parents=True, exist_ok=True)
    missing = []
    order = [f'{i:02d}' for i in range(17)]
    for cid in order:
        fp = EXT / f'ch{cid}.json'
        if not fp.exists():
            continue
        d = json.loads(fp.read_text(encoding='utf-8'))
        for sid, s in d['segments'].items():
            if s['src'].strip() and not cache.get(sid, {}).get('zh'):
                plain = TOKEN_RE.sub('', re.sub(r'<[^>]+>', '', s['src']))
                if re.search(r'[A-Za-z]', plain):
                    missing.append((sid, s['src'][:60]))
        r = ChapterRenderer(cid, d, cache)
        title_zh = meta[cid]['title_zh']
        out = r.render_chapter(title_zh=title_zh)
        (CHDIR / f'ch{cid}.typ').write_text(out, encoding='utf-8')
        print('rendered', cid, len(out))
    print('missing translations', len(missing), missing[:10])

    # main.typ
    main = '''#import "template.typ": *
#show: book

#cover-page()
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#align(center)[
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 22pt, weight: "bold", fill: accent)[目　录]
]
#v(0.6em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

'''
    for cid in order:
        if (CHDIR / f'ch{cid}.typ').exists():
            main += f'#include "chapters/ch{cid}.typ"\n'
    (PIPE / 'main.typ').write_text(main, encoding='utf-8')
    print('wrote main.typ')


if __name__ == '__main__':
    main()
