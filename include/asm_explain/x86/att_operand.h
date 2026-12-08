#pragma once

#include "asm_explain/explanation.h"

#include <optional>
#include <string_view>

namespace asm_explain::x86 {

// 解析一个 AT&T 操作数字符串为 Arg；无法识别时返回 nullopt。
std::optional<Arg> parseAttOperand(std::string_view text);

// 把内存寻址 Arg（Mem）格式化为地址表达式，例如 "rdi + rsi" / "rip + msg"。
std::string addressExpression(const Arg& mem);

// 把内存寻址 Arg（Mem）格式化为带方括号的地址，例如 "[rdi + rsi]"。
std::string memoryAddress(const Arg& mem);

}  // namespace asm_explain::x86
