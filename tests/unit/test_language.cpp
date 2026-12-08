#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/data_language.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"
#include "asm_explain/x86/instruction.h"

#include <cstdio>
#include <string>

using asm_explain::DataLanguage;
using asm_explain::Registry;
using asm_explain::x86::AttParser;

int main() {
    Registry reg;
    asm_explain::registerChineseLanguage(reg);

    auto lang = reg.createLanguage("chinese");
    CHECK(lang != nullptr);

    // 数据传送
    {
        AttParser parser;
        auto e = parser.explain("movl %eax, %ebx");
        CHECK(e.has_value());
        CHECK_EQ(lang->render(*e),
                 std::string("把寄存器 eax（32 位） 复制到寄存器 ebx（32 位）（MOV）"));
    }

    // 立即数
    {
        AttParser parser;
        auto e = parser.explain("addq $1, %rax");
        CHECK_EQ(lang->render(*e),
                 std::string("寄存器 rax（64 位） = 寄存器 rax（64 位） + 立即数 1（加法）"));
    }

    // 调用
    {
        AttParser parser;
        auto e = parser.explain("callq foo");
        CHECK_EQ(lang->render(*e), std::string("调用函数 foo（CALL）"));
    }

    // 内存寻址
    {
        AttParser parser;
        auto e = parser.explain("movl -4(%rbp), %eax");
        CHECK_EQ(lang->render(*e),
                 std::string("从地址 [rbp - 4] 读取值，存入寄存器 eax（32 位）（MOV，加载）"));
    }

    // MOV 存储
    {
        AttParser parser;
        auto e = parser.explain("movl %eax, -4(%rbp)");
        CHECK_EQ(lang->render(*e),
                 std::string("把寄存器 eax（32 位） 存储到地址 [rbp - 4]（MOV，存储）"));
    }

    // LEA 地址计算（不访问内存）
    {
        AttParser parser;
        auto e = parser.explain("leaq (%rdi,%rsi), %rax");
        CHECK_EQ(lang->render(*e),
                 std::string("计算地址表达式 rdi + rsi，结果存入寄存器 rax（64 位）（LEA，不访问内存）"));
    }

    // 全局符号与汇编期常量
    {
        AttParser parser;
        auto e = parser.explain(".globl _start");
        CHECK_EQ(lang->render(*e),
                 std::string("声明全局符号 _start，使其对链接器可见（.globl）"));
        auto c = parser.explain("msg_len = . - msg");
        CHECK_EQ(lang->render(*c),
                 std::string("汇编期常量：当前地址计数器的值 - msg 标号值 = 字符串长度"));
    }

    // 跨行模式渲染
    {
        AttParser parser;
        parser.explain("pushq %rbp");
        auto e = parser.explain("movq %rsp, %rbp");
        CHECK_EQ(lang->render(*e),
                 std::string("函数序言：建立栈帧（寄存器 rsp（64 位） → 寄存器 rbp（64 位））"));
    }

    // 覆盖率：所有 x86 语义 ID 都有中文模板
    {
        auto* dl = dynamic_cast<DataLanguage*>(lang.get());
        CHECK(dl != nullptr);
        for (const auto id : asm_explain::x86::allX86SemanticIds()) {
            if (!dl->hasTemplate(id)) {
                std::fprintf(stderr, "missing chinese template: %.*s\n",
                             static_cast<int>(id.size()), id.data());
            }
            CHECK(dl->hasTemplate(id));
        }
    }

    return 0;
}
