#include "asm_explain/llvmir/instruction.h"

namespace asm_explain::llvmir {

#define E(mnemonic, id, roles) {mnemonic, id, roles}

static constexpr InstructionSpec kInstructions[] = {
    // 内存
    E("alloca", "llvm.alloca", "dst,type"),
    E("load", "llvm.load", "dst,src"),
    E("store", "llvm.store", "value,ptr"),

    // 整数运算
    E("add", "llvm.add", "dst,a,b"),
    E("sub", "llvm.sub", "dst,a,b"),
    E("mul", "llvm.mul", "dst,a,b"),
    E("udiv", "llvm.udiv", "dst,a,b"),
    E("sdiv", "llvm.sdiv", "dst,a,b"),
    E("urem", "llvm.urem", "dst,a,b"),
    E("srem", "llvm.srem", "dst,a,b"),
    E("shl", "llvm.shl", "dst,a,b"),
    E("lshr", "llvm.lshr", "dst,a,b"),
    E("ashr", "llvm.ashr", "dst,a,b"),
    E("and", "llvm.and", "dst,a,b"),
    E("or", "llvm.or", "dst,a,b"),
    E("xor", "llvm.xor", "dst,a,b"),

    // 浮点运算
    E("fadd", "llvm.fadd", "dst,a,b"),
    E("fsub", "llvm.fsub", "dst,a,b"),
    E("fmul", "llvm.fmul", "dst,a,b"),
    E("fdiv", "llvm.fdiv", "dst,a,b"),
    E("frem", "llvm.frem", "dst,a,b"),
    E("fneg", "llvm.fneg", "dst,src"),

    // 比较 / 选择
    E("icmp", "llvm.icmp", "dst,a,b"),
    E("fcmp", "llvm.fcmp", "dst,a,b"),
    E("select", "llvm.select", "dst,a,b"),

    // 类型转换
    E("sext", "llvm.sext", "dst,src"),
    E("zext", "llvm.zext", "dst,src"),
    E("trunc", "llvm.trunc", "dst,src"),
    E("bitcast", "llvm.bitcast", "dst,src"),
    E("fptosi", "llvm.fptosi", "dst,src"),
    E("fptoui", "llvm.fptoui", "dst,src"),
    E("sitofp", "llvm.sitofp", "dst,src"),
    E("uitofp", "llvm.uitofp", "dst,src"),
    E("fptrunc", "llvm.fptrunc", "dst,src"),
    E("fpext", "llvm.fpext", "dst,src"),
    E("ptrtoint", "llvm.ptrtoint", "dst,src"),
    E("inttoptr", "llvm.inttoptr", "dst,src"),
    E("addrspacecast", "llvm.addrspacecast", "dst,src"),
    E("freeze", "llvm.freeze", "dst,src"),

    // 其他
    E("getelementptr", "llvm.gep", "dst,src"),
    E("extractvalue", "llvm.extractvalue", "dst,src"),
    E("insertvalue", "llvm.insertvalue", "dst,src"),
    E("va_arg", "llvm.va_arg", "dst,src"),
    E("extractelement", "llvm.extractelement", "dst,src"),
    E("insertelement", "llvm.insertelement", "dst,src"),
    E("shufflevector", "llvm.shufflevector", "dst,src"),
    E("phi", "llvm.phi", "dst"),
    E("br", "llvm.br", "target"),
    E("ret", "llvm.ret", "value"),
    E("call", "llvm.call", "target"),
    E("invoke", "llvm.invoke", "target"),
    E("resume", "llvm.resume", ""),
    E("landingpad", "llvm.landingpad", "dst"),
    E("switch", "llvm.switch", "cond"),
    E("unreachable", "llvm.unreachable", ""),
    E("fence", "llvm.fence", ""),
    E("atomicrmw", "llvm.atomicrmw", "dst,src"),
    E("cmpxchg", "llvm.cmpxchg", "dst,src"),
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

std::vector<std::string_view> allLlvmSemanticIds() {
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
    add("llvm.brcond");
    add("llvm.clause");
    for (const auto id : {"llvm.define", "llvm.declare", "llvm.global",
                          "llvm.constant", "llvm.directive.source_filename",
                          "llvm.directive.datalayout", "llvm.directive.triple",
                          "llvm.directive.attributes", "llvm.directive.metadata",
                          "llvm.directive.type", "llvm.directive.comdat"}) {
        add(id);
    }
    return ids;
}

}  // namespace asm_explain::llvmir
