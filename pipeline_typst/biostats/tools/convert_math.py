# -*- coding: utf-8 -*-
"""Convert all LaTeX math fragments in extracted chapters to Typst math via pandoc."""
import json, re, glob, subprocess, pathlib

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/biostats/extracted'
CACHE = ROOT / 'work/typst/biostats/math_typst.json'

TOKEN_RE = re.compile(r'⟦[^⟦⟧]+⟧')


def extract_tag(latex):
    m = re.search(r'\\tag\*?\{([^{}]*)\}', latex)
    if m:
        return m.group(1).strip(), (latex[:m.start()] + latex[m.end():]).strip()
    return None, latex


def normalize(latex):
    latex = latex.strip()
    latex = re.sub(r'^\\(?=[A-Za-z])', r'\\', latex)
    latex = latex.replace('{\\tt ', '{\\mathtt{').replace('\\thickapprox', '\\approx')
    latex = latex.replace('\\scriptsize \\mbox{', '\\text{').replace('\\mbox{', '\\text{')
    latex = latex.replace('{\\cal ', '{\\mathcal{').replace('\\cal ', '\\mathcal{')
    latex = latex.replace('{\\large ', '{').replace('\\large ', '')
    latex = latex.replace('\\hline', '')
    latex = re.sub(r'\\begin\{array\}\{[^}]*\}', r'\\begin{matrix}', latex)
    latex = latex.replace('\\end{array}', '\\end{matrix}')
    return latex


def pandoc_batch(items, display):
    """items: list of (key, latex). Returns dict key -> typst content (without surrounding $)."""
    if not items:
        return {}
    parts = []
    for i, (key, latex) in enumerate(items):
        parts.append(f'MSMBMATHMARKER{i}\n')
        parts.append(f'$$\n{normalize(latex)}\n$$\n')
    md = '\n'.join(parts)
    p = subprocess.run(['pandoc', '-f', 'markdown', '-t', 'typst', '--wrap=none'],
                       input=md.encode('utf-8'), capture_output=True)
    out = p.stdout.decode('utf-8', errors='replace')
    chunks = re.split(r'MSMBMATHMARKER(\d+)\s*', out)
    res = {}
    # chunks: ['', idx, body, idx, body...]
    for i in range(1, len(chunks)-1, 2):
        idx = int(chunks[i])
        body = chunks[i+1].strip()
        # strip surrounding $ ... $
        b = body.strip()
        if b.startswith('$'):
            b = b[1:]
        if b.endswith('$'):
            b = b[:-1]
        b = b.strip()
        res[items[idx][0]] = b
    return res


def main():
    cache = json.loads(CACHE.read_text(encoding='utf-8')) if CACHE.exists() else {}
    for k in list(cache):
        if '$' in cache[k]:
            del cache[k]
    inline_items = {}
    display_items = {}
    for f in sorted(glob.glob(str(EXT / 'ch*.json'))):
        d = json.loads(open(f, encoding='utf-8').read())
        for sid, s in d['segments'].items():
            for tok, val in s.get('maps', {}).items():
                if tok.startswith('⟦M'):
                    if isinstance(val, str) and val.startswith('DISP:'):
                        v = val[5:]
                        tag, v = extract_tag(v)
                        k = 'D|' + v
                        if k not in cache:
                            display_items[k] = v
                    else:
                        v = val
                        tag, v = extract_tag(v)
                        k = 'I|' + v
                        if k not in cache:
                            inline_items[k] = v
        for b in d['blocks']:
            def walk(bs):
                for b in bs:
                    if b['kind'] == 'math':
                        v = b['latex']
                        tag, v = extract_tag(v)
                        k = 'D|' + v
                        if k not in cache:
                            display_items[k] = v
                    if 'blocks' in b:
                        walk(b['blocks'])
                    if b['kind'] == 'list':
                        for it in b['items']:
                            walk(it)
                    if b['kind'] == 'quote':
                        walk(b['blocks'])
            walk(d['blocks'])

    print('inline to convert', len(inline_items), 'display to convert', len(display_items))
    # batch in chunks of 200 formulas
    for group, disp in ((inline_items, False), (display_items, True)):
        items = list(group.items())
        for i in range(0, len(items), 200):
            chunk = items[i:i+200]
            res = pandoc_batch(chunk, disp)
            for k, v in chunk:
                cache[k] = res.get(k, v)
            print('converted', min(i+200, len(items)), '/', len(items))
    CACHE.write_text(json.dumps(cache, ensure_ascii=False, indent=0), encoding='utf-8')
    print('cache size', len(cache))
    # report failures (output equals input or empty)
    bad = [k for k, v in cache.items() if not v]
    print('empty conversions', len(bad))


if __name__ == '__main__':
    main()
