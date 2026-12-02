#pragma once

#include <string>
#include <utility>
#include <vector>

namespace asm_explain {

// 语义层：与自然语言无关的操作数描述。
struct Arg {
    enum class Kind { Reg, Imm, Mem, Sym, Text };

    Kind kind;
    std::string value;

    // Mem 专用子字段（其余 kind 保持默认）。
    std::string base;
    std::string index;
    int scale = 1;
    std::string disp;
};

struct Explanation {
    std::string id;                                // 例如 x86.mov
    std::vector<std::pair<std::string, Arg>> args; // 例如 {src, dst}
};

}  // namespace asm_explain
