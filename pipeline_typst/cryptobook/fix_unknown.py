# -*- coding: utf-8 -*-
"""反复编译章节，把 math 中 unknown variable 的多字母标识符包成 upright("X")。"""
import re, subprocess, sys, os
ch = sys.argv[1]
p = ch + '.typ'
wrapper = '_tt.typ'
for it in range(30):
    open(wrapper,'w',encoding='utf-8').write(f'#import "style.typ": *\n#include "{p}"\n')
    r = subprocess.run(['typst','compile',wrapper,'../../work/typst/cryptobook/scratch/t.pdf'],capture_output=True,text=True,encoding='utf-8',errors='replace')
    errs = r.stderr
    names = re.findall(r'unknown variable: ([A-Za-z_][A-Za-z0-9_]*)', errs)
    # 排除 typst 内置/函数名
    names = [n for n in names if n not in ('arrow','upright','sym','cal','bb','text','hw','frac')]
    if not names:
        print('done, rc=', r.returncode, 'errors:', len(re.findall(r'^error:', errs, re.M)))
        print('\n'.join([l for l in errs.splitlines() if l.startswith('error') or '┌─' in l][:10]))
        break
    name = names[0]
    s = open(p, encoding='utf-8').read()
    def proc_seg(seg):
        # 处理 ^2CDH 或 2CDH 这类边界：直接替换独立出现
        return re.sub(r'(?<![A-Za-z_"])' + re.escape(name) + r'(?![A-Za-z0-9_"])', f'upright("{name}")', seg)
    lines = s.splitlines()
    out = []
    for ln in lines:
        parts = ln.split('$')
        for i in range(1, len(parts), 2):
            parts[i] = proc_seg(parts[i])
        out.append('$'.join(parts))
    open(p,'w',encoding='utf-8').write('\n'.join(out)+'\n')
    print('fixed unknown:', name)
