#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/data_language.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"
#include "asm_explain/x86/instruction.h"

#include <cstdio>
#include <string>

using asm_explain::DataLanguage;
using asm_explain::Registry;
using asm_explain::x86::AttParser;

int main() {
    Registry reg;
    asm_explain::registerChineseLanguage(reg);

    auto lang = reg.createLanguage("chinese");
    CHECK(lang != nullptr);

    // 数据传送
    {
        AttParser parser;
        auto e = parser.explain("movl %eax, %ebx");
        CHECK(e.has_value());
        CHECK_EQ(lang->render(*e),
                 std::string("寄存器 ebx（32 位） = 寄存器 eax（32 位）（MOV 数据传送）"));
    }

    // 立即数
    {
        AttParser parser;
        auto e = parser.explain("addq $1, %rax");
        CHECK_EQ(lang->render(*e),
                 std::string("寄存器 rax（64 位） = 寄存器 rax（64 位） + 立即数 1（加法）"));
    }

    // 调用
    {
        AttParser parser;
        auto e = parser.explain("callq foo");
        CHECK_EQ(lang->render(*e), std::string("调用函数 符号 foo（CALL）"));
    }

    // 内存寻址
    {
        AttParser parser;
        auto e = parser.explain("movl -4(%rbp), %eax");
        CHECK_EQ(lang->render(*e),
                 std::string("寄存器 eax（32 位） = 内存 [rbp - 4]（MOV 数据传送）"));
    }

    // 覆盖率：所有 x86 语义 ID 都有中文模板
    {
        auto* dl = dynamic_cast<DataLanguage*>(lang.get());
        CHECK(dl != nullptr);
        for (const auto id : asm_explain::x86::allX86SemanticIds()) {
            if (!dl->hasTemplate(id)) {
                std::fprintf(stderr, "missing chinese template: %.*s\n",
                             static_cast<int>(id.size()), id.data());
            }
            CHECK(dl->hasTemplate(id));
        }
    }

    return 0;
}
