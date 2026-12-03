#include "check.h"
#include "asm_explain/debug_language.h"
#include "asm_explain/explanation.h"
#include "asm_explain/registry.h"

#include <string>

using asm_explain::Arg;
using asm_explain::Explanation;
using asm_explain::Registry;

int main() {
    Registry reg;
    asm_explain::registerDebugLanguage(reg);

    // debug 语言已注册
    {
        const auto names = reg.languageNames();
        CHECK(names.size() == 1);
        CHECK_EQ(names[0], std::string("debug"));
    }

    // 渲染语义说明
    {
        auto lang = reg.createLanguage("debug");
        CHECK(lang != nullptr);

        Explanation e;
        e.id = "x86.mov";
        Arg src;
        src.kind = Arg::Kind::Reg;
        src.value = "%eax";
        Arg dst;
        dst.kind = Arg::Kind::Reg;
        dst.value = "%ebx";
        e.args = {{"src", src}, {"dst", dst}};
        CHECK_EQ(lang->render(e), std::string("x86.mov src=%eax dst=%ebx"));
    }

    // 未注册的名字返回空指针
    CHECK(reg.createLanguage("chinese") == nullptr);
    CHECK(reg.createDialect("att") == nullptr);

    // 方言注册与名字列表
    {
        reg.registerDialect("fake", [] { return nullptr; });
        const auto names = reg.dialectNames();
        CHECK(names.size() == 1);
        CHECK_EQ(names[0], std::string("fake"));
    }

    return 0;
}
