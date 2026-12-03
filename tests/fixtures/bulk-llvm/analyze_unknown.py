#!/usr/bin/env python3
"""跑 asm-explain 统计所有 .ll 中未收录的指令。"""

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
for path in sorted(glob.glob(os.path.join(HERE, "*.ll"))):
    files += 1
    print("processing", os.path.basename(path), flush=True)
    r = subprocess.run([BIN, "-t", "llvm-ir", "-l", "chinese", path, "-"],
                       capture_output=True, text=True, timeout=10)
    if r.returncode != 0:
        print("ERROR", os.path.basename(path), r.stderr[:200])
    for m in re.findall(r"未收录: (\S+)", r.stdout):
        unknown[m] += 1

print("files:", files, "total unknown mnemonics:", len(unknown))
for mnemonic, count in sorted(unknown.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f"{mnemonic}\t{count}")
