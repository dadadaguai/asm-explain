#include "check.h"
#include "asm_explain/annotator.h"

#include <string_view>

using asm_explain::Annotator;

// 性质测试骨架：去掉追加的注释后应等于原行。
// T3 阶段 Annotator 不追加任何注释，因此直接返回原行；注释逻辑落地后在此剥离。
static std::string_view stripAddedComments(std::string_view line) {
    return line;
}

int main() {
    Annotator annotator;

    const std::string_view samples[] = {
        "",
        "movl %eax, %ebx",
        "   # full line comment",
        ".string \"a # b\"",
        "movl %eax, %ebx  # trailing",
    };

    for (const auto line : samples) {
        const auto out = annotator.annotate(line);
        CHECK_EQ(stripAddedComments(out), line);
    }

    return 0;
}
