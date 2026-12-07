#include "check.h"
#include "asm_explain/annotator.h"

#include <string>
#include <string_view>

using asm_explain::Annotator;

int main() {
    // R1：只在行尾追加，不修改原有内容
    {
        Annotator a(40);
        const std::string_view line = "movl %eax, %ebx";
        const auto out = a.annotate(line, "#", "解释");
        CHECK_EQ(out.substr(0, line.size()), line);
    }

    // R4：对齐到指定列
    {
        Annotator a(20);
        const auto out = a.annotate("movl %eax, %ebx", "#", "X");
        CHECK_EQ(out, std::string("movl %eax, %ebx     # asm-explain: X"));
    }

    // 后续行：省略 asm-explain: 标记，只保留解释注释
    {
        Annotator a(20);
        const auto out = a.annotate("movl %eax, %ebx", "#", "X", false);
        CHECK_EQ(out, std::string("movl %eax, %ebx     # X"));
    }

    // 代码超过列宽：用两个空格隔开
    {
        Annotator a(5);
        const auto out = a.annotate("movl %eax, %ebx", "#", "X");
        CHECK_EQ(out, std::string("movl %eax, %ebx  # asm-explain: X"));
    }

    // R5：行尾已有注释时在其后追加
    {
        Annotator a(40);
        const auto out = a.annotate("movl %eax, %ebx  # hi", "#", "X");
        CHECK_EQ(out, std::string("movl %eax, %ebx  # hi  asm-explain: X"));
    }

    // Tab 按 8 列计算显示宽度
    {
        Annotator a(12);
        const auto out = a.annotate("\tmov", "#", "X");
        CHECK_EQ(out, std::string("\tmov # asm-explain: X"));
    }

    // T24 幂等：重复运行替换旧解释，不叠加
    {
        Annotator a(20);
        const auto once = a.annotate("movl %eax, %ebx", "#", "X");
        const auto twice = a.annotate(once, "#", "Y");
        CHECK_EQ(twice, a.annotate("movl %eax, %ebx", "#", "Y"));
    }
    {
        Annotator a(40);
        const auto once = a.annotate("movl %eax, %ebx  # hi", "#", "X");
        const auto twice = a.annotate(once, "#", "Y");
        CHECK_EQ(twice, a.annotate("movl %eax, %ebx  # hi", "#", "Y"));
    }

    return 0;
}
