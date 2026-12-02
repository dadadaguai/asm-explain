# asm-explain

离线、确定性、不使用 AI 的命令行汇编注释工具：读入 .s，输出仍可汇编、带逐行中文解释的 .s。

## 状态

开发中（P1：core + 中文 + AT&T + 插件结构）。需求详见《汇编注释工具：MRD 与 PRD.md》。

## 构建与测试

依赖 C++17、CMake ≥ 3.16、CTest，无第三方库。

构建与测试步骤随 P1 骨架落地后在此补充。

## 开发流程

- main：稳定分支
- dev：集成分支
- feature/*：功能分支（从 dev 切出）
- fix/*：修复分支（从 main 切出，合回 main 并同步 dev）

变更记录见 change.log；任务状态与 commit 映射见 [DEVELOPMENT.md](DEVELOPMENT.md)。
