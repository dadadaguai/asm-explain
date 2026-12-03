#!/usr/bin/env python3
"""把 src/ 下的 C/C++ 源文件用 -O2 编译成 .s 汇编（输出到本目录）。"""

import glob
import os
import subprocess

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "src")


def run(args):
    subprocess.run(args, cwd=HERE, check=True)


count = 0
for path in sorted(glob.glob(os.path.join(SRC, "*.cpp"))):
    name = os.path.splitext(os.path.basename(path))[0]
    run(["g++", "-S", "-O2", "-o", name + ".s", os.path.join("src", os.path.basename(path))])
    count += 1

for path in sorted(glob.glob(os.path.join(SRC, "*.c"))):
    name = os.path.splitext(os.path.basename(path))[0]
    run(["gcc", "-S", "-O2", "-o", name + ".s", os.path.join("src", os.path.basename(path))])
    count += 1

print("compiled", count, "sources")
