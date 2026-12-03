#include "check.h"
#include "asm_explain/data_language.h"
#include "asm_explain/english_language.h"
#include "asm_explain/ptx/instruction.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"
#include "asm_explain/x86/instruction.h"

#include <string>

using asm_explain::DataLanguage;
using asm_explain::Registry;
using asm_explain::x86::AttParser;

int main() {
    Registry reg;
    asm_explain::registerEnglishLanguage(reg);

    auto lang = reg.createLanguage("english");
    CHECK(lang != nullptr);

    // 渲染样例
    {
        AttParser parser;
        auto e = parser.explain("movl %eax, %ebx");
        CHECK_EQ(lang->render(*e),
                 std::string("copy register eax to register ebx (MOV)"));
    }
    {
        AttParser parser;
        auto e = parser.explain("addq $1, %rax");
        CHECK_EQ(lang->render(*e),
                 std::string("register rax = register rax + immediate 1 (ADD)"));
    }

    // 覆盖率：所有 x86 与 PTX 语义 ID 都有英文模板
    {
        auto* dl = dynamic_cast<DataLanguage*>(lang.get());
        CHECK(dl != nullptr);
        for (const auto id : asm_explain::x86::allX86SemanticIds()) {
            CHECK(dl->hasTemplate(id));
        }
        for (const auto id : asm_explain::ptx::allPtxSemanticIds()) {
            CHECK(dl->hasTemplate(id));
        }
    }

    return 0;
}
