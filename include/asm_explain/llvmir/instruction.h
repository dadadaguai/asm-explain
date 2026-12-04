#pragma once

#include <string_view>
#include <vector>

namespace asm_explain::llvmir {

struct InstructionSpec {
    std::string_view mnemonic;
    std::string_view semanticId;
    std::string_view roles;
};

const InstructionSpec* findInstruction(std::string_view mnemonic);

std::vector<std::string_view> allLlvmSemanticIds();

}  // namespace asm_explain::llvmir
