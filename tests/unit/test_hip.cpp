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
    {
        auto e = p.explain("v_mfma_f32_32x32x16f16 v[0:31], v[32:39], v[40:47], v[48:79]");
        CHECK_EQ(e->id, std::string("hip.v_mfma"));
    }
    {
        auto e = p.explain("v_wmma_i32_16x16x16_iu4 v[0:3], v[4:5], v[6:7], v[8:11]");
        CHECK_EQ(e->id, std::string("hip.v_wmma"));
    }
    {
        auto e = p.explain("buffer_load_format_xyz v[0:2], off, s[4:7], s0");
        CHECK_EQ(e->id, std::string("hip.buffer_mem"));
    }
    {
        auto e = p.explain("buffer_store_lds_dword s[4:7], s0 lds:0x100");
        CHECK_EQ(e->id, std::string("hip.buffer_mem"));
    }
    {
        auto e = p.explain("flat_atomic_smax_x2 v[0:1], v[2:3], v[4:5]");
        CHECK_EQ(e->id, std::string("hip.atomic"));
    }
    {
        auto e = p.explain("flat_atomic_add_f32 v0, v[0:1], v2");
        CHECK_EQ(e->id, std::string("hip.atomic"));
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
