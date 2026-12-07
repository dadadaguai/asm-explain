#pragma once

#include "asm_explain/registry.h"

namespace asm_explain {

// 注册 debug 伪语言：输出语义 ID 与参数，仅用于测试语言层与方言层解耦。
void registerDebugLanguage(Registry& registry);

}  // namespace asm_explain
