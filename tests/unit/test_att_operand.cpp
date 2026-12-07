#include "check.h"
#include "asm_explain/x86/att_operand.h"

#include <string>

using asm_explain::Arg;
using asm_explain::x86::parseAttOperand;

int main() {
    // 寄存器
    {
        const auto a = parseAttOperand("%eax");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Reg);
        CHECK_EQ(a->value, std::string("eax"));
    }

    // 立即数
    {
        const auto a = parseAttOperand("$42");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Imm);
        CHECK_EQ(a->value, std::string("42"));
    }

    // $ 后是符号：按符号处理（如 $msg_len）
    {
        const auto a = parseAttOperand("$msg_len");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Sym);
        CHECK_EQ(a->value, std::string("msg_len"));
    }

    // 十六进制立即数仍按立即数处理
    {
        const auto a = parseAttOperand("$0x10");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Imm);
        CHECK_EQ(a->value, std::string("0x10"));
    }

    // 符号 / 标签
    {
        const auto a = parseAttOperand("main");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Sym);
        CHECK_EQ(a->value, std::string("main"));
    }

    // 字符串
    {
        const auto a = parseAttOperand("\"hi # there\"");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Text);
        CHECK_EQ(a->value, std::string("hi # there"));
    }

    // 内存：disp(base)
    {
        const auto a = parseAttOperand("-4(%rbp)");
        CHECK(a.has_value());
        CHECK(a->kind == Arg::Kind::Mem);
        CHECK_EQ(a->disp, std::string("-4"));
        CHECK_EQ(a->base, std::string("rbp"));
        CHECK_EQ(a->index, std::string(""));
        CHECK_EQ(a->scale, 1);
    }

    // 内存：base,index,scale
    {
        const auto a = parseAttOperand("(%rax,%rbx,4)");
        CHECK(a.has_value());
        CHECK_EQ(a->base, std::string("rax"));
        CHECK_EQ(a->index, std::string("rbx"));
        CHECK_EQ(a->scale, 4);
        CHECK_EQ(a->disp, std::string(""));
    }

    // 内存：disp(,index,scale)
    {
        const auto a = parseAttOperand("8(,%rax,4)");
        CHECK(a.has_value());
        CHECK_EQ(a->base, std::string(""));
        CHECK_EQ(a->index, std::string("rax"));
        CHECK_EQ(a->scale, 4);
        CHECK_EQ(a->disp, std::string("8"));
    }

    // RIP 相对
    {
        const auto a = parseAttOperand("foo(%rip)");
        CHECK(a.has_value());
        CHECK_EQ(a->base, std::string("rip"));
        CHECK_EQ(a->disp, std::string("foo"));
    }

    // 非法输入
    CHECK(!parseAttOperand("").has_value());
    CHECK(!parseAttOperand("%").has_value());
    CHECK(!parseAttOperand("(%rax,%rbx,0)").has_value()); // scale 必须 > 0
    CHECK(!parseAttOperand("(,%rax,)").has_value());

    return 0;
}
