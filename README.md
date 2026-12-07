# 🧩 asm-explain

> 离线、确定性、不使用 AI 的汇编逐行注释工具：读入 `.s`，输出**仍可汇编**、带逐行中文解释的 `.s`。

[![C++17](https://img.shields.io/badge/C%2B%2B-17-00599C)](https://isocpp.org/)
[![CMake](https://img.shields.io/badge/CMake-3.16%2B-064F8C)](https://cmake.org/)
[![CTest](https://img.shields.io/badge/CTest-42%2F42%20passed-brightgreen)](DEVELOPMENT.md)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

`asm-explain` 面向学习汇编的学生、阅读 `gcc -S` / `clang -S` 输出的开发者，以及需要批量生成讲义的老师。它把每一行汇编解析成语义，再渲染成行尾中文注释——**只追加注释，不修改任何原有内容**，因此输出依然可以被 `as` 汇编。

## ✨ 特性

- 🧘 **离线、确定性**：同样的输入永远得到同样的输出，不联网、不调用 AI。
- 🧷 **只追加、不破坏**：输出仍可汇编，去掉追加注释后与原文件逐字节一致。
- 🧩 **方言可插拔**：已支持 AT&T、Intel、PTX、HIP/GCN 与 LLVM IR 方言。
- 🌏 **语言数据驱动**：新增一种自然语言通常只改数据文件，无需写 C++。
- 🎮 **GPU 友好**：已支持 NVIDIA PTX 与 AMD/海光 HIP(GCN) 方言。
- 🧪 **测试完备**：CTest 单元测试 + 黄金文件测试 + 性质测试。
- 📦 **零第三方依赖**：C++17 + CMake，单个可执行文件，便于分发。

## 🚀 快速开始

```bash
# 需要 CMake ≥ 3.16 与 C++17 编译器
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
```

## 🖥️ 用法

```text
asm-explain [选项] <源文件> <目标文件>
```

| 选项 | 说明 | 默认 |
| --- | --- | --- |
| `-t, --type <方言>` | 输入形态：`att`、`intel`、`ptx`、`llvm-ir`、`hip` | `att` |
| `-l, --lang <语言>` | 注释语言：`chinese`、`debug` | `chinese` |
| `--column <N>` | 注释起始列 | `40` |
| `--no-directives` | 不注释伪指令（如 `.text`/`.globl`/`.cfi_*`） | 关 |
| `--begin <N>` | 只注释从第 N 行开始（1-based，负值按 1） | 1 |
| `--offset <M>` | 结束行 = 起始行 + M（负值向前） | 到末尾 |
| `--list-types` | 列出已注册的方言 | — |
| `--list-langs` | 列出已注册的语言 | — |
| `-v` | 向 stderr 输出统计 | 关 |
| `-h, -help, --help` | 显示帮助 | — |
| `-version, --version` | 显示版本 | — |

源文件或目标文件写 `-` 表示标准输入 / 标准输出。示例：

```bash
asm-explain -t att -l chinese foo.s foo_annotated.s
```

## 📖 输出示例

输入 `foo.s`：

```asm
movq %rsp, %rbp
movl $42, -4(%rbp)
addl $1, -4(%rbp)
```

输出 `foo_annotated.s`：

```asm
movq %rsp, %rbp        # 把寄存器 rsp（64 位） 复制到寄存器 rbp（64 位）（MOV）
movl $42, -4(%rbp)     # 把立即数 42 复制到内存 [rbp - 4]（MOV）
addl $1, -4(%rbp)      # 内存 [rbp - 4] = 内存 [rbp - 4] + 立即数 1（加法）
```

## 🗺️ 路线图

| 阶段 | 内容 | 状态 |
| --- | --- | --- |
| P1 | core + 中文 + AT&T + 插件结构 | ✅ 已完成 |
| P2 | Intel 方言 + 英文 + `--type auto` | ✅ 已完成 |
| P3 | LLVM IR 方言 | ✅ 已完成 |
| P4+ | 更多语言、ARM64、运行时加载插件 | ⬜ 待开发 |

扩展：NVIDIA PTX 与 AMD/海光 HIP(GCN)（GPU）方言 ✅ 已完成。

## 🧪 测试

```bash
ctest --test-dir build --output-on-failure
```

测试覆盖：操作数与指令解析的单元测试、真实 `gcc -O0` fixtures 的黄金文件对比，以及「去掉注释后与原文件逐字节一致」等性质测试。

## 📁 项目结构

```text
asm-explain/
├─ CMakeLists.txt
├─ include/asm_explain/   公共头文件与插件接口
├─ src/
│  ├─ core/               文件读写、LineScanner、Annotator、Registry、CLI
│  ├─ dialects/x86/       AT&T 解析、指令库
│  └─ main.cpp
├─ data/lang/chinese/     中文语言数据（key = 模板）
└─ tests/                 单元测试、fixtures、黄金文件
```

## 📝 文档

- 需求与设计：《汇编注释工具：MRD 与 PRD.md》
- 任务跟踪与 commit 映射：[DEVELOPMENT.md](DEVELOPMENT.md)
- 变更记录：[change.log](change.log)

## 📄 许可

[MIT](LICENSE)
