# -*- coding: utf-8 -*-
"""Extract structured text / figures / tables from the What If PDF into JSON."""
import fitz, re, json, pathlib
from collections import defaultdict

ROOT = pathlib.Path(__file__).resolve().parents[3]
PDF = ROOT / 'work/typst/causalinference/raw/whatif.pdf'
OUT = ROOT / 'work/typst/causalinference/extracted'
FIG = ROOT / 'work/typst/causalinference/figs'
OUT.mkdir(parents=True, exist_ok=True)
FIG.mkdir(parents=True, exist_ok=True)

PAGES = {
    'intro': (8, 9),
    'ch01': (12, 21), 'ch02': (22, 35), 'ch03': (36, 55), 'ch04': (56, 69),
    'ch05': (70, 83), 'ch06': (84, 99), 'ch07': (100, 117), 'ch08': (118, 133),
    'ch09': (134, 145), 'ch10': (146, 159),
    'ch11': (162, 171), 'ch12': (172, 183), 'ch13': (184, 195), 'ch14': (196, 207),
    'ch15': (208, 217), 'ch16': (218, 235), 'ch17': (236, 249), 'ch18': (250, 261),
    'ch19': (264, 275), 'ch20': (276, 285), 'ch21': (286, 313), 'ch22': (314, 331),
    'ch23': (332, 340),
    'refs': (341, 359),
}

def clean_char(t):
    t = t.replace('\ufb01', 'fi').replace('\ufb02', 'fl').replace('\ufb00', 'ff')
    t = t.replace('\ufb03', 'ffi').replace('\ufb04', 'ffl').replace('\xad', '-')
    return t

def span_text(s):
    f = s['font']
    t = clean_char(s['text'])
    if f == 'CMEX10':
        z = t.strip()
        if z == 'X': return '∏'
        if z == 'P': return '∑'
        if z == 'R': return '∫'
        if z == 'Q': return '∐'
        if z == 'h': return '('
        if z == 'i': return ')'
        if z == '\x02': return '('
        if z == '\x03': return ')'
        if z == '\x00': return '('
        if z == '\x01': return ')'
        if z == '\x14': return '['
        if z == '\x15': return ']'
        if z == '\x10': return '('
        if z == '\x11': return ')'
        if z == '\x12': return '('
        if z == '\x13': return ')'
        if z == '\x1a': return '('
        if z == '\x1b': return ')'
        if z == '\x08': return '−'
        # map any remaining control characters individually
        tt = t
        tt = tt.replace('\x03', ')').replace('\x02', '(').replace('\x01', ')').replace('\x00', '(')
        tt = tt.replace('\x15', ']').replace('\x14', '[').replace('\x11', ')').replace('\x10', '(')
        tt = tt.replace('\x13', ')').replace('\x12', '(').replace('\x1b', ')').replace('\x1a', '(')
        tt = tt.replace('\x08', '−')
        return tt
    t = t.replace('\x08', '−')
    return t

def get_spans(page):
    out = []
    d = page.get_text('dict')
    for b in d['blocks']:
        if b['type'] != 0:
            continue
        for l in b['lines']:
            lb = l['bbox']
            for s in l['spans']:
                x0, y0, x1, y1 = s['bbox']
                if y1 <= 25 or y0 >= 705:
                    continue
                out.append(dict(x0=x0, y0=y0, x1=x1, y1=y1,
                                ox=s['origin'][0], oy=s['origin'][1],
                                lx0=lb[0], lx1=lb[2], lsize=max(sp['size'] for sp in l['spans']),
                                size=round(s['size'], 2), font=s['font'],
                                text=clean_char(s['text'])))
    # PyMuPDF dict drops zero-width combining slash glyphs; use texttrace to recover ≠
    slashes = []
    try:
        for sp in page.get_texttrace():
            txt = ''.join(chr(c[0]) for c in sp['chars'])
            if '\u0338' in txt or '̸' in txt:
                xb = sp['bbox'][0]; yb = sp['bbox'][1]
                slashes.append((xb, yb))
    except Exception:
        pass
    if slashes:
        for s in out:
            st = s['text'].lstrip()
            if st.startswith('=') and st:
                for xb, yb in slashes:
                    if abs(s['x0'] - xb) < 1.8 and abs(s['y0'] - yb) < 2.5:
                        k = s['text'].find('=')
                        s['text'] = s['text'][:k] + '≠' + s['text'][k+1:]
                        break
    return out

def line_strings(page):
    res = []
    d = page.get_text('dict')
    for b in d['blocks']:
        if b['type'] != 0:
            continue
        for l in b['lines']:
            txt = ''.join(s['text'] for s in l['spans'])
            fonts = set(s['font'] for s in l['spans'])
            res.append(dict(text=txt, bbox=list(l['bbox']), fonts=fonts))
    return res

FIG_LABEL_RE = re.compile(r'^\s*Figure\s+(\d+\.\d+)\s*$')
TAB_LABEL_RE = re.compile(r'^\s*Table\s+(\d+\.\d+)\b\s*(.*)$')
BOX_TITLE_RE = re.compile(r'^\s*(Fine Point|Technical Point)\s+(\d+\.\d+)\s*$')

def extract_assets(doc):
    figmap, tabmap = {}, {}
    for pno, page in enumerate(doc):
        p1 = pno + 1
        lines = line_strings(page)
        flabs, tlabs = [], []
        for L in lines:
            fnts = L['fonts']
            if not any(f.startswith('CMSS') or f.startswith('CMCSC') for f in fnts):
                continue
            t = L['text'].strip()
            m = FIG_LABEL_RE.match(t)
            if m and L['bbox'][0] < 140:
                flabs.append((m.group(1), L['bbox']))
            m2 = TAB_LABEL_RE.match(t)
            if m2 and L['bbox'][0] < 100:
                tlabs.append((m2.group(1), L['bbox'], m2.group(2).strip()))
        imgs = []
        if p1 > 1:
            for im in page.get_images(full=True):
                for r in page.get_image_rects(im[0]):
                    if r.width > 25 and r.height > 12 and r.width < 600:
                        imgs.append((im[0], r))
        used = set()
        for num, lb in flabs:
            best = None
            for i, (xref, r) in enumerate(imgs):
                if i in used:
                    continue
                if r.y1 <= lb[1] + 2:
                    dist = lb[1] - r.y1
                elif r.y0 >= lb[3] - 2:
                    dist = r.y0 - lb[3]
                else:
                    dist = 0
                if dist < 85:
                    score = dist + 0.05 * abs((r.x0 + r.x1) / 2 - (lb[0] + lb[2]) / 2)
                    if best is None or score < best[0]:
                        best = (score, i, xref, r)
            if best is not None:
                used.add(best[1])
                xref, r = best[2], best[3]
                try:
                    data = doc.extract_image(xref)
                    ext = data.get('ext', 'png')
                    imgpath = FIG / f'fig_{num}.{ext}'
                    imgpath.write_bytes(data['image'])
                    figmap[num] = dict(file=str(imgpath), page=p1,
                                       w=round(r.width, 1), h=round(r.height, 1))
                except Exception as e:
                    print('fig extract fail', num, e)
            else:
                figmap[num] = dict(file=None, page=p1, w=None, h=None)
        # tables
        drawings = page.get_drawings()
        hlines = []
        for dr in drawings:
            for it in dr['items']:
                if it[0] == 'l':
                    a, b = it[1], it[2]
                    if abs(a.y - b.y) < 0.5 and abs(a.x - b.x) > 80:
                        x0_, x1_ = min(a.x, b.x), max(a.x, b.x)
                        if x0_ < 60 and x1_ > 130:
                            hlines.append(a.y)
                elif it[0] == 're':
                    r = it[1]
                    if r.width > 80 and r.height < 2 and r.x0 < 60:
                        hlines.append(r.y0)
        hlines.sort()
        tlabs_sorted = sorted(tlabs, key=lambda x: x[1][1])
        for ti, (num, lb, rest) in enumerate(tlabs_sorted):
            if num in tabmap:
                continue
            next_y = None
            for num2, lb2, r2 in tlabs_sorted[ti + 1:]:
                if lb2[1] > lb[1] + 5:
                    next_y = lb2[1]
                    break
            limit = min(lb[3] + 310, next_y - 2) if next_y else lb[3] + 310
            y_after = [y for y in hlines if y > lb[3] + 1 and y < limit]
            if y_after:
                ys = sorted(y_after)
                top = ys[0]
                bottom = ys[-1]
                clip = fitz.Rect(27, top - 2.5, 186, bottom + 2.5)
            else:
                clip = fitz.Rect(27, lb[3] + 2, 186, lb[3] + 200)
            pix = page.get_pixmap(matrix=fitz.Matrix(4, 4), clip=clip, alpha=False)
            imgpath = FIG / f'tab_{num}.png'
            pix.save(str(imgpath))
            tabmap[num] = dict(file=str(imgpath), page=p1,
                               w=round(clip.width, 1), h=round(clip.height, 1),
                               y0=round(clip.y0, 1), y1=round(clip.y1, 1), extra=rest)
    return figmap, tabmap

def build_rows(spans, min_size=8.8):
    """Group spans into visual rows by baseline; attach scripts/punctuation; keep <b> tags."""
    spans = [s for s in spans if s['text'].strip() != '']
    if not spans:
        return []
    is_cmex = lambda s: s['font'] == 'CMEX10'
    big_ops = ('∑', '∏', '∫', '∐')
    # main text spans: not small and not big CMEX10 glyphs
    main = [s for s in spans if s['size'] >= min_size and not is_cmex(s) and s['text'].strip() not in ('̸', '\u0338')]
    rest = [s for s in spans if s not in main]
    main.sort(key=lambda s: (s['oy'], s['x0']))
    rows = []
    for s in main:
        if rows and abs(s['oy'] - rows[-1]['base']) < 2.6:
            rows[-1]['spans'].append(s)
        else:
            rows.append(dict(base=s['oy'], spans=[s]))
    def row_ybounds(r):
        ys = [x['y0'] for x in r['spans']] + [x['y1'] for x in r['spans']]
        return min(ys), max(ys)
    # attach remaining spans (scripts, CMEX10 parens, big operators) to best overlapping / nearest row
    orphan = []
    for s in rest:
        sy0, sy1 = s['y0'], s['y1']
        scx = (s['x0'] + s['x1']) / 2
        best = None
        for r in rows:
            ry0, ry1 = row_ybounds(r)
            rx0 = min(x['x0'] for x in r['spans']); rx1 = max(x['x1'] for x in r['spans'])
            ov = max(0, min(sy1, ry1) - max(sy0, ry0))
            h = max(1.0, sy1 - sy0)
            # horizontal compatibility: within or close to row range
            if scx < rx0 - 60 or scx > rx1 + 60:
                continue
            if ov / h >= 0.45:
                score = 0 + abs(s['oy'] - r['base']) * 0.01
            else:
                d = abs(s['oy'] - r['base'])
                if d <= 5.5:
                    score = 1 + d
                else:
                    continue
            if best is None or score < best[0]:
                best = (score, r)
        if best is not None:
            best[1]['spans'].append(s)
        else:
            orphan.append(s)
    out = []
    for r in rows:
        ss = sorted(r['spans'], key=lambda s: s['x0'])
        base = r['base']
        parts = []
        script = None
        prev_x = None
        pending_accent = ''
        pending_neq = False
        for s in ss:
            t = span_text(s)
            if t == '':
                continue
            if '̸' in t or '\u0338' in t:
                raw_t = t
                t = t.replace('̸', '').replace('\u0338', '')
                if '=' in t:
                    t = t.replace('=', '≠', 1)
                else:
                    pending_neq = True
                if t.strip() == '':
                    # remember that a standalone slash occurred before next '='
                    pending_neq = True
                    prev_x = s['x1']
                    continue
            if pending_neq and t.strip():
                if '=' in t:
                    t = t.replace('=', '≠', 1)
                pending_neq = False
            ws = not t.strip()
            kind = 'normal'
            if s['size'] < min_size - 1.0:
                kind = 'sup' if s['oy'] < base - 0.9 else 'sub'
            elif s['font'] in ('CMSSBX10', 'CMBX10', 'CMBX12', 'CMBX7'):
                kind = 'bold'
            if kind in ('sup', 'sub') and ws:
                prev_x = s['x1']
                continue
            if pending_accent and not ws:
                t = t[0] + pending_accent + t[1:]
                pending_accent = ''
            if t.strip() in ('\u0302', '\u0303'):
                pending_accent = t.strip()
                prev_x = s['x1']
                continue
            if kind in ('sup', 'sub'):
                st = '^' if kind == 'sup' else '_'
                if script != st:
                    if script:
                        parts.append(('normal', ')'))
                    parts.append(('normal', st + '('))
                    script = st
                parts.append(('normal', t.strip()))
                prev_x = s['x1']
                continue
            if script:
                parts.append(('normal', ')'))
                script = None
            if parts:
                prev_text = parts[-1][1]
                if prev_x is not None:
                    gap = s['x0'] - prev_x
                    if gap > 1.6 and not prev_text.endswith(' ') and not t.startswith(' '):
                        parts.append(('normal', ' '))
            if parts and parts[-1][1].endswith(' ') and t.startswith(' '):
                t = t.lstrip(' ')
            parts.append((kind, t))
            prev_x = s['x1']
        if script:
            parts.append(('normal', ')'))
        if pending_accent:
            parts.append(('normal', pending_accent))
        text = ''
        open_tag = None
        buf = ''
        for k, t in parts:
            if k == 'bold':
                if open_tag != 'b':
                    if open_tag:
                        text += buf + f'</{open_tag}>'
                        buf = ''
                    text += '<b>'
                    open_tag = 'b'
                buf += t
            else:
                if open_tag:
                    text += buf + f'</{open_tag}>'
                    buf = ''
                    open_tag = None
                text += t
        if open_tag:
            text += buf + f'</{open_tag}>'
        text = re.sub(r'\s*̸\s*=\s*', ' ≠ ', text).replace('≠', '≠').replace('̸', '')
        text = re.sub(r'[ \t]+', ' ', text).strip()
        text = text.replace('<b></b>', '')
        if not text:
            continue
        out.append(dict(base=base, x0=min(s['x0'] for s in ss), x1=max(s['x1'] for s in ss),
                        y0=min(s['y0'] for s in ss), y1=max(s['y1'] for s in ss), text=text))
    out.sort(key=lambda r: r['base'])
    # merge big-operator rows with the following expression row
    merged = []
    i = 0
    while i < len(out):
        r = out[i]
        rt = r['text'].strip()
        if rt in big_ops and i + 1 < len(out):
            nxt = out[i + 1]
            if 0 < nxt['base'] - r['base'] < 18:
                lim = ''
                lims = [s for s in orphan if r['x0'] - 10 <= s['x0'] <= r['x1'] + 10 and r['base'] - 3 <= s['oy'] <= nxt['base'] + 16]
                lims.sort(key=lambda s: (s['oy'], s['x0']))
                for s in lims:
                    lt = span_text(s).strip()
                    if lt:
                        lim += lt
                if lim:
                    rt += '_(' + lim + ')'
                merged.append(dict(base=nxt['base'], x0=r['x0'], x1=nxt['x1'],
                                   y0=r['y0'], y1=nxt['y1'], text=rt + ' ' + nxt['text']))
                i += 2
                continue
        merged.append(r)
        i += 1
    return merged

def dehyphen(text):
    return re.sub(r'-\s*\n\s*([a-z])', r'\1', text)

def join_line(prev_t, t):
    if prev_t.endswith('-') and len(prev_t) > 1 and re.match(r'[a-z]', t[:1]):
        return prev_t[:-1] + t
    if prev_t.endswith('<b>') or t.startswith('</b>'):
        return prev_t + t
    return prev_t + ' ' + t

def rows_to_paragraphs(rows, base_x, indent_thresh=7.0, line_gap=13.8):
    blocks = []
    cur = None
    prev = None
    for r in rows:
        txt = r['text'].strip()
        if not txt:
            continue
        if re.fullmatch(r'\d+', txt) and r['x1'] < 320 and base_x > 100:
            # stray page number
            continue
        if txt.startswith('•'):
            if cur:
                blocks.append(cur)
                cur = None
            body = txt.lstrip('• ').strip()
            cur = dict(type='bullet', text=body, y0=r['y0'], y1=r['y1'], x0=r['x0'])
            prev = r
            continue
        new_para = False
        if cur is None or cur['type'] != 'para':
            new_para = True
        else:
            tt = re.sub(r'</?b>', '', txt)
            centered_formula = (r['x0'] > base_x + 25 and not re.search(r'[a-z]{3,}', tt))
            if r['x0'] > base_x + indent_thresh and not centered_formula:
                new_para = True
            elif prev is not None and r['base'] - prev['base'] > line_gap and prev['text'].rstrip().endswith(('.', '?', '!', ':', '”', '’', ')')):
                new_para = True
            elif prev is not None and prev['text'].rstrip().endswith(('.', '?', '!', ':')) and r['x0'] > base_x + 5:
                new_para = True
        if new_para:
            if cur:
                blocks.append(cur)
            cur = dict(type='para', text=txt, y0=r['y0'], y1=r['y1'], x0=r['x0'])
        else:
            cur['text'] = join_line(cur['text'], txt)
            cur['y1'] = r['y1']
        prev = r
    if cur:
        blocks.append(cur)
    for b in blocks:
        # merge bold tags split across line breaks
        b['text'] = re.sub(r'</b>\s+<b>', ' ', b['text'])
        b['text'] = re.sub(r'</b><b>', '', b['text'])
        b['text'] = dehyphen(b['text'].strip())
    return blocks

def main():
    doc = fitz.open(PDF)
    figmap, tabmap = extract_assets(doc)
    print('figures', len(figmap), 'nofile', [k for k, v in figmap.items() if not v['file']])
    print('tables', len(tabmap), sorted(tabmap, key=lambda x: [int(y) for y in x.split('.')]))

    page_spans = {}
    for pno in range(7, 359):
        page_spans[pno + 1] = get_spans(doc[pno])

    # per page metadata
    page_meta = {}
    for pno in range(7, 360):
        p1 = pno + 1
        page = doc[pno]
        lines = line_strings(page)
        meta = dict(fig_labels={}, tab_labels={}, boxes=[])
        for L in lines:
            fnts = L['fonts']
            if not any(f.startswith('CMSS') or f.startswith('CMCSC') for f in fnts):
                continue
            t = L['text'].strip()
            m = FIG_LABEL_RE.match(t)
            if m and L['bbox'][0] < 140:
                meta['fig_labels'][m.group(1)] = L['bbox']
            m2 = TAB_LABEL_RE.match(t)
            if m2 and L['bbox'][0] < 100:
                meta['tab_labels'][m2.group(1)] = (L['bbox'], m2.group(2).strip())
            mb = BOX_TITLE_RE.match(t)
            if mb:
                ytitle = L['bbox'][1]
                hl = []
                for dr in page.get_drawings():
                    for it in dr['items']:
                        if it[0] == 'l':
                            a, b = it[1], it[2]
                            if abs(a.y - b.y) < 0.5 and abs(a.x - b.x) > 400:
                                hl.append(a.y)
                above = [y for y in hl if y < ytitle]
                below = [y for y in hl if y > ytitle + 5]
                y0 = max(above) if above else ytitle - 20
                y1 = min(below) if below else ytitle + 80
                meta['boxes'].append(dict(kind='fine' if mb.group(1) == 'Fine Point' else 'technical',
                                          num=mb.group(2), y0=y0, y1=y1,
                                          title_bbox=L['bbox']))
        page_meta[p1] = meta

    parts = {1: 'Causal inference without models', 2: 'Causal inference with models',
             3: 'Causal inference for time-varying treatments'}
    part_of = {i: 1 for i in range(1, 11)}
    part_of.update({i: 2 for i in range(11, 19)})
    part_of.update({i: 3 for i in range(19, 24)})
    specs = [('intro', 0, 'Introduction: Towards less casual causal inferences', None)]
    for i in range(1, 24):
        specs.append((f'ch{i:02d}', i, None, part_of[i]))
    specs.append(('refs', None, 'References', None))

    chapters = []
    for cid, num, fixed_title, part in specs:
        p0, p1 = PAGES[cid]
        blocks = []
        if cid == 'refs':
            entries, cur = [], None
            for pno in range(p0, p1 + 1):
                spans = [s for s in page_spans[pno] if s['x0'] >= 185]
                for r in build_rows(spans):
                    t = r['text'].strip()
                    if not t or re.fullmatch(r'\d+', t):
                        continue
                    if cur is None or r['x0'] < 208 or r['base'] - cur['base'] > 15.5:
                        if cur:
                            entries.append(cur['text'])
                        cur = dict(text=t, base=r['base'])
                    else:
                        cur['text'] = join_line(cur['text'], t)
                        cur['base'] = r['base']
                if cur:
                    entries.append(cur['text'])
                    cur = None
            entries = [re.sub(r'\s+', ' ', dehyphen(e)).strip() for e in entries]
            blocks.append(dict(type='references', entries=entries))
            chapters.append(dict(id='refs', num=None, title='References', part=None, blocks=blocks))
            continue

        for pno in range(p0, p1 + 1):
            spans = page_spans[pno]
            meta = page_meta[pno]
            is_first = (pno == p0)
            consumed = set()
            def consume(s):
                for i, x in enumerate(spans):
                    if x is s:
                        consumed.add(i)
                        return
            # 1) boxes
            box_items = []
            for box in meta['boxes']:
                bspans = [s for s in spans if box['y0'] - 1 <= s['y0'] <= box['y1'] + 1]
                tb = box['title_bbox']
                title_sp = [s for s in bspans if (tb[1] - 2 <= s['y0'] <= tb[3] + 2 and s['x0'] >= tb[0] - 4 and s['x1'] <= tb[2] + 4 and s['font'] in ('CMSS10', 'CMSS9'))]
                bspans = [s for s in bspans if s not in title_sp]
                for s in title_sp:
                    consume(s)
                for s in bspans:
                    consume(s)
                rows = build_rows(bspans)
                pblocks = rows_to_paragraphs(rows, 35, indent_thresh=8.0, line_gap=13.8)
                for b in pblocks:
                    b.pop('x0', None)
                box_items.append(dict(y0=box['y0'], y1=box['y1'], kind='box',
                                      box=box['kind'], num=box['num'], blocks=pblocks))
            # 2) first page chapter title
            if is_first:
                for s in spans:
                    if s['y1'] < 125 and s['font'] in ('CMSS17', 'CMSS12', 'CMSSBX10', 'CMBX12') and s['size'] > 12:
                        consume(s)
            # 3) section headings
            heading_spans = [s for s in spans if s['font'] == 'CMSS12' and s['size'] > 13 and not any(spans[i] is s for i in consumed) and not (is_first and s['y1'] < 125)]
            heading_spans.sort(key=lambda s: (s['oy'], s['x0']))
            hrows = []
            for s in heading_spans:
                if hrows and abs(s['oy'] - hrows[-1]['base']) < 2.6:
                    hrows[-1]['spans'].append(s)
                else:
                    hrows.append(dict(base=s['oy'], spans=[s]))
            heading_items = []
            for hr in hrows:
                ss = sorted(hr['spans'], key=lambda s: s['x0'])
                txt = ''
                prev_x = None
                for s in ss:
                    t = clean_char(s['text'])
                    if txt and prev_x is not None and s['x0'] - prev_x > 1.5 and not txt.endswith(' ') and not t.startswith(' '):
                        txt += ' '
                    txt += t
                    prev_x = s['x1']
                    consume(s)
                txt = re.sub(r'\s+', ' ', txt).strip()
                if txt:
                    heading_items.append(dict(y0=min(s['y0'] for s in ss), y1=max(s['y1'] for s in ss),
                                              kind='heading', text=txt))
            # 4) figure labels
            fig_items = []
            for numf, lb in meta['fig_labels'].items():
                for s in spans:
                    if lb[1] - 2 <= s['y0'] <= lb[3] and lb[0] - 2 <= s['x0'] <= lb[2] + 2 and s['y1'] <= lb[3] + 1:
                        consume(s)
                fm = figmap.get(numf, {})
                wcm = max(6.0, min(15.0, fm['w'] * 0.0353 * 1.05)) if fm.get('w') else 8.0
                fig_items.append(dict(y0=lb[1], kind='figure', num=numf,
                                      file=pathlib.Path(fm['file']).name if fm.get('file') else None,
                                      wcm=round(wcm, 2)))
            # 5) table labels + table spans
            tab_items = []
            for numt, (lb, extra) in meta['tab_labels'].items():
                tm = tabmap.get(numt, {})
                for s in spans:
                    if abs(s['y0'] - lb[1]) < 5 and s['x0'] < 140:
                        consume(s)
                    elif tm and tm['y0'] - 2 <= s['y0'] <= tm['y1'] + 2 and s['x1'] <= 190:
                        consume(s)
                wcm = max(4.6, min(8.2, (tm.get('w') or 150) * 0.0353 * 1.12))
                tab_items.append(dict(y0=lb[1], kind='table', num=numt,
                                      file=pathlib.Path(tm['file']).name if tm.get('file') else None,
                                      wcm=round(wcm, 2), extra=extra))
            # 6) margin notes (left column lines, not consumed)
            note_spans = []
            for i, s in enumerate(spans):
                if i in consumed:
                    continue
                if s['lx1'] <= 192 and s['lx0'] > 25:
                    note_spans.append(s)
            note_items = []
            if note_spans:
                nrows = build_rows(note_spans)
                nblocks = rows_to_paragraphs(nrows, 31, indent_thresh=8.0, line_gap=13.6)
                for nb in nblocks:
                    if len(nb['text']) > 1:
                        note_items.append(dict(y0=nb['y0'], y1=nb['y1'], kind='note',
                                               block=dict(type='note', text=nb['text'])))
                for s in note_spans:
                    consume(s)
            # 7) body (everything else: full-width intro lines + main column lines)
            body_spans = [s for i, s in enumerate(spans) if i not in consumed and not (s['lx1'] <= 192 and s['lx0'] > 25)]
            body_rows = build_rows(body_spans)
            # classify rows: full-width intro rows start left of 150 and extend wide
            segs = []
            for r in body_rows:
                typ = 'intro' if (r['x0'] < 150 and r['x1'] > 300) else 'main'
                if segs and segs[-1][0] == typ:
                    segs[-1][1].append(r)
                else:
                    segs.append((typ, [r]))
            body_items = []
            eq_idx = 0
            MATH_WORDS = {'Pr', 'E', 'exp', 'log', 'Var', 'Cov', 'se', 'max', 'min', 'sup', 'inf',
                          'SD', 'CI', 'RR', 'RD', 'OR', 'ATE', 'LATE', 'NNT', 'iid', 'say', 'and', 'or',
                          'if', 'else', 'then', 'otherwise', 'I', 'D', 'H', 'S', 'Y', 'X', 'W', 'C',
                          'True', 'False', 'ii', 'iii', 'iv', 'vi', 'vii', 'viii', 'ix', 'xi'}
            def is_math_row(r):
                t = re.sub(r'</?b>', '', r['text']).strip()
                if len(t) < 3:
                    return False
                if not re.search(r'[=≠<>≤≥+−/∑∫∏∐^(]', t):
                    return False
                words = re.findall(r'[A-Za-z]{2,}', t)
                if any(w not in MATH_WORDS for w in words):
                    return False
                # reject lines that look like prose with punctuation
                if re.search(r'[a-z]{4,}', t):
                    return False
                return True
            for typ, rows in segs:
                base_x = 35 if typ == 'intro' else 190
                # find display-equation groups
                eq_groups = []
                i = 0
                while i < len(rows):
                    if is_math_row(rows[i]):
                        j = i
                        while j + 1 < len(rows) and is_math_row(rows[j + 1]) and rows[j + 1]['base'] - rows[j]['base'] < 16:
                            j += 1
                        grp = rows[i:j + 1]
                        prev = rows[i - 1] if i > 0 else None
                        nxt = rows[j + 1] if j + 1 < len(rows) else None
                        gap_above = (grp[0]['base'] - prev['base']) if prev else 99
                        gap_below = (nxt['base'] - grp[-1]['base']) if nxt else 99
                        centered = grp[0]['x0'] > base_x + 20
                        if (gap_above > 14.0 or centered) and (gap_below > 14.0 or centered):
                            eq_groups.append((i, j, grp))
                            i = j + 1
                            continue
                    i += 1
                eq_rows = set()
                for gi, (i0, j0, grp) in enumerate(eq_groups):
                    x0 = min(r['x0'] for r in grp); x1 = max(r['x1'] for r in grp)
                    y0 = min(r['y0'] for r in grp); y1 = max(r['y1'] for r in grp)
                    clip = fitz.Rect(max(25, x0 - 5), y0 - 2.5, min(540, x1 + 5), y1 + 2.5)
                    pix = doc[pno - 1].get_pixmap(matrix=fitz.Matrix(4, 4), clip=clip, alpha=False)
                    eq_idx += 1
                    eqdir = FIG / 'eq'
                    eqdir.mkdir(parents=True, exist_ok=True)
                    rel = f'eq/eq_{pno}_{eq_idx}.png'
                    pix.save(str(FIG / rel))
                    wcm = max(4.0, min(14.5, clip.width * 0.0353 * 0.95))
                    body_items.append(dict(y0=y0, y1=y1, kind='equation', file=rel, wcm=round(wcm, 2)))
                    for k in range(i0, j0 + 1):
                        eq_rows.add(k)
                runs, cur = [], []
                for k, r in enumerate(rows):
                    if k in eq_rows:
                        if cur:
                            runs.append(cur); cur = []
                    else:
                        cur.append(r)
                if cur:
                    runs.append(cur)
                for run in runs:
                    pbs = rows_to_paragraphs(run, base_x, indent_thresh=7.5, line_gap=13.8)
                    for pb in pbs:
                        if pb['type'] in ('para', 'bullet', 'heading') and re.fullmatch(r'\d+', pb['text'].strip()):
                            continue
                        body_items.append(dict(y0=pb['y0'], y1=pb['y1'], kind='block', block=pb))
            # 8) assemble in page order, attach notes to overlapping body block
            regular = box_items + heading_items + fig_items + tab_items + body_items
            regular.sort(key=lambda x: (x['y0'], 0 if x['kind'] == 'heading' else 1))
            seq = []   # each entry dict(block=..., y0, y1, is_note=False)
            for it in regular:
                if it['kind'] == 'heading':
                    blk = dict(type='heading', level=2, text=it['text'])
                    seq.append(dict(block=blk, y0=it['y0'], y1=it['y1'], is_note=False))
                elif it['kind'] == 'box':
                    blk = dict(type='box', box=it['box'], num=it['num'], blocks=it['blocks'])
                    seq.append(dict(block=blk, y0=it['y0'], y1=it['y1'], is_note=False))
                elif it['kind'] == 'figure':
                    blk = dict(type='figure', num=it['num'], file=it['file'], wcm=it['wcm'])
                    seq.append(dict(block=blk, y0=it['y0'], y1=it['y0'] + 60, is_note=False))
                elif it['kind'] == 'table':
                    blk = dict(type='table', num=it['num'], file=it['file'], wcm=it['wcm'], extra=it['extra'])
                    seq.append(dict(block=blk, y0=it['y0'], y1=it['y0'] + 60, is_note=False))
                elif it['kind'] == 'equation':
                    blk = dict(type='equation', file=it['file'], wcm=it['wcm'])
                    seq.append(dict(block=blk, y0=it['y0'], y1=it['y1'], is_note=False))
                else:
                    blk = it['block']
                    blk.pop('x0', None)
                    seq.append(dict(block=blk, y0=it['y0'], y1=it['y1'], is_note=False))
            for nt in note_items:
                ny0, ny1 = nt['y0'], nt['y1']
                best_idx, best_ov = None, 0
                for idx, e in enumerate(seq):
                    if e['is_note']:
                        continue
                    ov = max(0, min(ny1, e['y1']) - max(ny0, e['y0']))
                    if ov > best_ov:
                        best_ov, best_idx = ov, idx
                if best_idx is None:
                    cands = [idx for idx, e in enumerate(seq) if e['y0'] <= ny0]
                    best_idx = cands[-1] if cands else -1
                seq.insert(best_idx + 1, dict(block=nt['block'], y0=ny0, y1=ny1, is_note=True))
            for e in seq:
                blk = e['block']
                blocks.append(blk)

        # merge paragraph continuations across pages (skipping notes placed in between)
        merged = []
        for b in blocks:
            if b['type'] == 'para' and merged:
                k = len(merged) - 1
                while k >= 0 and merged[k]['type'] == 'note':
                    k -= 1
                if k >= 0 and merged[k]['type'] == 'para':
                    pt = merged[k]['text']
                    if not pt.rstrip().endswith(('.', '?', '!', ':', '”', '’', ')')) and b['text'][:1].islower():
                        merged[k]['text'] = join_line(pt, b['text'])
                        continue
            merged.append(b)
        chapters.append(dict(id=cid, num=num, title=fixed_title, part=part, blocks=merged))

    (OUT / 'chapters.json').write_text(json.dumps(chapters, ensure_ascii=False, indent=1), encoding='utf-8')
    (OUT / 'assets.json').write_text(json.dumps(dict(figures=figmap, tables=tabmap), ensure_ascii=False, indent=1), encoding='utf-8')
    for c in chapters:
        nb = len(c['blocks'])
        counts = defaultdict(int)
        for b in c['blocks']:
            counts[b['type']] += 1
        print(f"{c['id']:6s} blocks={nb:3d} para={counts['para']:3d} head={counts['heading']:2d} fig={counts['figure']:2d} tab={counts['table']:2d} note={counts['note']:3d} box={counts['box']:2d}")

if __name__ == '__main__':
    main()
