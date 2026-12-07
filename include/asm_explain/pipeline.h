#pragma once

#include "asm_explain/dialect.h"
#include "asm_explain/language.h"
#include "asm_explain/line_range.h"

#include <cstddef>
#include <string>
#include <string_view>

namespace asm_explain {

struct PipelineStats {
    std::size_t totalLines = 0;
    std::size_t explained = 0;
    std::size_t unknown = 0;
};

// 对整段文本逐行解析并追加注释；保持原有换行风格（LF / CRLF）。
std::string annotateText(std::string_view input,
                         IDialect& dialect,
                         ILanguage& language,
                         std::size_t column,
                         bool noDirectives,
                         PipelineStats& stats,
                         const LineRange& range = {});

}  // namespace asm_explain
