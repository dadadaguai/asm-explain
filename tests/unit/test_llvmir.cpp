#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/data_language.h"
#include "asm_explain/llvmir/instruction.h"
#include "asm_explain/llvmir/parser.h"
#include "asm_explain/registry.h"

#include <string>

using asm_explain::DataLanguage;
using asm_explain::Registry;
using asm_explain::llvmir::LlvmIrParser;

int main() {
    LlvmIrParser p;

    {
        auto e = p.explain("%7 = add nsw i32 %5, %6");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("llvm.add"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("%7"));
        CHECK_EQ(e->args[1].second.value, std::string("%5"));
        CHECK_EQ(e->args[2].second.value, std::string("%6"));
    }
    {
        auto e = p.explain("%1 = alloca i32");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("llvm.alloca"));
        CHECK_EQ(e->args[1].second.value, std::string("i32"));
    }
    {
        auto e = p.explain("store i32 0, i32* %2");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("llvm.store"));
        CHECK_EQ(e->args[0].first, std::string("value"));
        CHECK_EQ(e->args[1].second.value, std::string("%2"));
    }
    {
        auto e = p.explain("br label %6");
        CHECK_EQ(e->id, std::string("llvm.br"));
        CHECK_EQ(e->args[0].second.value, std::string("%6"));
    }
    {
        auto e = p.explain("br i1 %4, label %5, label %6");
        CHECK_EQ(e->id, std::string("llvm.brcond"));
        CHECK_EQ(e->args[1].second.value, std::string("%5"));
        CHECK_EQ(e->args[2].second.value, std::string("%6"));
    }
    {
        auto e = p.explain("%8 = call i32 @add(i32 %5, i32 %6)");
        CHECK_EQ(e->id, std::string("llvm.call"));
        CHECK_EQ(e->args[1].second.value, std::string("@add"));
    }
    {
        auto e = p.explain("ret i32 %7");
        CHECK_EQ(e->id, std::string("llvm.ret"));
        CHECK_EQ(e->args[0].second.value, std::string("%7"));
    }
    {
        auto e = p.explain("%9 = fneg float %8");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("llvm.fneg"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[1].second.value, std::string("%8"));
    }
    {
        auto e = p.explain("%5 = freeze i32 %4");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("llvm.freeze"));
        CHECK_EQ(e->args[1].second.value, std::string("%4"));
    }
    {
        auto e = p.explain("%6 = va_arg i8** %5, i32");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("llvm.va_arg"));
        CHECK_EQ(e->args[1].second.value, std::string("%5"));
    }

    CHECK(p.explain("define dso_local i32 @main()").has_value());
    CHECK(!p.explain("entry:").has_value());
    CHECK(!p.explain("").has_value());

    {
        Registry reg;
        asm_explain::registerChineseLanguage(reg);
        auto lang = reg.createLanguage("chinese");
        auto e = p.explain("%7 = add nsw i32 %5, %6");
        CHECK_EQ(lang->render(*e),
                 std::string("寄存器 %7 = 寄存器 %5 + 寄存器 %6（ADD）"));
        auto* dl = dynamic_cast<DataLanguage*>(lang.get());
        CHECK(dl != nullptr);
        for (const auto id : asm_explain::llvmir::allLlvmSemanticIds()) {
            CHECK(dl->hasTemplate(id));
        }
    }

    return 0;
}
