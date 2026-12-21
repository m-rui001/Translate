# -*- coding: utf-8 -*-
"""Build translation todo list from extracted chapter JSONs (+ preface)."""
import json, glob, re, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/goodresearchpractice/extracted'
TR = ROOT / 'work/typst/goodresearchpractice/translated'
TR.mkdir(parents=True, exist_ok=True)

CJK = re.compile(r'[\u4e00-\u9fff]')


def needs_translation(s):
    if not s or not s.strip():
        return False
    s = s.strip()
    if s in ('✓', '•', '–', '■', '×', '-', '·', '…'):
        return False
    if re.fullmatch(r'[\d\.,%\s/–—\-+:×]+', s):
        return False
    return bool(re.search(r'[A-Za-z]{2,}', s))


def main():
    todo = []
    seen = set()

    def add(sid, src, kind, ch, ctx=''):
        src = src.strip()
        if not needs_translation(src):
            return
        if sid in seen:
            return
        seen.add(sid)
        todo.append({'id': sid, 'src': src, 'kind': kind, 'ch': ch, 'ctx': ctx[:80]})

    for f in sorted(glob.glob(str(EXT / 'ch*.json'))):
        d = json.load(open(f, encoding='utf-8'))
        ch = d['chapter']
        cn = f'c{ch:02d}'
        bl = d['blocks']
        for i, b in enumerate(bl):
            bid = f'{cn}.b{i:03d}'
            t = b['type']
            if t == 'heading':
                if b.get('title'):
                    add(f'{bid}.h', b['title'], 'heading', ch)
            elif t in ('para', 'abstract', 'oa', 'small'):
                add(bid, b['text'], t, ch)
            elif t == 'keywords':
                add(bid, b['text'], 'keywords', ch)
            elif t == 'bullet':
                for j, it in enumerate(b['items']):
                    add(f'{bid}.{j}', it, 'bullet', ch)
            elif t == 'caption':
                add(f'{bid}.cap', b['text'], 'caption', ch)
            elif t == 'figure':
                if b.get('caption') and b.get('num'):
                    add(f'{bid}.cap', b['caption'], 'figcaption', ch)
            elif t == 'table':
                if b.get('caption') and b.get('num'):
                    add(f'{bid}.cap', b['caption'], 'tabcaption', ch)
                for r, row in enumerate(b.get('rows', [])):
                    for c, cell in enumerate(row):
                        add(f'{bid}.r{r}c{c}', cell, 'cell', ch, ctx=f"table col {c}")
        # footnotes: translate non-URL ones
        for n, txt in (d.get('footnotes') or {}).items():
            if 'http' in txt or txt.strip().startswith('www'):
                continue
            add(f'{cn}.fn.{n}', txt, 'footnote', ch)

    (TR / 'todo.json').write_text(json.dumps(todo, ensure_ascii=False, indent=1), encoding='utf-8')
    chars = sum(len(x['src']) for x in todo)
    print('segments', len(todo), 'chars', chars, 'est batches', (chars // 3000) + 1)


if __name__ == '__main__':
    main()
