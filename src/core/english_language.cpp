#include "asm_explain/english_language.h"

#include "asm_explain/data_language.h"
#include "english_messages.h"

#include <memory>

namespace asm_explain {

void registerEnglishLanguage(Registry& registry) {
    registry.registerLanguage("english", [] {
        return std::make_unique<DataLanguage>("english", kEnglishMessages);
    });
}

}  // namespace asm_explain
