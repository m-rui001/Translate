# -*- coding: utf-8 -*-
"""编译《从内部理解人工智能》中文 Typst 版。"""
import subprocess, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OUT = ROOT / 'out' / '从内部理解人工智能（坟头草译）.pdf'
cmd = ['typst', 'compile', str(HERE / 'main.typ'), str(OUT)]
print(' '.join(cmd))
r = subprocess.run(cmd)
sys.exit(r.returncode)
