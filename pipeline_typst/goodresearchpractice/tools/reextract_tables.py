# -*- coding: utf-8 -*-
"""Re-extract table rows for existing extracted JSONs with the improved table_rows()."""
import json, glob, pathlib, sys, pymupdf
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import extract as E

ROOT = pathlib.Path(__file__).resolve().parents[3]
doc = pymupdf.open(ROOT / 'work/typst/goodresearchpractice/raw/book.pdf')
for f in sorted(glob.glob(str(ROOT / 'work/typst/goodresearchpractice/extracted/ch*.json'))):
    d = json.load(open(f, encoding='utf-8'))
    changed = 0
    for b in d['blocks']:
        if b['type'] == 'table' and b.get('bbox'):
            rows, colx = E.table_rows(doc[b['page'] - 1], b['bbox'])
            b['rows'] = rows
            changed += 1
    if changed:
        json.dump(d, open(f, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        print(f[-9:-5], 'tables', changed)
