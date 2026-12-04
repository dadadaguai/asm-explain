#!/usr/bin/env python3
"""把 bulk 的 C/C++ 源文件用 clang -emit-llvm 编译成 .ll（输出到本目录）。"""

import glob
import os
import subprocess

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(os.path.dirname(HERE), "bulk", "src")

count = 0
for path in sorted(glob.glob(os.path.join(SRC, "*.cpp"))):
    name = os.path.splitext(os.path.basename(path))[0]
    subprocess.run(["clang++", "-S", "-emit-llvm", "-O0", "-o", name + ".ll", path], check=True)
    count += 1
for path in sorted(glob.glob(os.path.join(SRC, "*.c"))):
    name = os.path.splitext(os.path.basename(path))[0]
    subprocess.run(["clang", "-S", "-emit-llvm", "-O0", "-o", name + ".ll", path], check=True)
    count += 1
print("compiled", count, "LLVM IR files")
