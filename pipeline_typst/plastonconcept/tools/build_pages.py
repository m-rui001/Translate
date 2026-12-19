# -*- coding: utf-8 -*-
"""Prepare cleaned per-chapter page bodies and captions for translation."""
import os, re, json

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
RAW = os.path.join(ROOT, "work", "typst", "plastonconcept", "raw")
PAGES = os.path.join(RAW, "pages")

CHAPTERS = [
    dict(ch=1, part=1, start=10, end=37, refs=(37, 41), title_en="Proposing the Concept of Plaston and Strategy to Manage Both High Strength and Large Ductility in Advanced Structural Materials, on the Basis of Unique Mechanical Properties of Bulk Nanostructured Metals",
         title_zh="提出塑变子概念及兼顾先进结构材料高强度与大延展性的策略——基于块体纳米结构金属的独特力学性能",
         authors="Nobuhiro Tsuji, Shigenobu Ogata, Haruyuki Inui, Isao Tanaka, Kyosuke Kishida",
         cut_start=r'(?m)^1\.1\s*\n+\s*Introduction', cut_end=r'N\. Tsuji \(B\)'),
    dict(ch=2, part=2, start=43, end=60, refs=(60, 62), title_en="Free-energy-based Atomistic Study of Nucleation Kinetics and Thermodynamics of Defects in Metals; Plastic Strain Carrier “Plaston”",
         title_zh="基于自由能的金属缺陷形核动力学与热力学原子尺度研究——塑性应变载体“塑变子”",
         authors="Shigenobu Ogata",
         cut_start=r'(?m)^2\.1\s*\n+\s*Introduction', cut_end=r'S\. Ogata \(B\)'),
    dict(ch=3, part=2, start=63, end=83, refs=(83, 84), title_en="Atomistic Study of Disclinations in Nanostructured Metals",
         title_zh="纳米结构金属中向错的原子尺度研究",
         authors="Tomotsugu Shimokawa",
         cut_start=r'(?m)^3\.1\s*\n+\s*Introduction', cut_end=r'T\. Shimokawa \(B\)'),
    dict(ch=4, part=2, start=85, end=95, refs=(95, 96), title_en="Collective Motion of Atoms in Metals by First Principles Calculations",
         title_zh="第一性原理计算研究金属中原子的集体运动",
         authors="Isao Tanaka, Atsushi Togo",
         cut_start=r'(?m)^4\.1\s*\n+\s*Introduction', cut_end=r'I\. Tanaka \(B\)'),
    dict(ch=5, part=2, start=97, end=120, refs=(120, 121), title_en="Descriptions of Dislocation via First Principles Calculations",
         title_zh="第一性原理计算描述位错",
         authors="Tomohito Tsuru",
         cut_start=r'(?m)^5\.1\s*\n+\s*Introduction', cut_end=r'T\. Tsuru \(B\)'),
    dict(ch=6, part=3, start=123, end=134, refs=(134, 135), title_en="Plaston—Elemental Deformation Process Involving Cooperative Atom Motion",
         title_zh="塑变子——涉及原子协同运动的基本变形过程",
         authors="Haruyuki Inui, Kyosuke Kishida",
         cut_start=r'(?m)^6\.1\s*\n+\s*Introduction', cut_end=r'H\. Inui \(B\)'),
    dict(ch=7, part=3, start=136, end=157, refs=(157, 159), title_en="TEM Characterization of Lattice Defects Associated with Deformation and Fracture in α-Al2O3",
         title_zh="α-Al₂O₃ 中与变形和断裂相关晶格缺陷的 TEM 表征",
         authors="Eita Tochigi, Bin Miao, Shun Kondo, Naoya Shibata, Yuichi Ikuhara",
         cut_start=r'(?m)^7\.1\s*\n+\s*Introduction', cut_end=r'E\. Tochigi \(B\)'),
    dict(ch=8, part=3, start=160, end=196, refs=(196, 198), title_en="Nanomechanical Characterization of Metallic Materials",
         title_zh="金属材料的纳米力学表征",
         authors="Takahito Ohmura",
         cut_start=r'(?m)^8\.1\s*\n+\s*Nanomechanical', cut_end=r'T\. Ohmura \(B\)'),
    dict(ch=9, part=3, start=199, end=213, refs=(213, 214), title_en="Synchrotron X-ray Study on Plaston in Metals",
         title_zh="金属中塑变子的同步辐射 X 射线研究",
         authors="Hiroki Adachi",
         cut_start=r'Methods that can be used to reinforce', cut_end=r'H\. Adachi \(B\)'),
    dict(ch=10, part=3, start=215, end=233, refs=(233, 236), title_en="Microstructural Crack Tip Plasticity Controlling Small Fatigue Crack Growth",
         title_zh="控制小疲劳裂纹扩展的微观结构裂纹尖端塑性",
         authors="Motomichi Koyama, Hiroshi Noguchi, Kaneaki Tsuzaki",
         cut_start=r'(?m)^10\.1\s*\n+\s*Introduction: Small Crack Problem', cut_end=r'M\. Koyama · K\. Tsuzaki'),
    dict(ch=11, part=4, start=238, end=255, refs=(255, 258), title_en="Designing High-Mn Steels",
         title_zh="高锰钢设计",
         authors="Takahiro Sawaguchi",
         cut_start=r'(?m)^11\.1\s*\n+\s*Introduction', cut_end=r'T\. Sawaguchi \(B\)'),
    dict(ch=12, part=4, start=259, end=275, refs=(275, 278), title_en="Design and Development of Novel Wrought Magnesium Alloys",
         title_zh="新型变形镁合金的设计与开发",
         authors="Taisuke Sasaki, Kazuhiro Hono",
         cut_start=r'(?m)^12\.1\s*\n+\s*Introduction', cut_end=r'T\. Sasaki \(B\)'),
]

SPECIAL_BODY = {
    31: ("grain. Dislocations", None),
    107: ("The energy factors", "Two peaks"),
    111: ("where Ac is the area", None),
    216: ("Ritchie 1984) (Fig. 10.1(a)).", None),
}

def parse_page_text(t):
    t = t.replace('\r\n', '\n')
    m = re.match(r'^=== PAGE (\d+) ===\n', t)
    if m: t = t[m.end():]
    # split captions
    cap_re = re.compile(r'\n?\[(FIGURE|TABLE)[^\]]*\]\s*(.*?)(?=\n\[(?:FIGURE|TABLE)[^\]]*\]|\Z)', re.S)
    caps = []
    first = len(t)
    for mm in cap_re.finditer(t):
        first = min(first, mm.start())
        typ = mm.group(1)
        body = mm.group(2).strip()
        if typ == 'FIGURE':
            num_m = re.match(r'Fig\.\s*(\d+\.\d+)', body)
            if num_m:
                caps.append({"num": num_m.group(1), "caption_en": body})
        else:
            tnum = re.match(r'Table\s*(\d+\.\d+)', body)
            caps.append({"table": tnum.group(1) if tnum else "?", "caption_en": body})
    body = t[:first].strip()
    return body, caps

out = {}
for cfg in CHAPTERS:
    ch = cfg['ch']
    pages = []
    for pn in range(cfg['start'], cfg['end'] + 1):
        raw = open(os.path.join(PAGES, f"{pn:03d}.txt"), encoding="utf-8").read()
        body, caps = parse_page_text(raw)
        # strip References and Open Access from body if present on first refs page
        mm = re.search(r'(?m)^References\s*$', body)
        if mm:
            body = body[:mm.start()].strip()
        # strip open access boilerplate
        body = re.sub(r'Open Access This chapter.*', '', body, flags=re.S).strip()
        if pn in SPECIAL_BODY:
            st, en = SPECIAL_BODY[pn]
            i = body.find(st)
            if i >= 0:
                body = body[i:]
            if en:
                j = body.find(en)
                if j >= 0:
                    body = body[:j + len(en)]
        if pn == cfg['start']:
            m1 = re.search(cfg['cut_start'], body)
            if m1:
                body = body[m1.start():]
            else:
                print('WARN cut_start not found ch', ch, pn)
            m2 = re.search(cfg['cut_end'], body)
            if m2:
                body = body[:m2.start()].strip()
            else:
                print('WARN cut_end not found ch', ch, pn)
            body = re.sub(r'\n+\s*\n+', '\n\n', body).strip()
        # normalize unicode ligatures / weird spaces
        body = body.replace('\ufb01', 'fi').replace('\ufb02', 'fl').replace('\ufb00', 'ff').replace('\ufb03', 'ffi').replace('\ufb04', 'ffl')
        pages.append({"page": pn, "body_en": body, "caps": caps})
    out[ch] = {"cfg": cfg, "pages": pages}
    print(f"ch{ch}: {len(pages)} pages, caps={sum(1 for p in pages for c in p['caps'] if 'num' in c)}, tables={sum(1 for p in pages for c in p['caps'] if 'table' in c)}")

json.dump(out, open(os.path.join(RAW, "pages_clean.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
