# -*- coding: utf-8 -*-
"""组装《概率编程导论》Typst 源文件。"""
import re, pathlib, json, subprocess, sys
ROOT = pathlib.Path(__file__).resolve().parents[3]
WORK = ROOT / 'work/typst/probprog'
PIPE = ROOT / 'pipeline_typst/probprog'
sys.path.insert(0, str(PIPE / 'tools'))
from build_typst import Converter, balanced

CH_TITLES = {
    'ch1': '引言',
    'ch2': '一种无递归的概率语言',
    'ch3': '基于图的推断',
    'ch4': '基于求值器的推断',
    'ch5': '一种带递归的概率语言',
    'ch6': '跨消息接口的推断',
    'ch7': '可微模型中的推断',
    'ch8': '深度概率编程',
    'ch9': '结论',
}

def load_labels():
    labels = json.loads((WORK / 'labels.json').read_text(encoding='utf-8'))
    labels['sec:hoppl-addr'] = {'type': 'sec', 'num': '6.1', 'chapter': 6}
    return labels

def load_bib():
    bbl = (ROOT / 'work/typst/probprog/raw/src/pp-tutorial-arxiv.bbl').read_text(encoding='utf-8')
    items = []
    pat = re.compile(r'\\bibitem\[\\protect\\citeauthoryear\{(.*?)\}\{([^{}]*)\}\]\{([^}]+)\}(.*?)(?=\\bibitem|\\end\{thebibliography\})', re.S)
    for m in pat.finditer(bbl):
        author = re.sub(r'\s+', ' ', m.group(1)).strip()
        year = m.group(2).strip()
        key = m.group(3).strip()
        body = m.group(4).strip()
        items.append({'key': key, 'author': author, 'year': year, 'body': body})
    return {it['key']: it for it in items}, items

def combine_chunks(ch):
    man = json.loads((WORK / 'chunks/manifest.json').read_text(encoding='utf-8'))
    names = [m['name'] for m in man if m['ch'] == ch]
    parts = []
    missing = []
    for n in names:
        p = WORK / 'chunks' / f'{n}_zh.tex'
        if not p.exists():
            missing.append(n); continue
        parts.append(p.read_text(encoding='utf-8').strip())
    return '\n\n'.join(parts), missing

def clean_typst_headings(typ, ch_num):
    # pandoc 输出： "== 1.1 标题" / "=== ..." / "==== ..." 已经带编号
    # 清理空行过多
    typ = re.sub(r'^<[^>]+>\s*$\n?', '', typ, flags=re.M)
    typ = re.sub(r'\n{4,}', '\n\n\n', typ)
    return typ.strip() + '\n'

def build_chapters(only=None):
    labels = load_labels()
    bib, items = load_bib()
    man = json.loads((WORK / 'chunks/manifest.json').read_text(encoding='utf-8'))
    chapters = ['ch1', 'ch2', 'ch3', 'ch4', 'ch5', 'ch6', 'ch7', 'ch8', 'ch9']
    logs = {}
    for ch in chapters:
        if only and ch not in only:
            continue
        text, missing = combine_chunks(ch)
        if not text:
            print('SKIP', ch, 'missing', missing); continue
        conv = Converter(ch, str(int(ch[2:])), labels, bib)
        typ = conv.convert(text)
        typ = clean_typst_headings(typ, int(ch[2:]))
        num = int(ch[2:])
        title = CH_TITLES[ch]
        header = f'#import "template.typ": *\n\n= 第 {num} 章 {title}\n\n'
        out = header + typ
        (PIPE / f'{ch}.typ').write_text(out, encoding='utf-8')
        logs[ch] = conv.log
        print(ch, 'chars', len(out), 'blocks', conv.block_count, 'inline', conv.inline_count, 'warn', len(conv.log), 'missing', missing, flush=True)
        if conv.log:
            for l in conv.log[:8]:
                print('   ', l[:180])
    (WORK / 'convert_log.json').write_text(json.dumps(logs, ensure_ascii=False, indent=1), encoding='utf-8')

def build_front():
    labels = load_labels()
    bib, items = load_bib()
    # abstract + ack
    for key, name in [('abstract', 'abstract'), ('ack', 'ack')]:
        text, missing = combine_chunks(key)
        conv = Converter(key, '0', labels, bib)
        typ = conv.convert(text)
        (PIPE / f'front_{name}.typ').write_text('#import "template.typ": *\n' + typ.strip() + '\n', encoding='utf-8')
        print('front', key, len(typ), 'missing', missing)
    # notation
    text, missing = combine_chunks('notation')
    conv = Converter('notation', '0', labels, bib)
    # notation 使用特殊编号：中文标题由各 \section 保留编号 0.x，需改为“符号说明”子节
    text = re.sub(r'\\section\{', r'\\subsection{', text)
    typ = conv.convert(text)
    typ = re.sub(r'^== 0\.\d+ ', '== ', typ, flags=re.M)
    (PIPE / 'front_notation.typ').write_text('#import "template.typ": *\n' + typ.strip() + '\n', encoding='utf-8')
    print('front notation', len(typ), 'missing', missing, 'warn', len(conv.log))
    for l in conv.log[:10]:
        print('  ', l[:180])

def build_refs():
    bib, items = load_bib()
    print('bib items', len(items))
    # 将每条参考文献的 LaTeX 正文交给 pandoc 转换
    chunks = []
    for i, it in enumerate(items):
        chunks.append((i, it))
    # 批量：用标题作为分隔
    doc_parts = []
    for i, it in chunks:
        doc_parts.append(f'\\section*{{ZREFMARK{i}}}\n\n{it["body"]}\n')
    doc = '\n\n'.join(doc_parts)
    p = subprocess.run(['pandoc', '-f', 'latex', '-t', 'typst'], input=doc, capture_output=True, text=True, encoding='utf-8', timeout=120)
    out = p.stdout
    # 按标题切分
    parts = re.split(r'^#heading\(level: 1, numbering: none\)\[ZREFMARK(\d+)\]\s*$', out, flags=re.M)
    entries = {}
    for i in range(1, len(parts), 2):
        idx = int(parts[i]); body = parts[i+1].strip()
        body = re.sub(r'^<[^>]+>\s*$', '', body, flags=re.M).strip()
        entries[idx] = body
    lines = ['#import "template.typ": *\n', '= 参考文献\n', '#set par(first-line-indent: 0em, justify: false)\n', '#set text(size: 9.2pt)\n']
    for i, it in chunks:
        body = entries.get(i, it['body']).replace('\n\n', ' ')
        body = re.sub(r'\n+', ' ', body).strip()
        lines.append(f'#block(inset: (left: 1.5em), above: 0.45em, below: 0.45em)[{body}]\n')
    (PIPE / 'refs.typ').write_text('\n'.join(lines), encoding='utf-8')
    print('refs written', len(items))

if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'all'
    if cmd == 'chapters':
        build_chapters(sys.argv[2:] or None)
    elif cmd == 'front':
        build_front()
    elif cmd == 'refs':
        build_refs()
    else:
        build_front(); build_chapters(); build_refs()
