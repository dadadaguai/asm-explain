#pragma once

#include "asm_explain/dialect.h"
#include "asm_explain/language.h"

#include <functional>
#include <memory>
#include <string>
#include <string_view>
#include <vector>

namespace asm_explain {

// 名称到工厂函数的注册表；P1 采用编译期注册。
class Registry {
public:
    using DialectFactory = std::function<std::unique_ptr<IDialect>()>;
    using LanguageFactory = std::function<std::unique_ptr<ILanguage>()>;

    void registerDialect(std::string name, DialectFactory factory);
    void registerLanguage(std::string name, LanguageFactory factory);

    std::unique_ptr<IDialect> createDialect(std::string_view name) const;
    std::unique_ptr<ILanguage> createLanguage(std::string_view name) const;

    std::vector<std::string> dialectNames() const;
    std::vector<std::string> languageNames() const;

    // 自动识别方言名（优先级 ptx > intel > att）；无法识别返回空串。
    std::string autoDetectDialectName(std::string_view fileHead) const;

private:
    std::vector<std::pair<std::string, DialectFactory>> dialects_;
    std::vector<std::pair<std::string, LanguageFactory>> languages_;
};

}  // namespace asm_explain
