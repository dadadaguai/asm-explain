#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/pipeline.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"

#include <string>

using asm_explain::PipelineStats;
using asm_explain::Registry;

int main() {
    Registry reg;
    asm_explain::x86::registerAttDialect(reg);
    asm_explain::registerChineseLanguage(reg);

    auto dialect = reg.createDialect("att");
    auto language = reg.createLanguage("chinese");
    CHECK(dialect != nullptr);
    CHECK(language != nullptr);

    const std::string input =
        "movl %eax, %ebx\n"
        "main:\n"
        "# comment\n"
        "frobnicate %eax\n"
        "movl $42, -4(%rbp)\n";

    PipelineStats stats;
    const auto out =
        asm_explain::annotateText(input, *dialect, *language, 40, stats);

    CHECK_EQ(stats.totalLines, 5u);
    CHECK_EQ(stats.explained, 2u);
    CHECK_EQ(stats.unknown, 1u);

    CHECK(out.find("movl %eax, %ebx") != std::string::npos);
    CHECK(out.find("frobnicate %eax") != std::string::npos);
    CHECK(out.find("(未收录: frobnicate)") != std::string::npos);
    CHECK(out.find("main:\n") != std::string::npos);
    CHECK(out.find("# comment") != std::string::npos);

    return 0;
}
