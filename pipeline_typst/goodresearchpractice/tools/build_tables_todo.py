# -*- coding: utf-8 -*-
import json, re, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[3]
TR = ROOT / 'work/typst/goodresearchpractice/translated'
tabs = json.load(open(TR / 'tables_en.json', encoding='utf-8'))['tables']
todo = []
def need(s):
    if not s or not s.strip(): return False
    s = s.strip()
    if s in ('✓', '•', '–', '■', '×', '-', '·', '…', 'a', 'b', 'c', 'd'): return False
    if re.fullmatch(r'[\d\.,%\s/–—\-+:×]+', s): return False
    return bool(re.search(r'[A-Za-z]{2,}', s))
for t in tabs:
    base = f"T{t['ch']:02d}.{t['num']}"
    if t['caption']:
        todo.append({'id': base + '.cap', 'src': t['caption'].strip(), 'kind': 'tabcaption', 'ch': f"c{t['ch']:02d}"})
    if t.get('note'):
        todo.append({'id': base + '.note', 'src': t['note'].strip(), 'kind': 'tnote', 'ch': f"c{t['ch']:02d}"})
    for r, row in enumerate(t['rows']):
        for c, cell in enumerate(row):
            if need(cell):
                todo.append({'id': f'{base}.r{r}c{c}', 'src': cell.strip(), 'kind': 'cell', 'ch': f"c{t['ch']:02d}"})
json.dump(todo, open(TR / 'todo_tables.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('table segments', len(todo), 'chars', sum(len(x['src']) for x in todo))
