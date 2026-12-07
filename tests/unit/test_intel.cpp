#include "check.h"
#include "asm_explain/x86/att_parser.h"
#include "asm_explain/x86/intel.h"

#include <string>

using asm_explain::Arg;
using asm_explain::Explanation;
using asm_explain::x86::AttParser;
using asm_explain::x86::IntelParser;

static bool sameArg(const Arg& a, const Arg& b) {
    if (a.kind != b.kind) {
        return false;
    }
    if (a.kind == Arg::Kind::Mem) {
        return a.base == b.base && a.index == b.index && a.scale == b.scale &&
               a.disp == b.disp;
    }
    return a.value == b.value;
}

static void checkEquiv(const char* att, const char* intel) {
    AttParser a;
    IntelParser i;
    const auto ea = a.explain(att);
    const auto ei = i.explain(intel);
    CHECK(ea.has_value());
    CHECK(ei.has_value());
    CHECK_EQ(ea->id, ei->id);
    CHECK_EQ(ea->args.size(), ei->args.size());
    for (std::size_t k = 0; k < ea->args.size(); ++k) {
        CHECK_EQ(ea->args[k].first, ei->args[k].first);
        CHECK(sameArg(ea->args[k].second, ei->args[k].second));
    }
}

int main() {
    // Intel 内存寻址解析
    {
        IntelParser p;
        auto e = p.explain("mov DWORD PTR -4[rbp], edi");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.mov_store"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.kind, Arg::Kind::Mem);
        CHECK_EQ(e->args[0].second.base, std::string("rbp"));
        CHECK_EQ(e->args[0].second.disp, std::string("-4"));
        CHECK_EQ(e->args[1].second.value, std::string("edi"));
    }

    // 等价性：同一语义的 AT&T 与 Intel 写法
    checkEquiv("movl %ebx, %eax", "mov eax, ebx");
    checkEquiv("movl $5, %eax", "mov eax, 5");
    checkEquiv("addl %edx, %eax", "add eax, edx");
    checkEquiv("cmpl $0, -4(%rbp)", "cmp DWORD PTR -4[rbp], 0");
    checkEquiv("leaq .LC0(%rip), %rax", "lea rax, QWORD PTR .LC0[rip]");
    checkEquiv("movq 16(%r13), %rdi", "mov rdi, QWORD PTR [r13+16]");
    checkEquiv("movq %rax, 16(%r13)", "mov QWORD PTR [r13+16], rax");
    checkEquiv("ret", "ret");
    checkEquiv("jle .L2", "jle .L2");

    // AttParser 内的 .intel_syntax / .att_syntax 状态切换
    {
        AttParser p;
        CHECK(p.explain(".intel_syntax noprefix").has_value());
        auto e = p.explain("mov eax, ebx");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.mov"));
        CHECK_EQ(e->args[0].second.value, std::string("eax"));

        CHECK(p.explain(".att_syntax").has_value());
        auto back = p.explain("movl %eax, %ebx");
        CHECK(back.has_value());
        CHECK_EQ(back->args[0].second.value, std::string("ebx"));
    }

    return 0;
}
