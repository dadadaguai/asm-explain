#pragma once

#include "asm_explain/language.h"

#include <map>
#include <string>
#include <string_view>

namespace asm_explain {

// 数据驱动语言：从 "key = 模板" 文本解析模板，按 Explanation 渲染。
class DataLanguage final : public ILanguage {
public:
    DataLanguage(std::string name, std::string_view data);

    std::string_view name() const override;
    std::string render(const Explanation&) const override;

    bool hasTemplate(std::string_view id) const; // 供覆盖率测试使用

private:
    std::string renderOperand(const Arg&) const;
    std::string fill(std::string_view templateKey,
                     const std::map<std::string, std::string>& values) const;

    std::string name_;
    std::map<std::string, std::string> templates_;
};

}  // namespace asm_explain
