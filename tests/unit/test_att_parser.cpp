#include "check.h"
#include "asm_explain/x86/att_parser.h"

#include <initializer_list>
#include <optional>
#include <string>

using asm_explain::Arg;
using asm_explain::x86::AttParser;

static std::string lastId(std::initializer_list<const char*> lines) {
    AttParser p;
    std::optional<asm_explain::Explanation> last;
    for (const char* line : lines) {
        last = p.explain(line);
    }
    return last.has_value() ? last->id : std::string("<null>");
}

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

    // MOV 加载：内存操作数转成地址表达式
    {
        auto e = parser.explain("movl (%rax,%rbx,4), %ecx");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.mov_load"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("ecx"));
        CHECK_EQ(e->args[1].second.kind, Arg::Kind::Sym);
        CHECK_EQ(e->args[1].second.value, std::string("[rax + rbx*4]"));
    }

    // MOV 加载 / 存储的语义 ID
    {
        auto load = parser.explain("movq 16(%r13), %rdi");
        CHECK(load.has_value());
        CHECK_EQ(load->id, std::string("x86.mov_load"));
        CHECK_EQ(load->args[1].second.value, std::string("[r13 + 16]"));
        auto store = parser.explain("movq %rax, 16(%r13)");
        CHECK(store.has_value());
        CHECK_EQ(store->id, std::string("x86.mov_store"));
        CHECK_EQ(store->args[0].second.value, std::string("[r13 + 16]"));
    }

    // LEA：源操作数是地址表达式，不是内存访问
    {
        auto e = parser.explain("leaq (%rdi,%rsi), %rax");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.lea"));
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("rax"));
        CHECK_EQ(e->args[1].first, std::string("src"));
        CHECK_EQ(e->args[1].second.kind, Arg::Kind::Sym);
        CHECK_EQ(e->args[1].second.value, std::string("rdi + rsi"));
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
    {
        auto e = parser.explain(".ascii \"Hi\\n\"");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.ascii"));
    }
    {
        auto e = parser.explain(".section .text");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.section"));
        CHECK_EQ(e->args[0].first, std::string("section"));
        CHECK_EQ(e->args[0].second.value, std::string("代码段"));
    }
    {
        auto e = parser.explain(".globl _start");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.globl"));
        CHECK_EQ(e->args[0].second.value, std::string("_start"));
    }
    {
        auto e = parser.explain(".section .bss");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.section"));
        CHECK_EQ(e->args[0].second.value, std::string("未初始化数据段（运行时自动清零）"));
    }
    {
        auto e = parser.explain(".space 1");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.space"));
        CHECK_EQ(e->args[0].second.value, std::string("1"));
    }
    {
        auto e = parser.explain(".skip 8");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.space"));
        CHECK_EQ(e->args[0].second.value, std::string("8"));
    }
    {
        auto e = parser.explain("syscall");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.syscall"));
    }
    {
        auto e = parser.explain("msg_len = . - msg");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.equ_len"));
        CHECK_EQ(e->args[0].second.value, std::string("msg"));
    }
    {
        auto e = parser.explain("scale = 4");
        CHECK(e.has_value());
        CHECK_EQ(e->id, std::string("x86.directive.equ"));
        CHECK_EQ(e->args[0].second.value, std::string("scale"));
        CHECK_EQ(e->args[1].second.value, std::string("4"));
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

    // T27 跨行识别：函数序言 / 尾声（多场景）
    CHECK_EQ(lastId({"pushq %rbp", "movq %rsp, %rbp"}),
             std::string("x86.prologue"));
    CHECK_EQ(lastId({"pushl %ebp", "movl %esp, %ebp"}),
             std::string("x86.prologue"));
    CHECK_EQ(lastId({"pushq %rbp", ".cfi_def_cfa_offset 16",
                     ".cfi_offset 6, -16", "movq %rsp, %rbp"}),
             std::string("x86.prologue"));
    CHECK_EQ(lastId({"leave", "ret"}), std::string("x86.epilogue"));
    CHECK_EQ(lastId({"popq %rbp", "ret"}), std::string("x86.epilogue"));
    CHECK_EQ(lastId({"popl %ebp", "ret"}), std::string("x86.epilogue"));
    CHECK_EQ(lastId({"leave", ".cfi_def_cfa 7, 8", "ret"}),
             std::string("x86.epilogue"));

    // 负例：不是标准序言/尾声组合
    CHECK_EQ(lastId({"pushq %r12", "movq %rsp, %rbp"}), std::string("x86.mov"));
    CHECK_EQ(lastId({"pushq %rbp", "movq %rsp, %rax"}), std::string("x86.mov"));
    CHECK_EQ(lastId({"pushq %rbp", "movq %rax, %rbp"}), std::string("x86.mov"));
    CHECK_EQ(lastId({"pushq %rax", "ret"}), std::string("x86.ret"));
    CHECK_EQ(lastId({"addq $1, %rax", "ret"}), std::string("x86.ret"));

    // 连续两个函数都能识别序言
    CHECK_EQ(lastId({"pushq %rbp", "movq %rsp, %rbp", "ret",
                     "pushq %rbp", "movq %rsp, %rbp"}),
             std::string("x86.prologue"));

    // 序言参数：dst=rbp, src=rsp
    {
        AttParser p;
        p.explain("pushq %rbp");
        auto e = p.explain("movq %rsp, %rbp");
        CHECK_EQ(e->args.size(), 2u);
        CHECK_EQ(e->args[0].first, std::string("dst"));
        CHECK_EQ(e->args[0].second.value, std::string("rbp"));
        CHECK_EQ(e->args[1].first, std::string("src"));
        CHECK_EQ(e->args[1].second.value, std::string("rsp"));
    }

    return 0;
}
