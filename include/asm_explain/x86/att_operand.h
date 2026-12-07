#pragma once

#include "asm_explain/explanation.h"

#include <optional>
#include <string_view>

namespace asm_explain::x86 {

// 解析一个 AT&T 操作数字符串为 Arg；无法识别时返回 nullopt。
std::optional<Arg> parseAttOperand(std::string_view text);

}  // namespace asm_explain::x86
