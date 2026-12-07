#pragma once

#include <string_view>
#include <vector>

namespace asm_explain::hip {

// 去掉 GCN 助记符的编码后缀（_e32 / _e64）。
std::string_view stripEncoding(std::string_view mnemonic);

// 返回指令对应的语义 ID；未收录返回空。
std::string_view instructionSemanticId(std::string_view baseMnemonic);

// 全部 HIP 语义 ID，用于语言包覆盖率测试。
std::vector<std::string_view> allHipSemanticIds();

}  // namespace asm_explain::hip
