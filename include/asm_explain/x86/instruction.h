#pragma once

#include <string_view>

namespace asm_explain::x86 {

// 指令库条目。roles 为逗号分隔的角色名（规范顺序：目的操作数在前），
// 例如 "dst,src"；空串表示无操作数。
struct InstructionSpec {
    std::string_view mnemonic;
    std::string_view semanticId;
    std::string_view roles;
};

const InstructionSpec* findInstruction(std::string_view mnemonic);

}  // namespace asm_explain::x86
