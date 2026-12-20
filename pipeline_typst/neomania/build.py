#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Assemble Chinese chapter sources into Typst files, resolving footnote markers."""
import json, re, os, sys

BASE = os.path.dirname(os.path.abspath(__file__))
RAW = os.path.join(BASE, '..', '..', 'work', 'typst', 'neomania', 'raw')
TR = os.path.join(BASE, '..', '..', 'work', 'typst', 'neomania', 'translated')
CH = os.path.join(BASE, 'chapters')

FIG_BLOCKS = {
    '[[FIG:1.1]]': '#fig("1.1", [对问题“你曾尝试发表复现研究吗？”的调查回答。Baker (2016)。], fig-1-1()) <fig-1-1>',
    '[[FIG:1.2]]': '#fig("1.2", [科学活动的四阶段模型（及相应危机），箭头表示知识稳健性的提升。作者绘图。], fig-1-2()) <fig-1-2>',
    '[[FIG:2.1]]': '#fig("2.1", [1975—2014 年 PubMed 摘要中“innovative”“novel”“groundbreaking”“unprecedented”等词的相对频率随时间的变化。改编自 Vinkers 等 (2015)。], fig-2-1()) <fig-2-1>',
    '[[FIG:2.2]]': '#fig("2.2", [“innovation”一词随时间的频率变化（Google Ngram）。注意 1960 年代以来的稳步上升。#footnote[另见第 3 章。]], fig-2-2()) <fig-2-2>',
    '[[FIG:3.1]]': '#fig("3.1", [美国大学历年获授美国专利数量。注意 1980 年代初的陡增——这一增长紧随《拜杜法案》。圆点为 1963—1984 年，方块为 1985—1997 年。改编自 Tseng & Raudensky (2014)。], fig-3-1()) <fig-3-1>',
    '[[FIG:4.1]]': '#fig("4.1", [各学科数据集的下载量分布。横轴：数据集标识；纵轴：下载量。Quarati & Raffaghelli (2022)。], fig-4-1()) <fig-4-1>',
    '[[FIG:5.1]]': '#fig("5.1", [在库恩看来，科学以循环方式进步。常规科学（缓慢、新颖性少）应当也的确构成科学工作的大宗。作者绘图。], fig-5-1()) <fig-5-1>',
    '[[FIG:6.1]]': '#fig("6.1", [OMERACT 方法论的三个阶段。说明见正文。OMERACT (2021)。], fig-6-1()) <fig-6-1>',
    '[[FIG:6.2]]': '#fig("6.2", [面向资助者的方案示意图。资助者首先组织共识会议，由研究者和其他利益相关者以自下而上的方式确定并发展研究纲领（见图 1.2）；随后资助者以四种方式（方案 1—4）支持选定的研究纲领。作者绘图。], fig-6-2()) <fig-6-2>',
}

def clean_urls(s):
    s = re.sub(r'\s+', ' ', s).strip()
    # join URL pieces broken across lines, including the next token if it looks like path/domain
    def repl(m):
        return m.group(0).replace(' ', '')
    s = re.sub(r'https?://[^\s]+(?: [^\s]+)*', repl, s)
    # fix spaces introduced inside domain/path by PDF copying
    s = s.replace('https:// doi.', 'https://doi.').replace('https://doi. org', 'https://doi.org')
    s = s.replace('http:// ', 'http://').replace('https:// ', 'https://')
    s = s.replace('- ', '-') if False else s
    return s

def esc(s):
    # Typst markup-safe
    s = s.replace('\\', '\\\\')
    s = s.replace('#', '\\#')
    s = s.replace('$', '\\$')
    # escape square brackets not part of markup? in content mode brackets are literal unless preceded by #; leave
    return s

def auto_footnote(t):
    t = clean_urls(t)
    if t.startswith('Ibid'):
        m = re.match(r'Ibid\.?,?\s*pp?\.\s*([\d–-]+)\.?', t)
        if m:
            return '同上，第 ' + m.group(1) + ' 页。'
        return '同上。'
    if t == 'Personal communication.':
        return '私人通信。'
    if 'quoted in' in t and t.startswith('See '):
        m = re.match(r'See (.*?);?\s*quoted in (.*?)(?:, p\. (\d+))?\.?$', t)
        if m:
            x = re.sub(r'(\d{4})', r'\1', m.group(1))
            return '参见 ' + x + '；转引自 ' + m.group(2) + ('，第 ' + m.group(3) + ' 页' if m.group(3) else '') + '。'
    # generic See ...
    m = re.match(r'^See(?: also)?(?:,?\s*(?:e\.g\.,?|again,?))?\s+(.*)$', t)
    if m and len(t) < 160:
        body = m.group(1)
        body = body.replace('et al.', '等').replace(' & ', ' 与 ')
        body = re.sub(r'\bpp?\.\s*([\d–-]+)', lambda mm: '第 ' + mm.group(1) + ' 页', body)
        body = body.replace(', and references therein', '，及其中的参考文献')
        if body.startswith('e.g., '):
            body = body[6:]
        body = body.rstrip('.')
        return '参见 ' + body + '。'
    m = re.match(r'^For an overview, see\s+(.*)$', t)
    if m:
        body = m.group(1).replace('et al.', '等').replace(' & ', ' 与 ')
        return '综述参见 ' + body.rstrip('.') + '。'
    return None

def load_overrides():
    p = os.path.join(TR, 'fn_overrides.json')
    if os.path.exists(p):
        return json.load(open(p, encoding='utf-8'))
    return {}

def build_chapter(src_name, out_name, fn_name=None):
    src_path = os.path.join(TR, src_name)
    text = open(src_path, encoding='utf-8').read()
    fn_name = fn_name or src_name.replace('_zh.txt', '')
    fn_path = os.path.join(TR, f'fn_{fn_name}_en.json')
    overrides = load_overrides()
    fns_en = json.load(open(fn_path, encoding='utf-8')) if os.path.exists(fn_path) else {}
    fns_zh = {}
    missing = []
    for k, v in fns_en.items():
        ok = f'{fn_name}-{k}'
        if ok in overrides:
            fns_zh[k] = overrides[ok]
        else:
            a = auto_footnote(v)
            if a is None:
                missing.append((ok, v))
                a = '（待译）' + v
            fns_zh[k] = a
    # replace markers with sentinels
    tokens = {}
    def fm(m):
        n = m.group(1)
        if n not in fns_zh:
            print('WARN missing footnote', fn_name, n)
            return ''
        tok = f'\x01F{n}\x01'
        tokens[tok] = '#footnote[' + esc(fns_zh[n]) + ']'
        return tok
    text = re.sub(r'\[\^(\d+)\]', fm, text)
    out = []
    for blk in re.split(r'\n\s*\n', text.strip()):
        b = blk.strip()
        if not b:
            continue
        if b in FIG_BLOCKS:
            out.append(FIG_BLOCKS[b])
        elif b.startswith('[[RAW:'):
            rel = b[6:-2]
            out.append(open(os.path.join(BASE, rel), encoding='utf-8').read())
        elif b.startswith('[[CHAPTER:'):
            m = re.match(r'\[\[CHAPTER:(\d+)\|(.*)\]\]$', b)
            out.append(f'#chapter-heading("{m.group(1)}", [{m.group(2)}])')
        elif b.startswith('## '):
            out.append('== ' + esc(b[3:].strip()))
        elif b.startswith('### '):
            out.append('=== ' + esc(b[4:].strip()))
        elif b.startswith('# '):
            out.append('#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[' + esc(b[2:].strip()) + ']')
        elif b.startswith('> '):
            out.append('#quote-block[' + esc(b[2:].strip()) + ']')
        elif b.startswith('#quote-block['):
            out.append(b)
        elif b.startswith('@@'):
            out.append(b[2:].strip())
        else:
            out.append(esc(b))
    body = '\n\n'.join(out)
    for tok, val in tokens.items():
        body = body.replace(tok, val)
    os.makedirs(CH, exist_ok=True)
    with open(os.path.join(CH, out_name), 'w', encoding='utf-8') as f:
        f.write('#import "../template.typ": *\n#import "../figures.typ": *\n\n' + body + '\n')
    print(f'built {out_name}: footnotes={len(fns_zh)}, missing={len(missing)}')
    for k, v in missing:
        print('  MISSING', k, '|', v)

if __name__ == '__main__':
    pairs = [
        ('ch1_zh.txt', '01_polycrisis.typ', 'ch1'),
        ('ch2_zh.txt', '02_neomania.typ', 'ch2'),
        ('ch3_zh.txt', '03_history.typ', 'ch3'),
        ('ch4_zh.txt', '04_open_science.typ', 'ch4'),
        ('ch5_zh.txt', '05_coordination.typ', 'ch5'),
        ('ch6_zh.txt', '06_programmes.typ', 'ch6'),
        ('ch7_zh.txt', '07_epilogue.typ', 'ch7'),
    ]
    if len(sys.argv) > 1:
        names = sys.argv[1:]
        pairs = [p for p in pairs if p[2] in names]
    for a, b, n in pairs:
        if os.path.exists(os.path.join(TR, a)):
            build_chapter(a, b, n)
