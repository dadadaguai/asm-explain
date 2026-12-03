#!/usr/bin/env python3
"""跑 asm-explain 统计所有 .s 中的未收录指令（用于扩展指令库）。"""

import glob
import os
import re
import subprocess
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = sys.argv[1] if len(sys.argv) > 1 else "build/asm-explain"

unknown = Counter()
files = 0
for path in sorted(glob.glob(os.path.join(HERE, "*.s"))):
    files += 1
    r = subprocess.run(
        [BIN, "-t", "att", "-l", "chinese", path, "-"],
        capture_output=True, text=True,
    )
    out = r.stdout
    if r.returncode != 0:
        print("ERROR", os.path.basename(path), "rc=", r.returncode, r.stderr[:200])
    for m in re.findall(r"未收录: ([A-Za-z0-9_.]+)", out):
        unknown[m] += 1

print("files:", files, "total unknown mnemonics:", len(unknown))
for mnemonic, count in sorted(unknown.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f"{mnemonic}\t{count}")
