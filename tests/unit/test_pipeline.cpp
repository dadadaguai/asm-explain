#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/pipeline.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"

#include <sstream>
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
        asm_explain::annotateText(input, *dialect, *language, 40, false, stats);

    CHECK_EQ(stats.totalLines, 5u);
    CHECK_EQ(stats.explained, 2u);
    CHECK_EQ(stats.unknown, 1u);

    CHECK(out.find("movl %eax, %ebx") != std::string::npos);
    CHECK(out.find("frobnicate %eax") != std::string::npos);
    CHECK(out.find("(未收录: frobnicate)") != std::string::npos);
    CHECK(out.find("main:\n") != std::string::npos);
    CHECK(out.find("# comment") != std::string::npos);

    // --no-directives：伪指令原样输出，只注释机器指令
    {
        const std::string dinput =
            ".text\n"
            ".globl main\n"
            "main:\n"
            "movl %eax, %ebx\n";
        PipelineStats dstats;
        const auto dout =
            asm_explain::annotateText(dinput, *dialect, *language, 40, true, dstats);
        std::istringstream ds(dout);
        std::string first;
        std::getline(ds, first);
        CHECK_EQ(first, std::string(".text"));
        CHECK_EQ(dstats.explained, 1u); // 只有 movl 被注释
        CHECK(dout.find("asm-explain:") != std::string::npos);
    }

    // 行范围过滤：只注释指定区间
    {
        const std::string linput =
            "movl %eax, %ebx\n"
            "addl %eax, %eax\n"
            "subl %ecx, %edx\n"
            "movl %edx, %eax\n";
        asm_explain::LineRange range;
        range.enabled = true;
        range.start = 2;
        range.end = 3;
        PipelineStats lstats;
        const auto lout =
            asm_explain::annotateText(linput, *dialect, *language, 40, false,
                                      lstats, range);
        CHECK_EQ(lstats.explained, 2u);

        std::istringstream ls(lout);
        std::string l1;
        std::string l2;
        std::string l3;
        std::getline(ls, l1);
        std::getline(ls, l2);
        std::getline(ls, l3);
        CHECK(l1.find("asm-explain:") == std::string::npos);
        CHECK(l2.find("asm-explain:") != std::string::npos);
        CHECK(l3.find("asm-explain:") == std::string::npos);
    }

    // T27 序言/尾声在管道中的整体效果
    {
        const std::string fn =
            "f:\n"
            "\tpushq %rbp\n"
            "\tmovq %rsp, %rbp\n"
            "\tleave\n"
            "\tret\n";
        PipelineStats fstats;
        const auto fout =
            asm_explain::annotateText(fn, *dialect, *language, 40, false, fstats);
        CHECK(fout.find("函数序言") != std::string::npos);
        CHECK(fout.find("函数尾声") != std::string::npos);
    }

    return 0;
}
