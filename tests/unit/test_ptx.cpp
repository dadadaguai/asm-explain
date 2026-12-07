#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/data_language.h"
#include "asm_explain/ptx/instruction.h"
#include "asm_explain/ptx/parser.h"
#include "asm_explain/registry.h"

#include <string>

using asm_explain::Arg;
using asm_explain::DataLanguage;
using asm_explain::Registry;
using asm_explain::ptx::PtxParser;

int main() {
    PtxParser parser;

    // 三操作数算术
    {
        auto e = parser.explain("add.f32 %f1, %f2, %f3;");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("ptx.add"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("f1"));
        CHECK_EQ(e->args[1].second.value, std::string("f2"));
        CHECK_EQ(e->args[2].second.value, std::string("f3"));
    }

    // 内存加载
    {
        auto e = parser.explain("ld.global.u32 %r1, [%rd1+8];");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("ptx.ld"));
        CHECK_EQ(e->args[1].second.kind, Arg::Kind::Mem);
        CHECK_EQ(e->args[1].second.base, std::string("rd1"));
        CHECK_EQ(e->args[1].second.disp, std::string("8"));
    }

    // 谓词 + 跳转
    {
        auto e = parser.explain("@%p1 bra $L__1;");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("ptx.bra"));
        CHECK_EQ(e->args[0].second.kind, Arg::Kind::Sym);
        CHECK_EQ(e->args[0].second.value, std::string("$L__1"));
    }

    // 指令 / 标签 / 注释
    CHECK(parser.explain(".version 7.0").has_value());
    CHECK(!parser.explain("$L__1:").has_value());
    CHECK(!parser.explain("// comment").has_value());
    CHECK(!parser.explain("frobnicate %r1").has_value());

    // 中文渲染 + 覆盖率
    {
        Registry reg;
        asm_explain::registerChineseLanguage(reg);
        auto lang = reg.createLanguage("chinese");
        CHECK(lang != nullptr);

        auto e = parser.explain("add.f32 %f1, %f2, %f3;");
        CHECK_EQ(lang->render(*e),
                 std::string("寄存器 f1 = 寄存器 f2 + 寄存器 f3（ADD）"));

        auto* dl = dynamic_cast<DataLanguage*>(lang.get());
        CHECK(dl != nullptr);
        for (const auto id : asm_explain::ptx::allPtxSemanticIds()) {
            CHECK(dl->hasTemplate(id));
        }
    }

    return 0;
}
