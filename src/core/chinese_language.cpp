#include "asm_explain/chinese_language.h"

#include "asm_explain/data_language.h"
#include "chinese_messages.h"

#include <memory>

namespace asm_explain {

void registerChineseLanguage(Registry& registry) {
    registry.registerLanguage("chinese", [] {
        return std::make_unique<DataLanguage>("chinese", kChineseMessages);
    });
}

}  // namespace asm_explain
