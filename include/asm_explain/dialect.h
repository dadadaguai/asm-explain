#pragma once

#include "asm_explain/explanation.h"

#include <optional>
#include <string_view>

namespace asm_explain {

// 方言插件：把一行解析成语义说明（Explanation），不得直接拼接自然语言。
class IDialect {
public:
    virtual ~IDialect() = default;
    virtual std::string_view name() const = 0;           // 例如 att
    virtual std::string_view commentPrefix() const = 0;  // x86 为 #，LLVM IR 为 ;
    virtual bool detect(std::string_view fileHead) const = 0;
    virtual std::optional<Explanation> explain(std::string_view line) = 0; // 有状态
};

}  // namespace asm_explain
