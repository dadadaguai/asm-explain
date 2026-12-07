# 开发任务跟踪表

本文档是 asm-explain 的开发台账：记录「待开发 / 已开发」状态与对应 commit，
作为后续开发、回退和会话续接的依据。任务状态变化时同步更新。

## 1. 工作流约定

### 分支

- main：稳定分支；迭代期间不合并，出现第一个可用版本后由项目负责人通过 GitHub 上的 dev -> main 合并推进。
- dev：集成分支，所有功能先在 dev 汇合并测试。
- feature/*：功能分支，从 dev 切出，完成后合回 dev。
- fix/*：紧急修复分支，从 main 切出，合回 main 并同步 dev；日常 bug 直接在 dev / feature 上用小 commit 修。

### 提交粒度

- 一个小功能 = 一个 feat commit。
- 一个 bug 修复 = 一个 fix commit。
- 文档（change.log / 本表 / README）= 单独 docs commit。
- 不在一个 commit 里混入多项无关改动。

### 提交信息约定

- feat: 新功能
- fix: 修复缺陷
- docs: 文档与记录
- chore: 工程杂项
- test / refactor / perf / build: 备用

### 测试回路

1. Windows 本地在 feature 分支开发。
2. push feature 分支到 origin。
3. WSL 拉取该分支并测试：`cmake -S . -B build && cmake --build build && ctest --test-dir build --output-on-failure`。
4. 全部通过后，feature 快进合入 dev 并 push dev。
5. 迭代期间不合并到 main，持续在 dev / feature / fix 上开发并充分测试。
6. 出现第一个可用版本后，由项目负责人在 GitHub 把 dev 合并到 main。
7. 更新 change.log 与本表状态。

### 状态图例

- 待开发：尚未开始。
- 开发中：代码进行中。
- 已开发·已测试：已合入 dev 且 WSL 测试通过，等待合 main。
- 已合 main：出现第一个可用版本后，项目负责人已在 GitHub 合并。

## 2. 任务清单与 commit 映射

### P1：core + 中文 + AT&T + 插件结构

| 编号 | 任务 | 状态 | 相关 commit |
| --- | --- | --- | --- |
| T1 | CMake + CTest 骨架 + check.h | 已开发·已测试 | ad1f182（feat）、11b57a1（docs） |
| T2 | LineScanner：拆代码/注释、识别字符串 | 已开发·已测试 | e599cde（feat）、58fc1c1（fix）、5879f65（docs） |
| T3 | Annotator 空壳 + 「去掉注释后与原文件逐字节一致」性质测试 | 已开发·已测试 | e42eae0（feat） |
| T4 | Registry / IDialect / ILanguage + debug 伪语言 | 已开发·已测试 | 80de2a1（feat） |
| T5 | AT&T 操作数解析 + 单元测试 | 已开发·已测试 | 69a82e0（feat）、912c614（fix） |
| T6 | x86 指令库 + AttParser + explain | 已开发·已测试 | a380327（feat） |
| T7 | 中文语言包 + 渲染器 + 覆盖率测试 | 已开发·已测试 | ff1627c（feat） |
| T8 | CLI 参数解析 + 错误处理测试 | 已开发·已测试 | b182cd9（feat）、4e953b6（fix） |
| T9 | gcc -S fixtures 黄金文件测试 | 已开发·已测试 | 6337892（endbr64）、5c4f5d3（fixtures） |

### P2：Intel + 英文

| 编号 | 任务 | 状态 | 相关 commit |
| --- | --- | --- | --- |
| T11 | Intel 解析（含 .intel_syntax 文件内切换） | 已开发·已测试 | 03bae3d（feat） |
| T12 | 英文语言包 | 已开发·已测试 | ed79e32（feat） |
| T13 | --type auto 自动识别 | 已开发·已测试 | 24e732d（feat）、426e80b（fix） |
| T14 | 指令库扩到约 150 条（-O2：cmov / set / 基础 SSE） | 已开发·已测试 | cd7ecc4（feat）、93be135（test） |

### P3：LLVM IR

| 编号 | 任务 | 状态 | 相关 commit |
| --- | --- | --- | --- |
| T15 | LLVM IR 解析与语义 ID | 已开发·已测试 | feature/p3-llvmir |
| T16 | LLVM IR 中文与英文语言包 | 已开发·已测试 | feature/p3-llvmir |

## 3. 与 PRD 的对应关系

- T1–T9 对应 PRD §8 的 P1 任务拆解与功能 F1–F10。
- T11–T14 对应 F11–F14（P2）。
- T15–T16 对应 F15–F16（P3）。
- 验收标准见 PRD §5；输出规则见 PRD §2（R1–R9）。

> 里程碑：P1 已全部完成（T1–T9），第一个可用版本就绪。

> 已确认决策：默认注释语言固定为 chinese（不随系统 locale）。

## 4. 维护类 / 初始化 commit（非任务）

| commit | 说明 |
| --- | --- |
| 424977b | chore: 初始化工程结构、开发文档与 git 配置 |
| fac8555 | GitHub PR #1：feature/p1-core-skeleton -> main |
| b4d5af1 | GitHub PR #2：main -> dev |
| 5e4252a | merge: 并入远端 dev 的合并记录 |

## 5. 扩展（原路线图之外）

| 编号 | 任务 | 状态 | 相关 commit |
| --- | --- | --- | --- |
| T21 | PTX 方言（NVIDIA GPU 汇编） | 已开发·已测试 | dc6bcfc（feat） |
| T28 | 行范围控制（--begin/--offset）与 CLI 校验 | 已开发·已测试 | feature/t28-line-range |
| T29 | HIP/GCN 方言（海光 gfx936 / AMD） | 已开发·已测试 | feature/hip-dialect |
| T30 | HIP 更多 MFMA/WMMA/buffer/flat 原子 + LLVM IR 补充 | 已开发·已测试 | feature/hip-shapes |

## 6. 待开发（低优先级）

| 编号 | 任务 | 状态 | 说明 |
| --- | --- | --- | --- |
| T22 | 编译器包装器 asm-explain-gcc/g++/clang/clang++ | 待开发 | 低优先级；argv[0] 分发 + `-S` 后处理，`CC=` 接入构建 |
| T23 | LLVM 新 PM Pass 插件 | 待开发 | 低优先级；需 llvm-dev，版本绑定 LLVM 14，解释 LLVM IR |

## 7. 待开发（PRD 开放问题）

| 编号 | 任务 | 状态 | 说明 |
| --- | --- | --- | --- |
| T24 | 幂等：识别并替换旧注释 | 已开发·已测试 | 给注释加标记 asm-explain:，重复运行时替换而非叠加 |
| T25 | --no-directives 开关 | 已开发·已测试 | 跳过 .text/.globl/.cfi_* 等伪指令，只注释机器指令 |
| T26 | --lang-dir 外部语言文件覆盖 | 待开发 | 运行时从外部目录加载语言数据，覆盖内置 |
| T27 | 函数序言/尾声跨行识别 | 已开发·已测试 | 识别 push rbp / mov rbp,rsp … leave/ret 模式并整体解释 |
