# -*- coding: utf-8 -*-
"""编译《深度学习理论原理（坟头草译）》中文 Typst 版并输出到 out/。"""
from __future__ import annotations

import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OUT = ROOT / "out" / "深度学习理论原理（坟头草译）.pdf"


def main() -> int:
    subprocess.run([sys.executable, "-X", "utf8", str(HERE / "assemble.py")], check=True)
    cmd = ["typst", "compile", str(HERE / "main.typ"), str(OUT)]
    print(" ".join(cmd))
    return subprocess.run(cmd).returncode


if __name__ == "__main__":
    raise SystemExit(main())
