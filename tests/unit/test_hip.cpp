#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/data_language.h"
#include "asm_explain/hip/instruction.h"
#include "asm_explain/hip/parser.h"
#include "asm_explain/registry.h"

#include <string>

using asm_explain::DataLanguage;
using asm_explain::Registry;
using asm_explain::hip::HipParser;

int main() {
    HipParser p;

    {
        auto e = p.explain("v_add_u32_e32 v0, s6, v0");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("hip.v_add"));
    }
    {
        auto e = p.explain("global_load_dword v4, v[2:3], off");
        CHECK_EQ(e->id, std::string("hip.global_load"));
    }
    {
        auto e = p.explain("s_waitcnt lgkmcnt(0)");
        CHECK_EQ(e->id, std::string("hip.s_waitcnt"));
    }

    CHECK(!p.explain("_Z7vec_addPKfS0_Pfi:").has_value());
    CHECK(!p.explain("").has_value());
    CHECK(!p.explain("; comment").has_value());
    CHECK(!p.explain("frobnicate v0").has_value());
    {
        auto e = p.explain(".amdgcn_target \"amdgcn-amd-amdhsa--gfx936:sramecc+\"");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("hip.directive"));
    }

    {
        Registry reg;
        asm_explain::registerChineseLanguage(reg);
        auto lang = reg.createLanguage("chinese");
        auto e = p.explain("v_add_u32_e32 v0, s6, v0");
        CHECK_EQ(lang->render(*e), std::string("VGPR 整数加法"));
        auto* dl = dynamic_cast<DataLanguage*>(lang.get());
        CHECK(dl != nullptr);
        for (const auto id : asm_explain::hip::allHipSemanticIds()) {
            CHECK(dl->hasTemplate(id));
        }
    }

    return 0;
}
