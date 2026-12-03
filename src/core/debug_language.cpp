#include "asm_explain/debug_language.h"

#include <memory>

namespace asm_explain {
namespace {

class DebugLanguage final : public ILanguage {
public:
    std::string_view name() const override { return "debug"; }

    std::string render(const Explanation& e) const override {
        std::string out = e.id;
        for (const auto& [argName, arg] : e.args) {
            out += ' ';
            out += argName;
            out += '=';
            out += arg.value;
        }
        return out;
    }
};

}  // namespace

void registerDebugLanguage(Registry& registry) {
    registry.registerLanguage("debug",
                              [] { return std::make_unique<DebugLanguage>(); });
}

}  // namespace asm_explain
