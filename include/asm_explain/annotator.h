#pragma once

#include <string>
#include <string_view>

namespace asm_explain {

// 注释排版器。T3 为骨架：暂不追加解释注释，原样返回输入行；
// 后续在此实现按列对齐追加注释（PRD R4）。
class Annotator {
public:
    std::string annotate(std::string_view line) const;
};

}  // namespace asm_explain
