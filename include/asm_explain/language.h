#pragma once

#include "asm_explain/explanation.h"

#include <string>
#include <string_view>

namespace asm_explain {

// 语言插件：把语义说明渲染成自然语言文本。
class ILanguage {
public:
    virtual ~ILanguage() = default;
    virtual std::string_view name() const = 0;  // 例如 chinese / debug
    virtual std::string render(const Explanation&) const = 0;
};

}  // namespace asm_explain
