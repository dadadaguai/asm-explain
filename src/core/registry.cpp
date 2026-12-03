#include "asm_explain/registry.h"

#include <algorithm>

namespace asm_explain {

void Registry::registerDialect(std::string name, DialectFactory factory) {
    dialects_.emplace_back(std::move(name), std::move(factory));
}

void Registry::registerLanguage(std::string name, LanguageFactory factory) {
    languages_.emplace_back(std::move(name), std::move(factory));
}

std::unique_ptr<IDialect> Registry::createDialect(std::string_view name) const {
    const auto it = std::find_if(
        dialects_.begin(), dialects_.end(),
        [&](const auto& entry) { return std::string_view(entry.first) == name; });
    return it == dialects_.end() ? nullptr : it->second();
}

std::unique_ptr<ILanguage> Registry::createLanguage(std::string_view name) const {
    const auto it = std::find_if(
        languages_.begin(), languages_.end(),
        [&](const auto& entry) { return std::string_view(entry.first) == name; });
    return it == languages_.end() ? nullptr : it->second();
}

std::vector<std::string> Registry::dialectNames() const {
    std::vector<std::string> names;
    names.reserve(dialects_.size());
    for (const auto& entry : dialects_) {
        names.push_back(entry.first);
    }
    return names;
}

std::vector<std::string> Registry::languageNames() const {
    std::vector<std::string> names;
    names.reserve(languages_.size());
    for (const auto& entry : languages_) {
        names.push_back(entry.first);
    }
    return names;
}

std::string Registry::autoDetectDialectName(std::string_view fileHead) const {
    for (const std::string_view name : {"ptx", "intel", "att"}) {
        auto dialect = createDialect(name);
        if (dialect && dialect->detect(fileHead)) {
            return std::string(name);
        }
    }
    return {};
}

}  // namespace asm_explain
