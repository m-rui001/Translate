# -*- coding: utf-8 -*-
"""Extract structured blocks from the source PDF into work/typst/goodresearchpractice/extracted/."""
import pymupdf, re, json, pathlib, sys, collections

ROOT = pathlib.Path(__file__).resolve().parents[3]
RAW = ROOT / 'work/typst/goodresearchpractice/raw/book.pdf'
OUT = ROOT / 'work/typst/goodresearchpractice/extracted'
OUT.mkdir(parents=True, exist_ok=True)

LIG = {'\ufb01': 'fi', '\ufb02': 'fl', '\ufb00': 'ff', '\ufb03': 'ffi', '\ufb04': 'ffl',
       '\u019f': 'ti', '\u00bc': '=', '\u2215': '/', '\u00a0': ' ', '\x01': '×',
       '\u00bd': '1/2'}
PAGENUM_RE = re.compile(r'^\d{1,3}$')

# manual hints: page -> list of {'type':'table'|'figure', 'bbox':[...], 'num':.., 'caption':..}
HINTS = {}


def norm(t):
    for k, v in LIG.items():
        t = t.replace(k, v)
    t = t.replace('´', "'")
    return t


def clean(t):
    t = norm(t)
    t = re.sub(r'[ \t]+', ' ', t).strip()
    return t


def join_lines(lines):
    out = ''
    for ln in lines:
        ln = ln.strip()
        if not ln:
            continue
        if not out:
            out = ln
            continue
        if out.endswith('-') and len(out) > 2 and out[-2].isalpha() and ln[:1].islower():
            out = out[:-1] + ln
        elif out.endswith('/') or out.endswith('–') or ln.startswith('/'):
            out = out + ln
        elif out.endswith('-') and len(out) > 2 and out[-2].isalpha():
            out = out + ln
        elif out.endswith('.') and ln[:1].isdigit():
            out = out + ln
        else:
            out = out + ' ' + ln
    return out


def get_page_footnotes(pg):
    """Detect bottom-of-page footnotes: lines whose first span is a small digit."""
    dd = pg.get_text('dict')
    rows = []
    for b in dd['blocks']:
        if b['type'] != 0:
            continue
        for l in b['lines']:
            txt = ''.join(x['text'] for x in l['spans'])
            if not txt.strip():
                continue
            rows.append({
                'spans': l['spans'], 'text': norm(txt).strip(),
                'x0': l['bbox'][0], 'y0': l['bbox'][1], 'y1': l['bbox'][3],
                'size': round(max(x['size'] for x in l['spans']), 1),
            })
    rows.sort(key=lambda r: r['y0'])
    notes = {}
    cur = None
    for r in rows:
        if r['y0'] < 520:
            continue
        sp0 = r['spans'][0]
        if sp0['size'] <= 6.8 and re.fullmatch(r'\d{1,2}', sp0['text'].strip()) and r['x0'] < 60:
            cur = sp0['text'].strip()
            # text after the number span
            rest = norm(''.join(x['text'] for x in r['spans'][1:])).strip()
            notes[cur] = [rest] if rest else []
        elif cur is not None and 8.0 <= r['size'] <= 9.0:
            notes[cur].append(r['text'])
        elif r['size'] > 9.2:
            cur = None
    return {k: join_lines(v) for k, v in notes.items()}, set(notes.keys())


def get_lines(page, fn_nums=None, fn_used=None):
    dd = page.get_text('dict')
    raw = []
    for b in dd['blocks']:
        if b['type'] != 0:
            continue
        for l in b['lines']:
            txt = ''.join(s['text'] for s in l['spans'])
            if not txt.strip():
                continue
            # replace footnote reference markers (small superscript digits) with tokens
            if fn_nums and l['bbox'][1] < 540:
                parts = []
                for s in l['spans']:
                    st = s['text']
                    if 6.7 <= s['size'] <= 7.3 and re.fullmatch(r'\d{1,2}', st.strip()) and st.strip() in fn_nums and st.strip() not in fn_used:
                        parts.append('⟦FN%s⟧' % st.strip())
                        fn_used.add(st.strip())
                    else:
                        parts.append(st)
                txt = ''.join(parts)
            sp = max(l['spans'], key=lambda s: len(s['text']))
            raw.append({
                'text': txt,
                'x0': l['bbox'][0], 'y0': l['bbox'][1], 'x1': l['bbox'][2], 'y1': l['bbox'][3],
                'size': round(max(s['size'] for s in l['spans']), 1),
                'font': sp['font'],
            })
    raw.sort(key=lambda d: (d['y0'], d['x0']))
    merged = []
    for d in raw:
        if merged and abs(d['y0'] - merged[-1]['y0']) < 2.6:
            m = merged[-1]
            if d['x0'] >= m['x1'] - 1.5:
                gap = d['x0'] - m['x1']
                if m['text'].strip() in ('•', '–', '■', '▪', '●', '□', '◦') and gap > 2:
                    m['text'] = m['text'].strip() + '  ' + d['text']
                else:
                    m['text'] = m['text'].rstrip() + (' ' if gap > 1.2 and not m['text'].endswith(' ') and not d['text'].startswith(' ') else '') + d['text']
                m['x1'] = max(m['x1'], d['x1'])
                m['y1'] = max(m['y1'], d['y1'])
                continue
            elif d['x1'] <= m['x0'] + 1.5:
                gap = m['x0'] - d['x1']
                m['text'] = d['text'].rstrip() + (' ' if gap > 1.2 else '') + m['text']
                m['x0'] = d['x0']
                m['y1'] = max(m['y1'], d['y1'])
                continue
        merged.append(dict(d))
    for m in merged:
        m['text'] = clean(m['text'])
    merged = [m for m in merged if m['text']]
    merged.sort(key=lambda d: (d['y0'], d['x0']))
    return merged


def find_heading_size(level):
    return {2: 11.5, 3: 11.0, 4: 10.5, 5: 10.0}.get(level, 10.0)


def norm_title(s):
    return re.sub(r'\s+', ' ', s).strip().lower()


def parse_toc(doc):
    toc = doc.get_toc()
    chapters = []
    cur = None
    for lvl, title, page in toc:
        if lvl == 1:
            cur = {'title': title.strip(), 'start': page, 'items': []}
            chapters.append(cur)
        else:
            if cur is None:
                continue
            m = re.match(r'^(\d+(?:\.\d+)*)\s+(.*)$', title.strip())
            num, t = (m.group(1), m.group(2)) if m else ('', title.strip())
            cur['items'].append({'level': lvl, 'num': num, 'title': t, 'page': page})
    chapters = [c for c in chapters if c['title'] not in ('Preface', 'Contents')]
    for i, c in enumerate(chapters):
        c['end'] = (chapters[i + 1]['start'] - 1) if i + 1 < len(chapters) else len(doc)
    return chapters


def get_rules(pg, x0=0, x1=999):
    hs = []
    for dr in pg.get_drawings():
        for it in dr['items']:
            if it[0] == 'l':
                p1, p2 = it[1], it[2]
                if abs(p1.y - p2.y) < 0.8 and abs(p2.x - p1.x) > 40 and min(p1.x, p2.x) < x1 and max(p1.x, p2.x) > x0:
                    hs.append(round((p1.y + p2.y) / 2, 1))
            elif it[0] == 're':
                r = it[1]
                if r.height < 1.5 and r.width > 40 and r.x0 < x1 and r.x1 > x0:
                    hs.append(round((r.y0 + r.y1) / 2, 1))
    return sorted(set(hs))


def table_rows(pg, bbox, head_rows=1):
    x0, y0, x1, y1 = bbox
    # columns from visual line starts
    lxs = []
    for b in pg.get_text('dict')['blocks']:
        if b['type'] != 0:
            continue
        for l in b['lines']:
            lx0, ly0, lx1, ly1 = l['bbox']
            if lx0 < x0 - 4 or lx0 > x1 + 1 or ly0 < y0 - 4 or ly0 > y1 + 2:
                continue
            t = ''.join(s['text'] for s in l['spans']).strip()
            if not t or t == '(continued)':
                continue
            lxs.append(lx0)
    words = []
    for w in pg.get_text('words'):
        wx0, wy0, wx1, wy1, txt = w[0], w[1], w[2], w[3], w[4]
        if wx0 < x0 - 4 or wx0 > x1 + 1 or wy0 < y0 - 4 or wy0 > y1 + 2:
            continue
        if txt.strip() == '(continued)':
            continue
        words.append({'x': wx0, 'y': wy0, 't': norm(txt)})
    if not words or not lxs:
        return [], []
    xs = sorted(lxs)
    clusters = []
    for x in xs:
        if clusters and x - clusters[-1][-1] < 16:
            clusters[-1].append(x)
        else:
            clusters.append([x])
    colx = [min(c) for c in clusters]

    def colof(x):
        idx = 0
        for i, cx in enumerate(colx):
            if x >= cx - 5:
                idx = i
        return idx

    rules = [r for r in get_rules(pg, x0, x1) if y0 < r < y1]

    def rule_between(a, b):
        return any(a + 0.8 < r < b - 0.8 for r in rules)

    c0 = [w for w in words if colof(w['x']) == 0]
    c0.sort(key=lambda w: (w['y'], w['x']))
    lines0 = []
    for w in c0:
        if lines0 and abs(w['y'] - lines0[-1][-1]['y']) < 3.0:
            lines0[-1].append(w)
        else:
            lines0.append([w])
    rows = []
    prev_y = None
    for ln in lines0:
        y = min(w['y'] for w in ln)
        if prev_y is None or (y - prev_y > 13.4) or rule_between(prev_y, y):
            rows.append(y)
        prev_y = y
    if not rows:
        rows = [min(w['y'] for w in words)]
    pre = [w for w in words if w['y'] < rows[0] - 1.2]
    if pre:
        rows.insert(0, min(w['y'] for w in pre))
    grid = [[[] for _ in colx] for _ in rows]
    for w in words:
        r = 0
        for i, ry in enumerate(rows):
            if w['y'] >= ry - 1.8:
                r = i
        c = colof(w['x'])
        grid[r][c].append(w)
    out = []
    for row in grid:
        cells = []
        for cell in row:
            ws = sorted(cell, key=lambda w: (w['y'], w['x']))
            lns = []
            cur = []
            cy = None
            for w in ws:
                if cy is None or abs(w['y'] - cy) < 3.6:
                    cur.append(w)
                    if cy is None:
                        cy = w['y']
                else:
                    cur.sort(key=lambda x: x['x'])
                    lns.append(' '.join(x['t'] for x in cur))
                    cur = [w]
                    cy = w['y']
            if cur:
                cur.sort(key=lambda x: x['x'])
                lns.append(' '.join(x['t'] for x in cur))
            cells.append(join_lines(lns))
        out.append(cells)
    keepc = [i for i in range(len(colx)) if any(r[i].strip() for r in out)]
    out = [[r[i] for i in keepc] for r in out]
    return out, colx


def extract_chapter(doc, ch, idx):
    start, end = ch['start'], ch['end']
    blocks = []
    meta = {'title': ch['title'], 'authors': '', 'affil': [], 'doi': '', 'outline': []}
    heads_by_page = {}
    for it in ch['items']:
        heads_by_page.setdefault(it['page'], []).append(it)

    state = {'ref': False, 'abstract': False, 'kw': False, 'oa': False}
    seen_abstract = False
    seen_kw = False
    para = None
    bullet = None
    last_y = None
    last_page = None

    def flush_para():
        nonlocal para, bullet, last_y
        if para is not None:
            txt = join_lines(para['lines'])
            if txt:
                blocks.append({'type': para['kind'], 'text': txt, 'page': para['page']})
            para = None
        if bullet is not None:
            items = []
            for it in bullet['items']:
                t = join_lines(it['lines'])
                if t:
                    items.append(t)
            if items:
                blocks.append({'type': 'bullet', 'items': items, 'page': bullet['page']})
            bullet = None

    meta['footnotes'] = {}
    fn_used = set()
    for p in range(start, end + 1):
        pg = doc[p - 1]
        fn_notes, fn_nums = get_page_footnotes(pg)
        if fn_notes:
            meta['footnotes'].update(fn_notes)
        lines = get_lines(pg, fn_nums, fn_used)
        keep = []
        # drop footnote source lines
        fn_texts = set(fn_notes.values())
        for l in lines:
            if l['y0'] < 50:
                continue
            if l['y0'] > 615 and PAGENUM_RE.match(l['text']):
                continue
            if fn_notes and l['y0'] > 520 and l['size'] <= 9.0:
                continue
            if p == start and (l['text'].startswith('# The Author') or 'Handbook of Experimental Pharmacology' in l['text'] or l['text'].startswith('https://doi.org/10.1007/164') or 'Good Research Practice in Non-Clinical' in l['text']):
                continue
            keep.append(l)
        # tables
        try:
            tf = pg.find_tables(strategy='lines')
            raw_tabs = [t for t in tf.tables if t.row_count >= 2 and t.col_count >= 2]
        except Exception:
            raw_tabs = []
        # merge fragments with same x-range and gap < 80
        raw_tabs.sort(key=lambda t: t.bbox[1])
        tabs = []
        for t in raw_tabs:
            bb = list(t.bbox)
            if tabs and abs(tabs[-1][0] - bb[0]) < 4 and abs(tabs[-1][2] - bb[2]) < 4 and bb[1] - tabs[-1][3] < 80:
                tabs[-1][3] = bb[3]
            else:
                tabs.append(bb)
        # hints
        for h in HINTS.get(p, []):
            if h['type'] == 'table':
                tabs.append(list(h['bbox']))
        tab_boxes = [tuple(t) for t in tabs]
        # figures
        figs = []
        for b in pg.get_text('dict')['blocks']:
            if b['type'] == 1:
                bb = b['bbox']
                if bb[2] - bb[0] > 45 and bb[3] - bb[1] > 45 and bb[1] > 50:
                    figs.append(bb)
        # ---- chapter opener ----
        if p == start:
            for l in keep:
                if abs(l['size'] - 12.0) < 0.3:
                    meta['authors'] = (meta['authors'] + ' ' + l['text']).strip()
            after = False
            for l in keep:
                if l['text'].strip() == 'Contents':
                    after = True
                    continue
                if after and ('....' in l['text'] or re.match(r'^(\d+(\.\d+)*|References)\s', l['text']) or l['text'].strip().startswith('References')):
                    continue
                if after and l['size'] <= 9.0 and l['y0'] < 395:
                    continue
                if after and l['size'] <= 9.0:
                    meta['affil'].append(l['text'])
                if 'https://doi.org/10.1007/164' in l['text']:
                    meta['doi'] = l['text'].strip()
                if l['text'].startswith('# The Author') and l['y0'] > 560:
                    meta['affil'].append(l['text'])
            # drop opener meta lines from content
            keep = [l for l in keep if not (l['size'] >= 11.9 or l['size'] <= 9.0 or l['size'] >= 15 or l['text'].strip() in ('Contents', 'Abstract', 'Keywords'))]

        # ---- headings ----
        head_keys = set()
        found_heads = {}
        for it in heads_by_page.get(p, []):
            sz = find_heading_size(it['level'])
            cand = [l for l in keep if abs(l['size'] - sz) < 0.25 and l['x0'] < 60 and ((it['num'] and l['text'].split(' ')[0] == it['num']) or (not it['num'] and norm_title(l['text']).startswith(norm_title(it['title'])[:10])))]
            if not cand:
                continue
            chosen = cand[0]
            y = chosen['y0']
            tl = [chosen]
            cy = chosen['y1']
            others = sorted([l for l in keep if l is not chosen and abs(l['size'] - sz) < 0.25 and l['y0'] > chosen['y0'] + 1 and l['y0'] - cy < 5.0], key=lambda l: l['y0'])
            for l in others[:3]:
                tl.append(l)
                cy = l['y1']
            # title text
            t0 = chosen['text']
            if it['num']:
                t0 = re.sub(r'^' + re.escape(it['num']) + r'\s*', '', t0)
            rest = [l['text'] for l in tl[1:] if l['x0'] > chosen['x0'] + 5]
            title = ' '.join([x for x in [t0] + rest if x]).strip()
            for l in tl:
                head_keys.add((round(l['y0'], 1), round(l['x0'], 1)))
            if it['num'] == '' and it['title'].strip() == 'References':
                title = 'References'
            found_heads[round(y, 1)] = {'type': 'heading', 'level': it['level'], 'num': it['num'], 'title': title, 'page': p, '_y': y}

        content = [l for l in keep if (round(l['y0'], 1), round(l['x0'], 1)) not in head_keys]

        def in_bbox(l, bb, pad=1.5):
            return (l['x0'] >= bb[0] - pad and l['x1'] <= bb[2] + pad and l['y0'] >= bb[1] - pad and l['y1'] <= bb[3] + pad)

        body_lines = []
        for l in content:
            if any(in_bbox(l, bb) for bb in tab_boxes):
                continue
            body_lines.append(l)
        # drop labels inside figure image bboxes
        b2 = []
        for l in body_lines:
            if any(in_bbox(l, bb, 2) for bb in figs) and l['size'] < 10.0:
                continue
            b2.append(l)
        body_lines = b2

        # captions
        cap_re = re.compile(r'^(Fig\.|Table)\s+(\d+)(\s*\(continued\))?\s*(.*)$')
        cap_groups = []
        body_rest = []
        i = 0
        while i < len(body_lines):
            l = body_lines[i]
            m = cap_re.match(l['text'])
            if m and l['size'] <= 9.4 and l['x0'] < 70:
                grp = [l]
                j = i + 1
                while j < len(body_lines):
                    n = body_lines[j]
                    if n['size'] <= 9.4 and abs(n['x0'] - 53.9) < 3.0 and (n['y0'] - grp[-1]['y1']) < 5.5 and not cap_re.match(n['text']):
                        grp.append(n)
                        j += 1
                    else:
                        break
                text = ' '.join(x['text'] for x in grp)
                m2 = cap_re.match(text)
                num = m2.group(2) if m2 else m.group(2)
                kind = 'fig' if (m.group(1) == 'Fig.') else 'table'
                rest = m2.group(4) if m2 else text
                cont = bool(m.group(3)) or ('(continued)' in text)
                cap_groups.append({'type': 'caption', 'kind': kind, 'num': num, 'cont': cont,
                                   'text': rest.strip(), 'page': p, '_y': l['y0']})
                i = j
            else:
                body_rest.append(l)
                i += 1

        events = list(found_heads.values())
        for t in tabs:
            bb = list(t)
            cap = None
            for c in cap_groups:
                if c['kind'] == 'table' and bb[1] - 45 <= c['_y'] <= bb[1] + 3:
                    cap = c
            for h in HINTS.get(p, []):
                if h['type'] == 'table' and abs(h['bbox'][1] - bb[1]) < 3:
                    if h.get('num') or h.get('caption'):
                        cap = None
                        num = h.get('num', '')
                        cap_txt = h.get('caption', '')
                    else:
                        num = cap['num'] if cap else ''
                        cap_txt = cap['text'] if cap else ''
                    break
            else:
                num = cap['num'] if cap else ''
                cap_txt = cap['text'] if cap else ''
            rows, colx = table_rows(pg, bb)
            events.append({'type': 'table', 'page': p, 'bbox': [round(v, 1) for v in bb], 'rows': rows,
                           'num': num, 'continues': bool(cap and cap['cont']),
                           'caption': cap_txt, '_y': (cap['_y'] if cap else bb[1])})
            if cap:
                cap_groups.remove(cap)
        for bb in figs:
            cap = None
            for c in cap_groups:
                if c['kind'] == 'fig' and (bb[3] - 30 <= c['_y'] <= bb[3] + 90):
                    cap = c
            num = cap['num'] if cap else ''
            cap_txt = cap['text'] if cap else ''
            for h in HINTS.get(p, []):
                if h['type'] == 'figure' and abs(h['bbox'][1] - bb[1]) < 6:
                    num = h.get('num', num)
                    cap_txt = h.get('caption', cap_txt)
            events.append({'type': 'figure', 'page': p, 'bbox': [round(v, 1) for v in bb],
                           'num': num, 'caption': cap_txt, '_y': bb[1]})
            if cap:
                cap_groups.remove(cap)
        for c in cap_groups:
            events.append(c)

        # ---- process body_rest lines ----
        body_rest.sort(key=lambda d: (d['y0'], d['x0']))
        items = []
        for e in sorted(events, key=lambda e: e['_y']):
            items.append((e['_y'] - 0.6, 0, e))
        for l in body_rest:
            items.append((l['y0'], 1, l))
        items.sort(key=lambda x: (x[0], x[1]))
        for y, order, e in items:
            if order == 0:
                if e['type'] in ('heading', 'figure', 'table', 'caption'):
                    flush_para()
                    ev = {k: v for k, v in e.items() if k != '_y'}
                    blocks.append(ev)
                    if e['type'] == 'heading' and e.get('title', '').strip() == 'References':
                        state['ref'] = True
                    para = None
                    bullet = None
                    last_y = y
                continue
            l = e
            t = l['text'].strip()
            if not t:
                continue
            # small dedicated markers
            if t == 'Abstract' and not seen_abstract and l['size'] <= 9.2:
                seen_abstract = True
                state['abstract'] = True
                continue
            if t == 'Keywords' and not seen_kw and l['size'] <= 9.2:
                seen_kw = True
                state['abstract'] = False
                state['kw'] = True
                continue
            if state['ref']:
                if t.startswith('Open Access This chapter'):
                    flush_para()
                    state['ref'] = False
                    state['oa'] = True
                elif l['size'] <= 9.4:
                    if para is not None and para.get('kind') == 'ref' and l['x0'] > 60 and (l['y0'] - last_y) < 12.5:
                        para['lines'].append(t)
                    else:
                        flush_para()
                        para = {'kind': 'ref', 'lines': [t], 'page': p}
                    last_y = l['y0']
                    continue
                else:
                    flush_para()
                    state['ref'] = False
            if state['oa']:
                if para is not None and para.get('kind') == 'oa':
                    para['lines'].append(t)
                else:
                    flush_para()
                    para = {'kind': 'oa', 'lines': [t], 'page': p}
                last_y = l['y0']
                continue
            if state['abstract']:
                if para is not None and para.get('kind') == 'abstract':
                    para['lines'].append(t)
                else:
                    flush_para()
                    para = {'kind': 'abstract', 'lines': [t], 'page': p}
                last_y = l['y0']
                continue
            if state['kw']:
                if l['size'] >= 9.8 and abs(l['x0'] - 53.9) < 2.0:
                    flush_para()
                    state['kw'] = False
                else:
                    if para is not None and para.get('kind') == 'keywords':
                        para['lines'].append(t)
                    else:
                        flush_para()
                        para = {'kind': 'keywords', 'lines': [t], 'page': p}
                    last_y = l['y0']
                    continue
            # bullet start (merged glyph + text at left margin)
            if l['x0'] < 60 and l['size'] >= 9.8 and (t[:2] in ('• ', '■ ', '▪ ', '● ', '□ ', '◦ ') or t in ('•', '–', '■')):
                flush_para()
                bullet = {'items': [{'lines': [t[2:].strip() if len(t) > 2 else '']}], 'page': p}
                last_y = l['y0']
                continue
            if bullet is not None:
                if l['size'] >= 9.8 and l['x0'] > 61 and (l['y0'] - last_y) < 16.5:
                    # nested item indicated by en-dash at the bullet text indent
                    if (t.startswith('– ') or t.startswith('- ')) and 63 < l['x0'] < 68:
                        bullet['items'].append({'lines': [t[2:].strip()]})
                    else:
                        bullet['items'][-1]['lines'].append(t)
                    last_y = l['y0']
                    continue
                flush_para()
            if abs(l['x0'] - 65.8) < 1.2 and l['size'] > 9.2:
                flush_para()
                para = {'kind': 'para', 'lines': [t], 'page': p}
                last_y = l['y0']
                continue
            else:
                if l['size'] > 9.2:
                    if para is not None and (l['y0'] - last_y) < 14.0 and para['kind'] in ('para', 'abstract', 'keywords'):
                        para['lines'].append(t)
                    else:
                        flush_para()
                        para = {'kind': 'para', 'lines': [t], 'page': p}
                    last_y = l['y0']
                else:
                    if para is not None and para.get('kind') == 'small' and (l['y0'] - last_y) < 13.5:
                        para['lines'].append(t)
                    else:
                        flush_para()
                        para = {'kind': 'small', 'lines': [t], 'page': p}
                    last_y = l['y0']
        flush_para()
    return meta, blocks


def main():
    doc = pymupdf.open(RAW)
    chapters = parse_toc(doc)
    only = sys.argv[1:] if len(sys.argv) > 1 else None
    for i, ch in enumerate(chapters, 1):
        cn = f'ch{i:02d}'
        if only and cn not in only:
            continue
        meta, blocks = extract_chapter(doc, ch, i)
        data = {'chapter': i, 'title': ch['title'], 'start': ch['start'], 'end': ch['end'], **meta, 'blocks': blocks}
        (OUT / f'{cn}.json').write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding='utf-8')
        cnt = {}
        words = 0
        for b in blocks:
            cnt[b['type']] = cnt.get(b['type'], 0) + 1
            if b['type'] in ('para', 'abstract'):
                words += len(b['text'].split())
        print(cn, ch['title'][:36], p0(ch) if False else (ch['start'], ch['end']), cnt, 'words~', words)


if __name__ == '__main__':
    main()
