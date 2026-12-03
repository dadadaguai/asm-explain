#include "asm_explain/ptx/instruction.h"

namespace asm_explain::ptx {

#define E(mnemonic, id, roles) {mnemonic, id, roles}

static constexpr InstructionSpec kInstructions[] = {
    // 数据访问与传送
    E("ld", "ptx.ld", "dst,src"),
    E("st", "ptx.st", "dst,src"),
    E("mov", "ptx.mov", "dst,src"),
    E("cvt", "ptx.cvt", "dst,src"),

    // 算术
    E("add", "ptx.add", "dst,a,b"),
    E("sub", "ptx.sub", "dst,a,b"),
    E("mul", "ptx.mul", "dst,a,b"),
    E("div", "ptx.div", "dst,a,b"),
    E("mad", "ptx.mad", "dst,a,b,c"),
    E("fma", "ptx.fma", "dst,a,b,c"),
    E("neg", "ptx.neg", "dst,src"),
    E("abs", "ptx.abs", "dst,src"),
    E("min", "ptx.min", "dst,a,b"),
    E("max", "ptx.max", "dst,a,b"),

    // 逻辑与移位
    E("and", "ptx.and", "dst,a,b"),
    E("or", "ptx.or", "dst,a,b"),
    E("xor", "ptx.xor", "dst,a,b"),
    E("not", "ptx.not", "dst,src"),
    E("shl", "ptx.shl", "dst,a,b"),
    E("shr", "ptx.shr", "dst,a,b"),

    // 比较与谓词
    E("setp", "ptx.setp", "dst,a,b"),

    // 控制流
    E("bra", "ptx.bra", "target"),
    E("call", "ptx.call", "target"),
    E("ret", "ptx.ret", ""),
    E("exit", "ptx.exit", ""),
};

#undef E

const InstructionSpec* findInstruction(std::string_view mnemonic) {
    for (const auto& entry : kInstructions) {
        if (entry.mnemonic == mnemonic) {
            return &entry;
        }
    }
    return nullptr;
}

std::vector<std::string_view> allPtxSemanticIds() {
    std::vector<std::string_view> ids;
    auto add = [&](std::string_view id) {
        for (const auto existing : ids) {
            if (existing == id) {
                return;
            }
        }
        ids.push_back(id);
    };
    for (const auto& entry : kInstructions) {
        add(entry.semanticId);
    }
    for (const auto id : {"ptx.directive", "ptx.directive.version",
                          "ptx.directive.target", "ptx.directive.address_size",
                          "ptx.directive.entry", "ptx.directive.func",
                          "ptx.directive.param", "ptx.directive.local",
                          "ptx.directive.global"}) {
        add(id);
    }
    return ids;
}

}  // namespace asm_explain::ptx
