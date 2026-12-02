#pragma once

#include "asm_explain/registry.h"

namespace asm_explain {

// 注册中文语言插件（数据来自 data/lang/chinese，构建时嵌入）。
void registerChineseLanguage(Registry& registry);

}  // namespace asm_explain
