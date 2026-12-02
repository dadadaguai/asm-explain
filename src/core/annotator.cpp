#include "asm_explain/annotator.h"

namespace asm_explain {

std::string Annotator::annotate(std::string_view line) const {
    return std::string(line);
}

}  // namespace asm_explain
