#pragma once

#include "asm_explain/dialect.h"
#include "asm_explain/line_scanner.h"

#include <string>
#include <vector>

namespace asm_explain {
class Registry;
}

namespace asm_explain::x86 {

class AttParser final : public IDialect {
public:
    std::string_view name() const override;
    std::string_view commentPrefix() const override;
    bool detect(std::string_view fileHead) const override;
    std::optional<Explanation> explain(std::string_view line) override;

private:
    LineScanner scanner_{"#"};
    bool intelMode_ = false;
    std::string prevMnemonic_;
    std::vector<std::string> prevOperands_;
};

void registerAttDialect(Registry& registry);

}  // namespace asm_explain::x86
