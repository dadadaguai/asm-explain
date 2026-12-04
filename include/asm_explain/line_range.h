#pragma once

#include <cstddef>
#include <optional>
#include <string_view>

namespace asm_explain {

// 行范围（1-based，两端都含）。enabled=false 表示不过滤、注释全部行；
// enabled=true 且 end < start 表示空区间（不注释任何行）。
struct LineRange {
    bool enabled = false;
    std::size_t start = 1;
    std::size_t end = 0;
};

inline std::size_t countLines(std::string_view input) {
    std::size_t n = 0;
    for (const char c : input) {
        if (c == '\n') {
            ++n;
        }
    }
    if (!input.empty() && input.back() != '\n') {
        ++n;
    }
    return n;
}

// 根据 begin / offset 计算有效行区间。
// 规则：结束行 = 起始行 + offset；负 begin 视为 1；负 offset 向前；
// 超出末尾截断到 totalLines。
inline LineRange computeLineRange(std::size_t totalLines,
                                  std::optional<int> begin,
                                  std::optional<int> offset) {
    LineRange range;
    if (!begin && !offset) {
        return range;
    }
    range.enabled = true;

    long long b = begin.value_or(1);
    if (b <= 0) {
        b = 1;
    }

    long long o = offset.value_or(static_cast<long long>(totalLines) - b + 1);

    long long s;
    long long e;
    if (o >= 0) {
        s = b;
        e = b + o;
    } else {
        s = b + o;
        e = b;
    }

    if (s < 1) {
        s = 1;
    }
    if (e > static_cast<long long>(totalLines)) {
        e = static_cast<long long>(totalLines);
    }
    if (s > static_cast<long long>(totalLines) || e < 1) {
        range.start = 1;
        range.end = 0; // 空区间
        return range;
    }
    range.start = static_cast<std::size_t>(s);
    range.end = static_cast<std::size_t>(e);
    return range;
}

}  // namespace asm_explain
