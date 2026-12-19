# -*- coding: utf-8 -*-
"""Fill skeleton placeholders with translated segments and write chapters."""
import json, re, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parents[3]
WORK = ROOT / 'work/typst/compgenomics'
SKEL = WORK / 'skeleton'
PIPE = ROOT / 'pipeline_typst/compgenomics'
CH = PIPE / 'chapters'
CACHE = WORK / 'translated/zh.json'

CHAPTERS = ['ch00_preface','ch00_author','ch01','ch02','ch03','ch04','ch05',
            'ch06','ch07','ch08','ch09','ch10','ch11']

def build_refs(src: str) -> str:
    s = src
    s = s.replace('#heading(level: 1, numbering: none)[References]',
                  '#heading(level: 1, numbering: none)[参考文献]')
    # wrap the outer bibliography block with hanging-indent styling
    if s.startswith('#heading'):
        idx = s.find('#block[')
        if idx != -1:
            s = s[:idx] + '#refs-wrap[' + s[idx + len('#block['):]
            s = s.replace('\n#block[', '\n#block(above: 0.85em, below: 0.85em)[')
    return s

def main():
    require = '--allow-missing' not in sys.argv
    cache = json.loads(CACHE.read_text(encoding='utf-8')) if CACHE.exists() else {}
    missing = []
    for cid in CHAPTERS:
        skel = (SKEL / f'{cid}.typ').read_text(encoding='utf-8')
        used = sorted(set(re.findall(r'⟦(S\d+)⟧', skel)))
        def repl(m):
            sid = m.group(1)
            key = f'{cid}__{sid}'
            ent = cache.get(key)
            meta = json.loads((WORK / 'meta' / f'{cid}.json').read_text(encoding='utf-8'))
            src = meta.get(sid, {}).get('src', '')
            if ent and ent.get('src') == src:
                return ent['zh']
            missing.append((cid, sid))
            return src or m.group(0)
        out = re.sub(r'⟦(S\d+)⟧', repl, skel)
        out = re.sub(r'(\$[^\n]*?\$)\s*\{\\#(eq-[A-Za-z0-9_-]+)\}', r'\1 <\2>', out)
        out = re.sub(r'@((?:fig|sec|tbl|eq)-[A-Za-z0-9_-]+)', r'#ref(<\1>)', out)
        eqnums = {'eq-logLik': '5.1', 'eq-llog': '5.2', 'eq-L2norm': '5.3'}
        def eqline(m):
            num = eqnums[m.group(2)]
            return ('#align(center)[#grid(columns: (1fr, auto), align: (center + horizon, right + horizon), '
                    'column-gutter: 1em, $' + m.group(1) + '$, text(size: 9.5pt)[(' + num + ')])] <' + m.group(2) + '>')
        out = re.sub(r'^\$(.*)\$ <(eq-[A-Za-z0-9_-]+)>$', eqline, out, flags=re.M)
        def eqref(m):
            lab = m.group(1)
            return '式 (' + eqnums[lab] + ')' if lab in eqnums else m.group(0)
        out = re.sub(r'#ref\(<(eq-[A-Za-z0-9_-]+)>\)', eqref, out)
        def fixcite(m):
            inner = m.group(1)
            if '$' in inner or '\\' in inner:
                return m.group(0)
            return '\\(' + inner + ')'
        out = re.sub(r'\\\(([^）)\n]{1,140})）', fixcite, out)
        if cid == 'ch01':
            out = out.replace('image("../figures/centDogma.png", width: 100.0%)', 'cetz-central-dogma()')
        if cid == 'ch09':
            out = out.replace('image("../figures/Jaccard.png", width: 30.0%)', 'cetz-jaccard()')
        out = '#import "../template.typ": *\n#import "../cetzfigs.typ": *\n\n' + out
        (CH / f'{cid}.typ').write_text(out, encoding='utf-8')
        print(f'{cid}: placeholders={len(used)} chars={len(out)}')
    refs = (WORK / 'extracted/refs.typ').read_text(encoding='utf-8')
    (CH / 'refs.typ').write_text('#import "../template.typ": *\n\n' + build_refs(refs), encoding='utf-8')
    print(f'refs: chars={len(refs)}')
    print(f'missing={len(missing)}')
    if missing:
        print('first missing:', missing[:10])
        if require:
            sys.exit(1)

if __name__ == '__main__':
    main()
