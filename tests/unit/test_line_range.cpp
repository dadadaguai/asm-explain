#include "check.h"
#include "asm_explain/line_range.h"

#include <optional>

using asm_explain::computeLineRange;
using asm_explain::countLines;

int main() {
    CHECK_EQ(countLines("a\nb\n"), 2u);
    CHECK_EQ(countLines("a\nb"), 2u);
    CHECK_EQ(countLines(""), 0u);

    CHECK(computeLineRange(100, std::nullopt, std::nullopt).enabled == false);

    {
        const auto r = computeLineRange(100, 30, 20);
        CHECK(r.enabled);
        CHECK_EQ(r.start, 30u);
        CHECK_EQ(r.end, 50u);
    }
    {
        const auto r = computeLineRange(50, 40, 20);
        CHECK_EQ(r.end, 50u);
    }
    {
        const auto r = computeLineRange(100, -5, 10);
        CHECK_EQ(r.start, 1u);
    }
    {
        const auto r = computeLineRange(100, 50, -20);
        CHECK_EQ(r.start, 30u);
        CHECK_EQ(r.end, 50u);
    }
    {
        const auto r = computeLineRange(100, 90, std::nullopt);
        CHECK_EQ(r.start, 90u);
        CHECK_EQ(r.end, 100u);
    }
    {
        const auto r = computeLineRange(100, std::nullopt, 20);
        CHECK_EQ(r.start, 1u);
        CHECK_EQ(r.end, 21u);
    }
    {
        const auto r = computeLineRange(100, 200, 10);
        CHECK(r.enabled);
        CHECK(r.end < r.start);
    }

    return 0;
}
