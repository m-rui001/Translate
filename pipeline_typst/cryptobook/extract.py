# -*- coding: utf-8 -*-
"""从原书 PDF 提取按章页面文本，供翻译使用。"""
import os, re, json, pymupdf
ROOT = r'E:/Translate/work/typst/cryptobook'
PDF = os.path.join(ROOT, 'raw/book.pdf')
OUT = os.path.join(ROOT, 'extracted')
os.makedirs(OUT, exist_ok=True)

# (起始页, 结束页) 物理页码，1-based；章节正文范围（不含前一部分分隔页）
RANGES = {
 'ch01': (1, 18), 'ch02': (20, 60), 'ch03': (61, 111), 'ch04': (112, 192),
 'ch05': (193, 230), 'ch06': (231, 267), 'ch07': (268, 302), 'ch08': (303, 372),
 'ch09': (373, 413), 'ch10': (415, 449), 'ch11': (450, 482), 'ch12': (483, 541),
 'ch13': (542, 598), 'ch14': (599, 630), 'ch15': (631, 697), 'ch16': (698, 727),
 'ch18': (729, 768), 'ch19': (769, 836), 'ch20': (837, 868), 'ch21': (869, 937),
 'ch22': (938, 1010), 'ch23': (1011, 1108), 'appA': (1110, 1114), 'appB': (1115, 1118),
 'preface': (2, 3),
}

def clean_page(t):
    lines = t.splitlines()
    # 去掉末尾页码行
    while lines and (not lines[-1].strip() or re.fullmatch(r'\s*\d+\s*', lines[-1])):
        lines.pop()
    # 去掉页首 "Chapter N" 单独行（保留标题）
    return '\n'.join(lines).strip()

def main():
    doc = pymupdf.open(PDF)
    pages = {}
    for i, p in enumerate(doc):
        pages[i+1] = clean_page(p.get_text())
    json.dump(pages, open(os.path.join(OUT, 'pages.json'), 'w', encoding='utf-8'), ensure_ascii=False)
    for name, (a, b) in RANGES.items():
        chunks = []
        for pno in range(a, b+1):
            chunks.append(f'\n\n===== 原书第 {pno} 页 =====\n\n' + pages.get(pno, ''))
        open(os.path.join(OUT, name + '.txt'), 'w', encoding='utf-8').write(''.join(chunks))
        print(name, a, b, sum(len(pages.get(p,'')) for p in range(a,b+1)))

if __name__ == '__main__':
    main()
