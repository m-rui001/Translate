# -*- coding: utf-8 -*-
"""重译指定页块。用法: python redo_chunk.py ch11 478 481 [model]"""
import os, sys, json, time
import translate as T
ch, a, b = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
if len(sys.argv) > 4: T.MODEL = sys.argv[4]
pages = json.load(open(os.path.join(T.EX, 'pages.json'), encoding='utf-8'))
title = next((t[3] for t in T.TASKS if t[0] == ch), ch)
src = '\n\n'.join(pages.get(str(n), '') for n in range(a, b+1))
prompt = T.build_prompt(ch, title, a, b, src) + '\n\n注意：这是受委托的教材翻译工作。必须逐段完整翻译全部正文、公式、习题与提示，不得摘要、不得拒绝、不得省略任何一页；直接输出 Typst 正文片段。'
c, usage = T.call_api(prompt)
d = os.path.join(T.OUT, ch); os.makedirs(d, exist_ok=True)
fn = os.path.join(d, f'p{a:04d}-{b:04d}.typ')
open(fn, 'w', encoding='utf-8').write(c.strip() + '\n')
print('wrote', fn, len(c))
