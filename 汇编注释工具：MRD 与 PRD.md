# asm-explain 汇编注释工具：MRD 与 PRD

版本 v0.1 · 2026-12-02 · 工具名 asm-explain

本文分两部分：MRD 说明为什么做、做给谁、做到什么程度；PRD 说明具体做成什么样、如何验收。

## 第一部分 MRD（市场需求文档）

### 1. 背景与问题

- 汇编难读：指令多，AT&T 与 Intel 两种写法并存，寻址形式（如 `-4(%rbp)`、`(%rax,%rbx,4)`）不直观。
- 初学者通常对照手册逐行查，再手写注释；课程作业也常要求给每条指令写注释。
- 已有相关工具各有侧重：z80count 为 Z80 汇编追加周期数注释；veass 可交互查看并解释指令；据我了解 Compiler Explorer 提供悬停说明。我们没有找到「读入 .s，输出仍可汇编、带逐行解释注释的 .s，且方言与语言均可扩展」的工具（调研不穷尽，立项前建议再搜一轮）。

### 2. 目标用户

- 主要用户：学习汇编的学生和自学者，首发语言为中文。
- 次要用户：阅读 `gcc -S`、`clang -S`、`-emit-llvm` 输出的开发者；需要批量生成讲义的教师。
- 项目作者：以完成整个工具为第一目标；练习 C++ 只是附带收益，遇到取舍时优先保证工具完成。

### 3. 产品定位与差异化

命令行小工具，离线、确定性、不使用 AI：同样的输入永远得到同样的输出。差异化有四点：

1. 输出仍然可以汇编：只追加注释，不改动原有内容。
2. 方言可插拔：AT&T、Intel、LLVM IR 逐步加入。
3. 语言可插拔：新增一种自然语言以数据文件为主，通常不需要写 C++。
4. 可测试：所有行为都有 CTest 回归用例。

### 4. 目标与非目标

目标：逐行解释指令含义；解释寄存器、立即数、内存寻址；支持多方言、多语言；用法简单。

非目标：不是反汇编器（不读二进制）；不是汇编器或模拟器；不给优化建议；不做 AI 总结；不做图形界面；前三个阶段不做「整段代码意图」的解释。

### 5. 成功标准

| 指标 | 目标 |
| --- | --- |
| 指令覆盖率 | 对 `gcc -O0` 生成的典型 .s，按出现次数统计 ≥ 95%（P1） |
| 可汇编性 | 注释后的 .s 汇编出的目标文件与原文件完全一致 |
| 新增语言成本 | 常规语言只需新增数据文件，0 行 C++ |
| 新增 x86 方言成本 | 只新增一个 Parser，不改指令库和解释逻辑 |
| 性能 | 1 万行 .s 处理时间 < 1 秒 |

### 6. 技术选型：C++ 还是 Python

- 性能不是决定因素：这个工具是逐行文本处理，Python 同样够快。
- 单看开发效率，Python 更快；但本项目的附带目标是学 C++，因此选 C++17。
- C++ 的额外收益：单个可执行文件，无需运行环境，便于分发。
- C++ 的代价：开发慢、字符串处理繁琐；用 `std::string_view`、`std::variant`、`std::optional` 可以缓解，也正好是练习点。
- 结论：采用 C++17 + CMake，不引入第三方库。

### 7. 路线图

| 阶段 | 内容 | 目的 |
| --- | --- | --- |
| P1 | core + 中文 + AT&T + 插件结构 + CTest 测试 | 打通整条流水线 |
| P2 | Intel 方言 + 英文 + 测试 | 用第二个方言、第二种语言验证抽象是否合理 |
| P3 | LLVM IR 方言 + 测试 | 验证插件接口能否容纳另一个层次的语言 |
| P4+ | 日语、德语、ARM64、运行时加载 .so 等 | 按需 |

### 8. 风险

| 风险 | 应对 |
| --- | --- |
| 抽象过早或不足，接口后期大改 | P2 专门用来验证抽象；接口变更要记录 |
| 指令库工作量大 | 未收录指令输出占位并统计，按出现频率逐步补 |
| 解释出错（宽度、标志位、操作数顺序） | 核心指令逐条对照 Intel 手册；AT&T 与 Intel 做等价性测试 |
| `.intel_syntax` 在 AT&T 文件中途切换 | 方言插件设计为有状态 |
| LLVM IR 与汇编不在同一层次 | P3 使用独立 Parser 和独立语义 ID，不强行复用 x86 的结构 |
| 非作者母语的翻译质量 | 新语言需要母语者审阅 |

## 第二部分 PRD（产品需求文档）

### 1. 命令行规格

```
asm-explain [选项] <源文件> <目标文件>
```

| 选项 | 说明 | 默认 | 阶段 |
| --- | --- | --- | --- |
| `-t, --type <方言>` | 输入形态：`att`、`intel`、`llvm-ir`、`auto` | P1 为 `att` | `att` P1；`intel` P2；`llvm-ir` P3 |
| `-l, --lang <语言>` | 注释语言：`chinese`、`english`，同时接受 `zh`、`en` | `chinese` | chinese P1；english P2 |
| `--column <N>` | 注释起始列 | 40 | P1 |
| `--list-types`、`--list-langs` | 列出已注册的插件后退出 | 无 | P1 |
| `-v` | 向 stderr 输出统计（总行数、已注释、未收录指令） | 关 | P1 |
| `-h, --help`、`--version` | 帮助与版本 | 无 | P1 |

说明：

- 建议使用 `-t`/`--type` 这种 GNU 风格；单横线的长选项 `-type` 会和合并的短选项（如 `-ltype`）产生歧义，不建议使用。
- 源文件或目标文件写 `-` 表示标准输入或标准输出。
- 源文件与目标文件是同一路径时拒绝执行，避免截断原文件。
- 示例：`asm-explain -t att -l chinese foo.s foo_annotated.s`

命名约定：

- 代码中不能用连字符：C++ 的命名空间和标识符不能含 `-`，因此内部统一使用 `asm_explain`（如 `namespace asm_explain`、`include/asm_explain/`）；可执行文件、仓库、文档和 CMake 目标使用 `asm-explain`。
- 名称较长（11 个字符）：不内置别名，有 Tab 补全，平时影响不大；README 中提示用户可自行设置，例如 `alias asx=asm-explain`。

退出码：0 成功；1 参数错误；2 文件读写失败；3 指定了未注册的方言或语言。遇到未收录指令只警告，不影响退出码。

### 2. 输出规则

| 编号 | 规则 |
| --- | --- |
| R1 | 只在行尾追加注释，不修改原有任何字符 |
| R2 | 保持原文件的换行风格（LF 或 CRLF） |
| R3 | 注释前缀由方言决定：x86 为 `#`，LLVM IR 为 `;` |
| R4 | 按显示宽度对齐注释（Tab 按 8 列计算）；代码超过起始列时，用两个空格隔开 |
| R5 | 行尾已有注释时保留原注释，并在其后追加 `  \| 解释 `，仍属于注释，不影响汇编 |
| R6 | 空行、纯注释行原样输出 |
| R7 | 未收录的指令追加 `(未收录: 助记符)` 并计入统计 |
| R8 | 按字节处理输入，不假设一定是 UTF-8；新增的注释为 UTF-8 |
| R9 | 字符串中的 `#`、`:` 不能被当作注释符或标签（如 `.string` 的内容） |

### 3. 架构需求

#### 3.1 核心思想：语义层居中

流水线为：方言插件把一行解析成「语义说明」，语言插件把语义说明渲染成自然语言，最后由 Annotator 负责排版。

```
行文本 → IDialect.explain → Explanation(语义) → ILanguage.render → 注释文本 → Annotator 排版输出
```

这样方言数量 N 与语言数量 M 是相加关系（N+M），而不是相乘（N×M）：加一个方言不影响语言，加一种语言不影响方言。方言插件不得直接拼接任何自然语言字符串。

#### 3.2 接口草案

```cpp
// 语义层：与自然语言无关
struct Arg {
    enum class Kind { Reg, Imm, Mem, Sym, Text } kind;
    std::string value;   // Mem 另带 base/index/scale/disp 子字段
};
struct Explanation {
    std::string id;                                   // 例如 x86.mov
    std::vector<std::pair<std::string, Arg>> args;    // 例如 src、dst
};

class IDialect {
public:
    virtual ~IDialect() = default;
    virtual std::string_view name() const = 0;           // att
    virtual std::string_view commentPrefix() const = 0;  // # 或 ;
    virtual bool detect(std::string_view fileHead) const = 0;
    virtual std::optional<Explanation> explain(std::string_view line) = 0;  // 有状态
};

class ILanguage {
public:
    virtual ~ILanguage() = default;
    virtual std::string_view name() const = 0;           // chinese
    virtual std::string render(const Explanation&) const = 0;
};
```

#### 3.3 x86 共享层

AT&T 与 Intel 只是同一个 x86 语义的两种写法，因此共用 `X86Instruction`（统一为目的操作数在前、统一宽度表示）、指令库和解释器。AT&T 的「源在前、目的在后」的反转只在 `AttParser` 中处理一次。P1 就按这个结构做，P2 加 Intel 时只需要新增 `IntelParser`。

LLVM IR 的操作数是带类型的虚拟寄存器，有 `phi`、`getelementptr` 等概念，不复用 x86 的结构，使用独立的 Parser 和 `llvm.*` 语义 ID。

#### 3.4 语言插件（数据驱动）

每种语言是一个目录，里面是 `key = 模板` 的文本文件；模板用具名占位符，整句由各语言自己决定语序，因此日语（宾语在前）、德语等语序不同的语言也不需要改代码。

```
# data/lang/chinese/x86.msg
x86.mov = 把 {src} 的值复制到 {dst}
x86.add = {dst} = {dst} + {src}
operand.reg = 寄存器 {name}（{width}）
operand.mem.base = {base} 指向的内存
```

- 每个语义 ID 在每种已发布的语言中都必须有对应条目，由 CTest 的覆盖率测试检查。
- 缺失回退顺序：当前语言 → 英文 → 语义 ID 原文。任何情况都不能崩溃。
- 语言数据文件在构建时由 CMake 嵌入可执行文件，保证单文件分发；`--lang-dir` 指向外部目录覆盖（P2 视需要加入）。
- 只有语言确实需要逻辑（如复杂的词形变化）时，才写 C++ 的 `ILanguage` 子类。

#### 3.5 插件注册

P1 使用编译期注册：每个插件提供一个 `registerXxx(Registry&)` 函数，由 `main` 调用，Registry 内部是名称到工厂函数的映射。接口按上述方式设计，将来改成运行时加载 .so/.dll 不需要改动接口（需要处理 C ABI 稳定性问题，留到 P4+）。

#### 3.6 目录结构

```
asm-explain/
├─ CMakeLists.txt
├─ include/asm_explain/        公共头文件：接口、Explanation、Registry
├─ src/core/               文件读写、LineScanner、Annotator、Registry、CLI
├─ src/dialects/x86/       共享层：X86Instruction、指令库、解释器
│   ├─ att/                AttParser（P1）
│   └─ intel/              IntelParser（P2）
├─ src/dialects/llvmir/    （P3）
├─ src/main.cpp
├─ data/lang/chinese/      x86.msg、operand.msg、llvmir.msg
├─ data/lang/english/      （P2）
└─ tests/                  unit/、golden/、fixtures/、tools/
```

### 4. 功能需求清单

| 编号 | 需求 | 优先级 | 阶段 |
| --- | --- | --- | --- |
| F1 | CLI 参数解析与帮助信息 | P0 | P1 |
| F2 | 按行读取与输出，保留换行风格 | P0 | P1 |
| F3 | LineScanner：区分代码与注释，识别字符串 | P0 | P1 |
| F4 | Registry、IDialect、ILanguage、Explanation | P0 | P1 |
| F5 | 语言目录加载、占位符渲染、回退规则 | P0 | P1 |
| F6 | AT&T 解析：标签、指令、指令前缀、汇编器指令、各类操作数 | P0 | P1 |
| F7 | 指令库约 60 条（`gcc -O0` 常用） | P0 | P1 |
| F8 | 中文语言包 | P0 | P1 |
| F9 | `debug` 伪语言：输出语义 ID 与参数，仅用于测试 | P0 | P1 |
| F10 | `-` 表示标准输入输出；`-v` 统计 | P1 | P1 |
| F11 | Intel 解析，含 `.intel_syntax` 文件内切换 | P0 | P2 |
| F12 | 英文语言包 | P0 | P2 |
| F13 | `--type auto` 自动识别 | P1 | P2 |
| F14 | 指令库扩到约 150 条（`-O2`：cmov、set、基础 SSE） | P1 | P2 |
| F15 | LLVM IR 解析与语义 ID | P0 | P3 |
| F16 | LLVM IR 的中文与英文语言包 | P0 | P3 |

### 5. 分阶段范围与验收

#### 阶段 P1：core + 中文 + AT&T + 插件结构

交付物：F1–F10 全部完成；CMake 工程；CTest 测试。

验收标准：

1. `asmnote foo.s out.s` 对 `gcc -S -O0` 的 fixtures 能运行，并输出带中文注释的 .s。
2. 去掉追加的注释后，输出与原文件逐字节一致（R1）。
3. 在已安装 `as` 的环境中，原文件和输出汇编后的 .o 完全相同。
4. 中文语言包通过覆盖率测试：所有 `x86.*` 语义 ID 都有条目。
5. `debug` 伪语言能跑通同一批 fixtures，证明语言层与方言层真正解耦。
6. `--list-types`、`--list-langs`、错误参数、不存在的文件、同路径输入输出都有测试。

#### 阶段 P2：Intel + 英文

交付物：F11–F14。

验收标准：

1. 新增 Intel 方言时没有修改指令库和解释器；如果修改了，必须记录原因并修正抽象。
2. 等价性测试：同一函数的 AT&T 与 Intel 写法，产生的 `Explanation` 序列完全相同。
3. 英文覆盖率测试通过；同一份 fixtures 在 chinese 和 english 下都有输出。
4. 含 `.intel_syntax noprefix` 的文件能正确切换解析。

#### 阶段 P3：LLVM IR

交付物：F15、F16。

验收标准：

1. `-t llvm-ir` 支持约 30 条常用指令：`alloca`、`load`、`store`、`add`、`sub`、`mul`、`icmp`、`br`、`call`、`ret`、`getelementptr`、`phi`、`select`、`sext`、`zext`、`trunc` 等。
2. 注释前缀为 `;`；`define`、基本块标签、元数据行有合理处理。
3. 在已安装 `llvm-as` 的环境中，原文件与输出的 bitcode 一致（可选测试，缺失则跳过）。
4. 记录 P3 对 `IDialect` 接口的所有修改，作为抽象质量的复盘依据。

### 6. 测试方案（CTest）

CTest 是测试运行器，不是断言框架：它只负责运行可执行文件并检查退出码。因此不需要 GoogleTest，但需要自备一个约 30 行的头文件 `check.h`，提供 `CHECK(expr)`、`CHECK_EQ(a, b)`，失败时打印表达式、文件和行号并让程序返回非零。

三类测试：

| 类型 | 做法 | 例子 |
| --- | --- | --- |
| 单元测试 | 每个模块一个小可执行文件，用 `add_test` 注册 | LineScanner 对 `.string` 里的 `#` 的处理；操作数解析；占位符渲染；回退规则 |
| 黄金文件测试 | 运行 `asmnote`，用 `cmake -E compare_files` 与期望输出比对 | 每个 fixtures 在每种语言下各一份期望输出 |
| 性质测试 | 对所有 fixtures 检查通用性质 | 去掉注释后等于原文件；语言包覆盖率；随机字节输入不崩溃 |

其他约定：

- CLI 错误用 `WILL_FAIL` 或 `PASS_REGULAR_EXPRESSION` 检查。
- 依赖外部工具（`as`、`llvm-as`）的测试，找不到工具时返回 77，并设置 `SKIP_RETURN_CODE 77`，显示为「跳过」而不是失败。
- fixtures 提交进仓库，不在测试时调用 gcc，保证结果稳定。
- 运行：`ctest --output-on-failure`。
- 如果以后嫌断言不方便，可以换成单头文件的 doctest 或 Catch2，测试用例改动很小。

### 7. 非功能需求

- C++17，CMake ≥ 3.16，无第三方依赖，可在 Linux、macOS、Windows 上编译。
- 开启 `-Wall -Wextra`，零警告。
- 确定性：同样的输入和参数，输出逐字节一致。
- 健壮性：任意输入都不能崩溃，无法识别的行原样输出。
- 性能：1 万行 < 1 秒。

### 8. P1 任务拆解（建议顺序）

1. CMake、CTest 骨架和 `check.h`。
2. LineScanner（拆分代码与注释，识别字符串）及单元测试。
3. Annotator 空壳：原样输出，加上「去掉注释后等于原文件」的性质测试。
4. Registry、IDialect、ILanguage，以及 `debug` 伪语言。
5. AT&T 操作数解析及单元测试。
6. x86 指令库、AttParser、`explain`。
7. 中文语言包、渲染器、覆盖率测试。
8. CLI 参数解析与错误处理测试。
9. 用 `gcc -S` 的 fixtures 生成黄金文件测试。

### 9. 开放问题

1. 正式工具名：已确定为 asm-explain。
2. 语言包加入英文后，默认语言是固定为中文，还是根据系统 locale 选择。
3. 是否需要幂等：对已注释过的文件再次运行时，是否替换旧注释（需要给注释加标记）。
4. `.cfi_*` 等调试类指令：简略解释、不解释，还是提供 `--no-directives` 选项。
5. 语言数据文件：只嵌入，还是同时支持外部目录覆盖。
6. 是否把「函数序言/尾声」这类跨行模式识别纳入 P4 以后的范围。
