#include "check.h"
#include "asm_explain/line_scanner.h"

#include <string_view>

using asm_explain::LineScanner;
using Kind = LineScanner::Result::Kind;

int main() {
    LineScanner x86("#");

    // 空行 / 纯空白行
    {
        auto r = x86.scan("");
        CHECK(r.kind == Kind::Empty);
    }
    {
        auto r = x86.scan("   \t ");
        CHECK(r.kind == Kind::Empty);
    }

    // 纯代码
    {
        auto r = x86.scan("movl %eax, %ebx");
        CHECK(r.kind == Kind::Code);
        CHECK_EQ(r.code, std::string_view("movl %eax, %ebx"));
        CHECK(r.comment.empty());
    }

    // 整行注释
    {
        auto r = x86.scan("# a comment");
        CHECK(r.kind == Kind::CommentOnly);
        CHECK_EQ(r.comment, std::string_view("# a comment"));
    }
    {
        auto r = x86.scan("   # indented comment");
        CHECK(r.kind == Kind::CommentOnly);
        CHECK_EQ(r.code, std::string_view("   "));
    }

    // 行尾注释
    {
        auto r = x86.scan("movl %eax, %ebx  # copy");
        CHECK(r.kind == Kind::CodeWithComment);
        CHECK_EQ(r.code, std::string_view("movl %eax, %ebx  "));
        CHECK_EQ(r.comment, std::string_view("# copy"));
        CHECK_EQ(r.commentPos, 17u);
    }

    // 字符串里的 # 不是注释（R9）
    {
        auto r = x86.scan(".string \"a # b\"");
        CHECK(r.kind == Kind::Code);
        CHECK_EQ(r.code, std::string_view(".string \"a # b\""));
    }
    {
        auto r = x86.scan(".byte '#'");
        CHECK(r.kind == Kind::Code);
    }

    // 字符串里的转义引号，之后的 # 才是注释
    {
        auto r = x86.scan(".string \"a\\\" # b\" # real");
        CHECK(r.kind == Kind::CodeWithComment);
        CHECK_EQ(r.comment, std::string_view("# real"));
    }

    // LLVM IR 用 ";" 作为注释前缀
    {
        LineScanner llvm(";");
        auto r = llvm.scan("%1 = add i32 %2, %3 ; sum");
        CHECK(r.kind == Kind::CodeWithComment);
        CHECK_EQ(r.code, std::string_view("%1 = add i32 %2, %3 "));
        CHECK_EQ(r.comment, std::string_view("; sum"));
    }
    {
        LineScanner llvm(";");
        auto r = llvm.scan("; comment");
        CHECK(r.kind == Kind::CommentOnly);
    }

    return 0;
}
