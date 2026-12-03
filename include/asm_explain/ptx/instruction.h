#pragma once

#include <string_view>
#include <vector>

namespace asm_explain::ptx {

// PTX 指令库条目。roles 为逗号分隔的角色名，按操作数从左到右的顺序。
struct InstructionSpec {
    std::string_view mnemonic;
    std::string_view semanticId;
    std::string_view roles;
};

const InstructionSpec* findInstruction(std::string_view mnemonic);

// 返回全部 PTX 语义 ID，用于语言包覆盖率测试。
std::vector<std::string_view> allPtxSemanticIds();

}  // namespace asm_explain::ptx
