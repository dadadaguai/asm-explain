#pragma once

#include <string_view>
#include <vector>

namespace asm_explain::x86 {

// 指令库条目。roles 为逗号分隔的角色名（规范顺序：目的操作数在前），
// 例如 "dst,src"；空串表示无操作数。
struct InstructionSpec {
    std::string_view mnemonic;
    std::string_view semanticId;
    std::string_view roles;
};

const InstructionSpec* findInstruction(std::string_view mnemonic);

// 返回汇编器指令名（如 ".text"）对应的语义 ID；未收录时返回空。
std::string_view directiveSemanticId(std::string_view directiveName);

// 返回全部 x86 语义 ID（指令 + 汇编器指令 + 通用），用于语言包覆盖率测试。
std::vector<std::string_view> allX86SemanticIds();

}  // namespace asm_explain::x86
