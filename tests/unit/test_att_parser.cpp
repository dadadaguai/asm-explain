#include "check.h"
#include "asm_explain/x86/att_parser.h"

#include <string>

using asm_explain::Arg;
using asm_explain::x86::AttParser;

int main() {
    AttParser parser;

    // 基础指令 + 行尾注释
    {
        auto e = parser.explain("movl %eax, %ebx  # copy");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.mov"));
        CHECK_EQ(e->args.size(), 2u);
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("ebx"));
        CHECK_EQ(e->args[1].first, std::string("src"));
        CHECK_EQ(e->args[1].second.value, std::string("eax"));
    }

    // 立即数 + 目的在前
    {
        auto e = parser.explain("addq $1, %rax");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.add"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("rax"));
        CHECK_EQ(e->args[1].second.kind, Arg::Kind::Imm);
        CHECK_EQ(e->args[1].second.value, std::string("1"));
    }

    // 内存寻址（含括号内逗号）
    {
        auto e = parser.explain("movl (%rax,%rbx,4), %ecx");
        CHECK(e.has_value());
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("ecx"));
        CHECK_EQ(e->args[1].second.kind, Arg::Kind::Mem);
        CHECK_EQ(e->args[1].second.base, std::string("rax"));
        CHECK_EQ(e->args[1].second.index, std::string("rbx"));
        CHECK_EQ(e->args[1].second.scale, 4);
    }

    // 无操作数指令
    {
        auto e = parser.explain("retq");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.ret"));
        CHECK_EQ(e->args.size(), 0u);
    }

    // 比较指令：lhs/rhs
    {
        auto e = parser.explain("cmpl %eax, %ebx");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.cmp"));
        CHECK_EQ(e->args[0].first, std::string("lhs"));
        CHECK_EQ(e->args[0].second.value, std::string("ebx"));
        CHECK_EQ(e->args[1].second.value, std::string("eax"));
    }

    // 调用 / 跳转
    {
        auto e = parser.explain("callq foo");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.call"));
        CHECK_EQ(e->args[0].first, std::string("target"));
        CHECK_EQ(e->args[0].second.kind, Arg::Kind::Sym);
        CHECK_EQ(e->args[0].second.value, std::string("foo"));
    }

    // 汇编器指令
    {
        auto e = parser.explain(".text");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.text"));
    }
    {
        auto e = parser.explain(".globl main");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.globl"));
    }
    {
        auto e = parser.explain(".cfi_startproc");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.cfi"));
    }

    // 标签 / 空行 / 注释 / 未收录
    CHECK(!parser.explain("main:").has_value());
    CHECK(!parser.explain("").has_value());
    CHECK(!parser.explain("# comment").has_value());
    CHECK(!parser.explain("frobnicate %eax").has_value());

    // detect 启发式
    CHECK(parser.detect("movl %eax, %ebx") == true);
    CHECK(parser.detect(".globl main") == false);
    CHECK(parser.detect("intel syntax here") == false);

    // T27 跨行识别：函数序言 / 尾声
    {
        AttParser p;
        CHECK(p.explain("pushq %rbp").has_value());
        auto pro = p.explain("movq %rsp, %rbp");
        CHECK(pro.has_value());
        CHECK_EQ(pro->id, std::string("x86.prologue"));

        CHECK(p.explain("leave").has_value());
        auto epi = p.explain("ret");
        CHECK(epi.has_value());
        CHECK_EQ(epi->id, std::string("x86.epilogue"));
    }
    // 压入的不是 rbp 时，mov rsp,rbp 仍是普通 mov
    {
        AttParser p;
        p.explain("pushq %r12");
        auto e = p.explain("movq %rsp, %rbp");
        CHECK_EQ(e->id, std::string("x86.mov"));
    }

    return 0;
}
