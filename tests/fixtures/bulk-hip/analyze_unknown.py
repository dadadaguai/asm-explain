#!/usr/bin/env python3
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
    r = subprocess.run([BIN, "-t", "hip", "-l", "chinese", path, "-"],
                       capture_output=True, text=True)
    for m in re.findall(r"未收录: (\S+)", r.stdout):
        unknown[m.rstrip(")")] += 1

print("files:", files, "total unknown mnemonics:", len(unknown))
for mnemonic, count in sorted(unknown.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f"{mnemonic}\t{count}")
