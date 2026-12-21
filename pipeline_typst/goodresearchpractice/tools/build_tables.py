# -*- coding: utf-8 -*-
"""Build final table specs (English cells) for translation + assembly."""
import json, pathlib, re

ROOT = pathlib.Path(__file__).resolve().parents[3]
EXT = ROOT / 'work/typst/goodresearchpractice/extracted'
TR = ROOT / 'work/typst/goodresearchpractice/translated'

CH = {}
for i in range(1, 22):
    CH[f'ch{i:02d}'] = json.load(open(EXT / f'ch{i:02d}.json', encoding='utf-8'))


def bl(cn, i):
    return CH[cn]['blocks'][i]


def find_table(cn, num):
    for b in CH[cn]['blocks']:
        if b['type'] == 'table' and b.get('num') == str(num) and b.get('caption'):
            return b
    return None


def bullets_to_mid(cell):
    """Turn 'a – b – c' style cells into 'a · b · c'."""
    if '– ' in cell:
        parts = [p.strip() for p in re.split(r'– ', cell) if p.strip()]
        if len(parts) > 1:
            return ' · '.join(parts)
    return cell


TABLES = []


def add(ch, num, rows, widths, header=1, caption=None, note='', colspans=None, orig=None, font=8.4):
    if caption is None and orig is not None:
        t = find_table(f'ch{ch:02d}', orig)
        caption = t['caption'] if t else ''
    TABLES.append({'ch': ch, 'num': str(num), 'caption': caption or '', 'rows': rows,
                   'widths': widths, 'header': header, 'note': note,
                   'colspans': {f'{k[0]},{k[1]}': list(v) for k, v in (colspans or {}).items()}, 'font': font})


# ---------------- ch01 ----------------
add(1, '1.1', [
    ['Principle', 'Meaning'],
    ['Attributable', 'The source of data is identified: who/when created a record and who/when/why changed a record'],
    ['Legible', 'Information is clear and readable. In other words, documentation is comprehensive and understandable without need for specific software or knowledge'],
    ['Contemporaneous', 'Information is recorded at the time of data generation and/or event observation'],
    ['Original', 'Source information is available and preserved in its original form'],
    ['Accurate', 'There are no errors or editing without documented amendments'],
], [0.27, 0.73], caption='The ALCOA principles (first part of ALCOA+)')
add(1, '1.2', [
    ['Principle', 'Meaning'],
    ['Complete', 'All data is recorded, including repeat or reanalysis performed'],
    ['Available', 'Data is available and accessible at any time for review or audit and for the lifetime of the record'],
    ['Consistent', 'Harmonized documentation process is constantly applied'],
    ['Enduring', 'Data is preserved and retrievable during its entire lifetime'],
], [0.27, 0.73], caption='Additional elements of the ALCOA+ principles')
add(1, '1.3', [
    ['Risk factor', 'Severity', '', ''],
    ['', 'Low', 'Medium', 'High'],
    ['Quality 1', '1', '3', '9'],
    ['Quality 2', '1', '3', '9'],
    ['Business 1', '1', '3', '9'],
    ['Business 2', '1', '3', '9'],
], [0.34, 0.22, 0.22, 0.22], header=2, caption='Example of a 3 × 3 risk scoring matrix (risk score = severity × likelihood)',
   colspans={(0, 1): (1, 3)})

# ---------------- ch03 ----------------
add(3, '3.1', [
    ['', 'In private sector nonclinical research', 'In academic nonclinical research', 'In EBM'],
    ['Outcomes and deliverables',
     'Patents (intellectual property) · Decision to move a compound to clinical development · Nonregulated study reports · CRO study reports, data for customers · Additions to catalog',
     'Publications · Patents (intellectual property) · Study reports and data provided to public or private funders',
     'Recommendations · Guidelines · Treatment decisions'],
    ['Process', 'Purpose in biopharma companies and CROs', 'Purpose in academia', 'Relevant EBM feature'],
    ['Initiating a research project',
     'Driven by company strategy · Triggered by prior data, exploratory studies, literature · CROs: mainly triggered by requests from customers and market opportunities',
     'Driven by science and funding opportunities · Triggered by prior data, exploratory studies, literature, serendipity',
     'Framing a question, collecting all available data, and ranking quality of evidence'],
    ['Existence and use of guidelines',
     'Company nonclinical quality and compliance rules, best research practice guidelines, patent department rules',
     'Variable; rules of institutions, funding agencies, grant applications, journals, built into collaborations',
     'Guidelines on use of EBM and EBM guidelines'],
    ['Use of experimental bias reduction measures in study design and execution',
     'Variable; field-dependent · Detailed study plans usually mandatory for compounds selected to enter clinical development (less so for early test compounds) and systematically used by CROs',
     'Variable; field-dependent; funding or grant-dependent; increasing due to pressure from funders, journals, peers; awareness that credibility is suffering',
     'Core feature of EBM: studies with lowest risk of bias assumed to be most reliable'],
    ['Biostatistics: access and use',
     'Company biostatisticians and software (mostly proprietary); mandatory review of statistical analyses for compounds entering clinical development · CROs: variable',
     'Variable, somewhat “do-it-yourself”: depending on statistical literacy or access to relevant expertise; widespread use of commercially available suites, free online tools',
     'Adequate study power · Meta-analyses'],
    ['Data: integrity, access, and sharing',
     'Electronic lab notebooks, electronic data storage, dedicated budgets · Mandatory archive of all data and metadata for clinical stage compounds · Restricted company-only access',
     'Variable, depending on institution and resources, in particular to fund long-term safekeeping of data · Ability to access data highly variable',
     'Access to all data in real time'],
], [0.19, 0.30, 0.28, 0.23], header=1, orig=1,
    note='EBM evidence-based medicine; CRO contract research organization.')
add(3, '3.2', [
    ['Contributing factors', 'In biopharma companies and CROs', 'In academia'],
    ['Awareness and knowledge of risks of bias or misconduct',
     'Multiple levels of review and quality control can highlight unconscious biases · In-house training programs on responsible conduct of research increasingly common',
     'Growing number of online material and training programs (see examples in Sect. 2.2)'],
    ['Risk factors conducive to bias or misconduct',
     '“Pace of business”: compensation linked to performance/timelines, competitive landscape, career aspirations, customer deadlines',
     '“Publish or perish”: priority given to novel findings due to academic competition, career aspirations, funding mechanisms, and durations'],
    ['Measures and incentives to increase responsible conduct',
     'Occasional individual performance metrics · CROs: responsible conduct linked to credibility, a key factor of company success',
     'Recognition, publication, citation in leading journals with strict reporting guidelines, awards for reproducibility attempts (e.g., https://www.ecnp.eu/researchinnovation/ECNP-Preclinical-Network-Data-Prize.aspx)'],
], [0.24, 0.38, 0.38], header=1, orig=2)

# ---------------- ch04 ----------------
b37 = bl('ch04', 37)
b39 = bl('ch04', 39)
r41 = [list(r) for r in b37['rows']]
r41[4][1] = (r41[4][1].rstrip() + ' ' + b39['rows'][0][1].strip()).strip()
r41[4][2] = (r41[4][2].rstrip() + ' ' + b39['rows'][0][2].strip()).strip()
add(4, '4.1', r41, [0.16, 0.48, 0.36], header=1, orig=1)
add(4, '4.2', bl('ch04', 44)['rows'], [0.22, 0.78], header=1, orig=2)
add(4, '4.3', bl('ch04', 45)['rows'], [0.22, 0.78], header=1, orig=3)

# ---------------- ch05 ----------------
r51 = [list(r) for r in bl('ch05', 37)['rows']]
for r in r51:
    for i, c in enumerate(r):
        if c.strip() == '' and i > 0:
            r[i] = '–'
add(5, '5.1', r51, [0.56, 0.22, 0.22], header=1, orig=1,
    note='+++ strongly recommended; ++ recommended; + optional; (+) possibly useful; – not applicable.')

# ---------------- ch06 ----------------
add(6, '6.1', bl('ch06', 17)['rows'], [0.25, 0.25, 0.25, 0.25], header=1, orig=1)
add(6, '6.2', [
    ['Subject ID'] + [str(i) for i in range(1, 17)],
    ['Group ID', '4', '1', '1', '3', '3', '1', '4', '4', '3', '4', '3', '3', '4', '2', '3', '1'],
], [0.13] + [0.054375] * 16, header=0, caption='Example of a random allocation list: subject IDs and group IDs', font=7.6)
add(6, '6.3', [
    ['Treatment'] + ['1'] * 4 + ['2'] * 4 + ['3'] * 4 + ['4'] * 4,
    ['Random number', '0.76', '0.59', '0.51', '0.90', '0.64', '0.10', '0.50', '0.48', '0.22', '0.37', '0.05', '0.09', '0.73', '0.83', '0.50', '0.43'],
], [0.13] + [0.054375] * 16, header=0, caption='List of all treatments and random numbers generated for them', font=7.6)
add(6, '6.4', [
    ['Subject ID'] + [str(i) for i in range(1, 17)],
    ['Treatment', '3', '3', '2', '3', '3', '4', '2', '2', '4', '1', '1', '2', '4', '1', '4', '1'],
    ['Random number', '0.05', '0.09', '0.10', '0.22', '0.37', '0.43', '0.48', '0.50', '0.50', '0.51', '0.59', '0.64', '0.73', '0.76', '0.83', '0.90'],
], [0.13] + [0.054375] * 16, header=0, caption='Allocation list after sorting by random number', font=7.6)
add(6, '6.5', bl('ch06', 50)['rows'], [0.22, 0.13, 0.13, 0.13, 0.13, 0.13, 0.13], header=0,
    caption='Randomized blocks with their random numbers', font=8.0)
add(6, '6.6', [
    ['Block number'] + ['4'] * 4 + ['3'] * 4 + ['1'] * 4 + ['6'] * 4,
    ['Random number'] + ['0.015'] * 4 + ['0.379'] * 4 + ['0.392'] * 4 + ['0.444'] * 4,
    ['Subject ID'] + [str(i) for i in range(1, 16)] + ['–'],
    ['Treatment', 'B', 'A', 'B', 'A', 'A', 'B', 'A', 'B', 'A', 'A', 'B', 'B', 'B', 'A', 'A', '–'],
], [0.18] + [0.05125] * 16, header=0, caption='Applying the randomized block sequence to an experiment with 15 subjects', font=7.6)
add(6, '6.7', [
    ['', 'Consecutive tests (or study periods)', '', '', ''],
    ['Subject', '1', '2', '3', '4'],
    ['#1', 'A', 'B', 'C', 'D'],
    ['#2', 'B', 'C', 'D', 'A'],
    ['#3', 'C', 'D', 'A', 'B'],
    ['#4', 'D', 'A', 'B', 'C'],
], [0.24, 0.19, 0.19, 0.19, 0.19], header=2, orig=2, colspans={(0, 1): (1, 4)})
add(6, '6.8', [
    ['', 'Consecutive tests (or study periods)', '', '', ''],
    ['Subject', '1', '2', '3', '4'],
    ['#1', 'A', 'B', 'C', 'D'],
    ['#2', 'B', 'D', 'A', 'C'],
    ['#3', 'C', 'A', 'D', 'B'],
    ['#4', 'D', 'C', 'B', 'A'],
], [0.24, 0.19, 0.19, 0.19, 0.19], header=2, orig=3, colspans={(0, 1): (1, 4)})
add(6, '6.9', [
    ['Procedure', 'Technical report/laboratory notebook record', 'Scientific publication'],
    ['Randomization',
     'Type of randomization · Block size (if applicable) · Stratification variables (if applicable) · Tools used for randomization · Reference to the protocol followed · Deviations from the protocol (if any)',
     'Type of randomization · Tools used for randomization · Stratification variables (if applicable)'],
    ['Blinding',
     'Type of blinding · Records of unblinding (if applicable) · Reference to the protocol followed · Deviations from the protocol (if any) · Colleague(s) who provided blinding',
     'Type of blinding · Statement whether blinding integrity was maintained · Statement whether blinding was provided by one of the co-authors'],
], [0.16, 0.44, 0.40], header=1, orig=4)

# ---------------- ch08 ----------------
r81 = [list(r) for r in bl('ch08', 24)['rows']]
add(8, '8.1', r81, [0.5, 0.5], header=0, orig=1)
r82 = [[bullets_to_mid(c) if isinstance(c, str) else c for c in r] for r in bl('ch08', 104)['rows']]
r82[0] = ['', 'Small-molecule drugs', 'Biological drugs']
add(8, '8.2', r82, [0.18, 0.41, 0.41], header=1, orig=2)

# ---------------- ch11 ----------------
r111 = [list(r) for r in bl('ch11', 30)['rows']]
fix = {'http://www.psidev. info/miabe': 'http://www.psidev.info/miabe',
       'http://mged. sourceforge.net/misfishie/': 'http://mged.sourceforge.net/misfishie/',
       'http://flowcyt. sourceforge.net/miflowcyt/': 'http://flowcyt.sourceforge.net/miflowcyt/',
       'https://www. encodeproject.org/data-standards/': 'https://www.encodeproject.org/data-standards/'}
for r in r111:
    for i, c in enumerate(r):
        for k, v in fix.items():
            c = c.replace(k, v)
        i2 = c.find('. ')
        if i2 > 0 and c[:6] in ('http:/', 'https:'):
            c = c[:i2] + c[i2 + 1:]
        r[i] = c
add(11, '11.1', r111, [0.11, 0.43, 0.22, 0.24], header=1, orig=1,
    note='EMBL-EBI European Molecular Biology Laboratory–European Bioinformatics Institute; FGED Functional Genomics Data Society; HUPO Human Proteome Organization; IHC immunohistochemistry; NIDDK National Institute of Diabetes and Digestive and Kidney Diseases; NIH National Institutes of Health.')
r112 = [['Strategy', 'Model', 'Number of antibodies', 'Analysis']] + [r for r in bl('ch11', 60)['rows'][2:]]
add(11, '11.2', r112, [0.20, 0.27, 0.22, 0.31], header=1, orig=2)
add(11, '11.3', [['Aspect', 'Guidance']] + [list(r) for r in bl('ch11', 64)['rows']], [0.19, 0.81], header=1, orig=3)

# ---------------- ch12 ----------------
b12 = bl('ch12', 37)
rows121 = [['', 'Publication', 'Laboratory notebook'], ['(A) Experimental model', '', '']]
rows121 += [list(r) for r in b12['rows']]
for i in (39, 41, 43):
    rr = bl('ch12', i)['rows']
    rows121 += [list(r) for r in rr[1:]]
# remove trailing empty rows
rows121 = [r for r in rows121 if any((c or '').strip() for c in r)]
add(12, '12.1', rows121, [0.50, 0.24, 0.26], header=1, caption='Necessary information for including in a publication and recording in a laboratory notebook (adapted from Brunner et al. 2016)', font=8.0)

# ---------------- ch14 ----------------
add(14, '14.1', bl('ch14', 26)['rows'], [0.20, 0.40, 0.40], header=1, orig=1)
add(14, '14.2', bl('ch14', 29)['rows'], [0.30, 0.70], header=1, orig=2)
r143 = [list(r) for r in bl('ch14', 36)['rows']]
r143 = r143[:-1]  # drop footnote row
new143 = []
for r in r143:
    if r[0].startswith('Dirnagl and Przesdzing'):
        new143.append(['Dirnagl and Przesdzing (2017)', 'A pocket guide to electronic laboratory notebooks in the academic life sciences', 'Experience report about setting up an eLN in an academic lab'])
        new143.append(['Maya', 'Companies in the cloud: Digitizing lab operations', 'Short description of several commercial tools connecting lab equipment with eLNs'])
    elif r[0] == 'Kwokb':
        new143.append(['Kwokb', r[1], r[2]])
    elif r[0] == 'The Gurdon Institutec':
        new143.append(['The Gurdon Institutec', r[1], r[2]])
    elif r[0] == 'Atrium Researchd':
        new143.append(['Atrium Researchd', r[1], r[2]])
    else:
        new143.append(r)
# restore superscripts as footnote letters in author column
for r in new143:
    r[0] = r[0].replace('Kwokb', 'Kwok b').replace('The Gurdon Institutec', 'The Gurdon Institute c').replace('Atrium Researchd', 'Atrium Research d')
add(14, '14.3', new143, [0.21, 0.42, 0.37], header=1, orig=3,
    note='a https://www.sciencemag.org/features/2017/02/companies-cloud-digitizing-lab-operations. b https://www.nature.com/articles/nphys3675. c https://www.gurdon.cam.ac.uk/research/resources/gurdon-elns. d https://www.atriumresearch.com/products-services/notebook/ (accessed 2019).')
r144 = [['Number of experimental categories', 'Description of the experimental category', 'Number of the experiment within the category', 'Example file name', 'Unique identifier (further differentiation possible to label material)']]
r144 += [list(r) for r in bl('ch14', 96)['rows'][2:]]
add(14, '14.4', r144, [0.14, 0.19, 0.17, 0.27, 0.23], header=1, orig=4)

# ---------------- ch17 ----------------
r171 = [['Conduct of research', 'Relevant chapters elsewhere in this textbook']] + [list(r) for r in bl('ch17', 5)['rows']]
r171[1][1] = r171[1][1].replace('Building Robustness Intro Translational Research', 'Building Robustness into Translational Research')
add(17, '17.1', r171, [0.30, 0.70], header=1, orig=1)
r172 = [
    ['Survey responses and findings', 'Springer Nature global survey a', 'Nature Japan survey b', 'Elsevier survey', 'Wiley survey', 'Digital Science survey'],
    ['Number of respondents', '7,719', '1,966', '1,200', '4,668', '2,352'],
    ['Year published (year conducted)', '2018 (2017)', '2018 (2018)', '2017 (2016)', '2017 (2016)', '2017 (2017)'],
    ['Level of data sharing reported %', '63', '', '64', '69', '60'],
    ['Use of data repositories reported %', '21', '25', '13', '41', '30'],
    ['Most common data sharing problem', 'Organising data in a presentable and useful way', 'Concerns about misuse of data', 'Data ownership', 'Intellectual property or confidentiality issues', 'Data sensitivity'],
]
add(17, '17.2', r172, [0.22, 0.17, 0.14, 0.14, 0.17, 0.16], header=1, orig=2,
    note='a Focused on sharing data associated with peer-reviewed publications rather than data sharing in general. b Explicitly included private (peer-to-peer) data sharing and public data sharing.')
r173 = [list(r) for r in bl('ch17', 27)['rows']]
r173[-1] = ['Study preregistration', 'Journal says nothing',
            'Article states whether preregistration of study exists and, if so, where to access it',
            'Article states whether preregistration of study exists and, if so, allows journal access during peer review for verification',
            'Journal requires preregistration of studies and provides link and badge in article to meeting requirements']
b29r = bl('ch17', 29)['rows']
r173.append(['Analysis plan preregistration', b29r[1][1], b29r[1][2], b29r[1][3], b29r[1][4]])
r173.append(list(b29r[2]))
add(17, '17.3', r173, [0.15, 0.19, 0.22, 0.22, 0.22], header=1, orig=3, font=7.8,
    note='Reproduced and available from the Center for Open Science, under a Creative Commons public domain CC0 waiver.')
add(17, '17.4', [list(r) for r in bl('ch17', 35)['rows']], [0.11, 0.37, 0.25, 0.27], header=1, orig=4, font=8.0)
add(17, '17.5', [list(r) for r in bl('ch17', 92)['rows']], [0.20, 0.45, 0.35], header=1, orig=5)

# ---------------- ch19 ----------------
small19 = [b for b in CH['ch19']['blocks'] if b['type'] == 'small'][0]['text']
items19 = [x.strip() for x in small19.split('•') if x.strip()]
add(19, '19.1', [['Aspects of an animal care and use program']] + [[x] for x in items19], [1.0], header=0, caption='Aspects of an animal care and use program that can affect the quality of preclinical data from animal studies')

# ---------------- ch21 ----------------
b21 = [b for b in CH['ch21']['blocks'] if b['type'] == 'table'][0]
c0 = [x.strip() for x in b21['rows'][1][0].split('•') if x.strip()]
c1raw = b21['rows'][1][1]
c1parts = [p.strip() for p in c1raw.split('•') if p.strip()]
c2 = [x.strip() for x in b21['rows'][1][2].split('•') if x.strip()]
add(21, '21.1', [
    ['Cost of quality (CoQ) failure', 'Cost of quality (CoQ) achieving', 'Reduced total CoQ'],
    [' · '.join(c0), ' · '.join(c1parts), ' · '.join(c2)],
], [0.31, 0.38, 0.31], header=1, orig=1, font=8.0)
small21 = [b for b in CH['ch21']['blocks'] if b['type'] == 'small' and 'Higher efficiency' in b['text']][0]['text']
it21 = [x.strip() for x in small21.split('•') if x.strip()]
add(21, '21.2', [
    ['Major benefits of implementing quality management', ''],
    [' · '.join(it21[:3]), ' · '.join(it21[3:])],
], [0.5, 0.5], header=1, caption='Major benefits of implementing quality management', font=8.4)

out = {'tables': TABLES}
(TR / 'tables_en.json').write_text(json.dumps(out, ensure_ascii=False, indent=1), encoding='utf-8')
print('tables', len(TABLES))
for t in TABLES:
    print(t['ch'], t['num'], 'rows', len(t['rows']), 'cols', len(t['widths']), '|', t['caption'][:60])
