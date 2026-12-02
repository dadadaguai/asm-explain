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
    // Mem 的 base/index/scale/disp 子字段在 T5 操作数解析时按需扩展。
};

struct Explanation {
    std::string id;                                // 例如 x86.mov
    std::vector<std::pair<std::string, Arg>> args; // 例如 {src, dst}
};

}  // namespace asm_explain
