#pragma once

#include <string>
#include <string_view>

namespace asm_explain {

// 注释排版器：在行尾追加解释注释。
// 仅在行尾追加，不修改原有内容（PRD R1）；行尾已有注释时在其后追加（R5）。
class Annotator {
public:
    explicit Annotator(std::size_t column = 40);

    std::string annotate(std::string_view line,
                         std::string_view commentPrefix,
                         std::string_view explanation,
                         bool includeMarker = true) const;

private:
    std::size_t column_;
};

}  // namespace asm_explain
