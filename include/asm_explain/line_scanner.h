#pragma once

#include <cstddef>
#include <string_view>

namespace asm_explain {

// 把一行源代码拆成「代码段」和「注释段」，并忽略字符串字面量内部的
// 注释定界符（例如 .string "a # b" 中的 # 不是注释）。
class LineScanner {
public:
    // commentPrefix 必须非空：x86 为 "#"，LLVM IR 为 ";"。
    explicit LineScanner(std::string_view commentPrefix);

    enum class Kind {
        Empty,           // 空行或纯空白行
        CommentOnly,     // 注释起始于任何代码之前
        Code,            // 只有代码，没有注释
        CodeWithComment, // 代码后跟行尾注释
    };

    struct Result {
        Kind kind = Kind::Empty;
        std::string_view code;      // 注释之前的部分（不做 trim）
        std::string_view comment;   // 从注释定界符到行尾（含定界符）
        std::size_t commentPos = 0; // 注释起始字节偏移；无注释时为行长
    };

    Result scan(std::string_view line) const;

private:
    std::string_view commentPrefix_;
};

}  // namespace asm_explain
