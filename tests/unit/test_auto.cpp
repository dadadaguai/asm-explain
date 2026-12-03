#include "check.h"
#include "asm_explain/ptx/parser.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"
#include "asm_explain/x86/intel.h"

#include <string>

int main() {
    asm_explain::Registry reg;
    asm_explain::x86::registerAttDialect(reg);
    asm_explain::x86::registerIntelDialect(reg);
    asm_explain::ptx::registerPtxDialect(reg);

    CHECK_EQ(reg.autoDetectDialectName("movl %eax, %ebx"),
             std::string("att"));
    CHECK_EQ(reg.autoDetectDialectName(".intel_syntax noprefix\nmov eax, ebx"),
             std::string("intel"));
    CHECK_EQ(reg.autoDetectDialectName(".version 7.0\n.target sm_75"),
             std::string("ptx"));
    CHECK_EQ(reg.autoDetectDialectName("hello world"), std::string(""));

    return 0;
}
