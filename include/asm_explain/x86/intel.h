#pragma once

#include "asm_explain/dialect.h"
#include "asm_explain/line_scanner.h"

namespace asm_explain {
class Registry;
}

namespace asm_explain::x86 {

// 解析一行 Intel 语法代码（已去掉注释）为语义说明。
std::optional<Explanation> explainIntelCode(std::string_view code);

class IntelParser final : public IDialect {
public:
    std::string_view name() const override;
    std::string_view commentPrefix() const override;
    bool detect(std::string_view fileHead) const override;
    std::optional<Explanation> explain(std::string_view line) override;

private:
    LineScanner scanner_{"#"};
};

void registerIntelDialect(Registry& registry);

}  // namespace asm_explain::x86
