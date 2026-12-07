#pragma once

#include "asm_explain/registry.h"

namespace asm_explain {

// 注册英文语言插件（数据来自 data/lang/english，构建时嵌入）。
void registerEnglishLanguage(Registry& registry);

}  // namespace asm_explain
