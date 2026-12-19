# -*- coding: utf-8 -*-
"""Extract bibliography entries from the arXiv HTML into Typst source (English preserved)."""
from pathlib import Path
from bs4 import BeautifulSoup
import re, html

ROOT = Path(__file__).resolve().parents[3]
RAW = ROOT / 'work/typst/mechinterp/raw'
OUT = ROOT / 'pipeline_typst/mechinterp/refs.typ'
soup = BeautifulSoup((RAW/'index.html').read_text(encoding='utf-8'), 'html.parser')
bib = soup.find('section', id='bib') or soup.find(id='bib')
items = bib.select('.ltx_bibitem')
lines = []
lines.append('// 参考文献（保留原文著录信息）')
lines.append('#set par(justify: false, first-line-indent: 0em, hanging-indent: 1.2em)')
lines.append('#set text(size: 8.5pt, lang: "en")')
lines.append('')
for it in items:
    ident = it.get('id','')
    blocks = it.find_all(class_='ltx_bibblock')
    parts = []
    for b in blocks:
        t = b.get_text(' ', strip=True)
        t = t.replace('\xa0',' ')
        t = re.sub(r'\s+',' ',t).strip()
        if t: parts.append(t)
    if not parts: continue
    txt = ' '.join(parts)
    # escape Typst special chars
    txt = txt.replace('\\', '\\\\')
    txt = txt.replace('#', '\\#').replace('$','\\$').replace('@','\\@').replace('*','\\*').replace('_','\\_').replace('<','\\<').replace('>','\\>').replace('~','\\~').replace('`','\\`')
    # preserve URLs as plain text (already escaped)
    lines.append(f'#par[{txt}]')
    lines.append('')
OUT.write_text('\n'.join(lines), encoding='utf-8')
print('refs', len(items), 'wrote', OUT, len(lines))
