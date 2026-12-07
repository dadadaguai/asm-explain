#include "asm_explain/x86/instruction.h"

namespace asm_explain::x86 {

#define E(mnemonic, id, roles) {mnemonic, id, roles}

static constexpr InstructionSpec kInstructions[] = {
    // 数据传送
    E("movb", "x86.mov", "dst,src"),
    E("movw", "x86.mov", "dst,src"),
    E("movl", "x86.mov", "dst,src"),
    E("movq", "x86.mov", "dst,src"),
    E("movabsq", "x86.mov", "dst,src"),
    E("movzbl", "x86.movzx", "dst,src"),
    E("movzwl", "x86.movzx", "dst,src"),
    E("movzbq", "x86.movzx", "dst,src"),
    E("movzwq", "x86.movzx", "dst,src"),
    E("movsbl", "x86.movsx", "dst,src"),
    E("movswl", "x86.movsx", "dst,src"),
    E("movsbq", "x86.movsx", "dst,src"),
    E("movswq", "x86.movsx", "dst,src"),
    E("movslq", "x86.movsx", "dst,src"),
    E("cltq", "x86.cltq", ""),
    E("cltd", "x86.cltd", ""),
    E("cqto", "x86.cqto", ""),

    // 地址计算
    E("leal", "x86.lea", "dst,src"),
    E("leaq", "x86.lea", "dst,src"),

    // 算术
    E("addb", "x86.add", "dst,src"),
    E("addw", "x86.add", "dst,src"),
    E("addl", "x86.add", "dst,src"),
    E("addq", "x86.add", "dst,src"),
    E("subb", "x86.sub", "dst,src"),
    E("subw", "x86.sub", "dst,src"),
    E("subl", "x86.sub", "dst,src"),
    E("subq", "x86.sub", "dst,src"),
    E("imull", "x86.imul", "dst,src"),
    E("imulq", "x86.imul", "dst,src"),
    E("negb", "x86.neg", "dst"),
    E("negw", "x86.neg", "dst"),
    E("negl", "x86.neg", "dst"),
    E("negq", "x86.neg", "dst"),
    E("incb", "x86.inc", "dst"),
    E("incw", "x86.inc", "dst"),
    E("incl", "x86.inc", "dst"),
    E("incq", "x86.inc", "dst"),
    E("decb", "x86.dec", "dst"),
    E("decw", "x86.dec", "dst"),
    E("decl", "x86.dec", "dst"),
    E("decq", "x86.dec", "dst"),

    // 逻辑
    E("andb", "x86.and", "dst,src"),
    E("andw", "x86.and", "dst,src"),
    E("andl", "x86.and", "dst,src"),
    E("andq", "x86.and", "dst,src"),
    E("orb", "x86.or", "dst,src"),
    E("orw", "x86.or", "dst,src"),
    E("orl", "x86.or", "dst,src"),
    E("orq", "x86.or", "dst,src"),
    E("xorb", "x86.xor", "dst,src"),
    E("xorw", "x86.xor", "dst,src"),
    E("xorl", "x86.xor", "dst,src"),
    E("xorq", "x86.xor", "dst,src"),
    E("notb", "x86.not", "dst"),
    E("notw", "x86.not", "dst"),
    E("notl", "x86.not", "dst"),
    E("notq", "x86.not", "dst"),

    // 移位
    E("salb", "x86.sal", "dst,src"),
    E("salw", "x86.sal", "dst,src"),
    E("sall", "x86.sal", "dst,src"),
    E("salq", "x86.sal", "dst,src"),
    E("shlb", "x86.shl", "dst,src"),
    E("shlw", "x86.shl", "dst,src"),
    E("shll", "x86.shl", "dst,src"),
    E("shlq", "x86.shl", "dst,src"),
    E("sarb", "x86.sar", "dst,src"),
    E("sarw", "x86.sar", "dst,src"),
    E("sarl", "x86.sar", "dst,src"),
    E("sarq", "x86.sar", "dst,src"),
    E("shrb", "x86.shr", "dst,src"),
    E("shrw", "x86.shr", "dst,src"),
    E("shrl", "x86.shr", "dst,src"),
    E("shrq", "x86.shr", "dst,src"),

    // 比较 / 测试
    E("testb", "x86.test", "lhs,rhs"),
    E("testw", "x86.test", "lhs,rhs"),
    E("testl", "x86.test", "lhs,rhs"),
    E("testq", "x86.test", "lhs,rhs"),
    E("cmpb", "x86.cmp", "lhs,rhs"),
    E("cmpw", "x86.cmp", "lhs,rhs"),
    E("cmpl", "x86.cmp", "lhs,rhs"),
    E("cmpq", "x86.cmp", "lhs,rhs"),

    // 控制流
    E("call", "x86.call", "target"),
    E("callq", "x86.call", "target"),
    E("ret", "x86.ret", ""),
    E("retq", "x86.ret", ""),
    E("jmp", "x86.jmp", "target"),
    E("je", "x86.je", "target"),
    E("jz", "x86.je", "target"),
    E("jne", "x86.jne", "target"),
    E("jnz", "x86.jne", "target"),
    E("jg", "x86.jg", "target"),
    E("jge", "x86.jge", "target"),
    E("jl", "x86.jl", "target"),
    E("jle", "x86.jle", "target"),
    E("ja", "x86.ja", "target"),
    E("jae", "x86.jae", "target"),
    E("jb", "x86.jb", "target"),
    E("jnb", "x86.jae", "target"),
    E("jbe", "x86.jbe", "target"),
    E("js", "x86.js", "target"),
    E("jns", "x86.jns", "target"),
    E("leave", "x86.leave", ""),
    E("nop", "x86.nop", ""),
    E("endbr64", "x86.endbr64", ""),
    E("endbr32", "x86.endbr32", ""),
    E("syscall", "x86.syscall", ""),
    E("sysret", "x86.sysret", ""),
    E("sysretq", "x86.sysret", ""),

    // 栈
    E("pushq", "x86.push", "src"),
    E("pushl", "x86.push", "src"),
    E("popq", "x86.pop", "dst"),
    E("popl", "x86.pop", "dst"),

    // 除法
    E("idivb", "x86.idiv", "src"),
    E("idivw", "x86.idiv", "src"),
    E("idivl", "x86.idiv", "src"),
    E("idivq", "x86.idiv", "src"),
    E("divb", "x86.div", "src"),
    E("divw", "x86.div", "src"),
    E("divl", "x86.div", "src"),
    E("divq", "x86.div", "src"),

    // 条件置位
    E("sete", "x86.sete", "dst"),
    E("setz", "x86.sete", "dst"),
    E("setne", "x86.setne", "dst"),
    E("setnz", "x86.setne", "dst"),
    E("setg", "x86.setg", "dst"),
    E("setge", "x86.setge", "dst"),
    E("setl", "x86.setl", "dst"),
    E("setle", "x86.setle", "dst"),
    E("seta", "x86.seta", "dst"),
    E("setae", "x86.setae", "dst"),
    E("setb", "x86.setb", "dst"),
    E("setbe", "x86.setbe", "dst"),
    E("setc", "x86.setc", "dst"),
    E("setnc", "x86.setnc", "dst"),

    // 条件移动
    E("cmova", "x86.cmov", "dst,src"),
    E("cmovae", "x86.cmov", "dst,src"),
    E("cmovb", "x86.cmov", "dst,src"),
    E("cmovbe", "x86.cmov", "dst,src"),
    E("cmovc", "x86.cmov", "dst,src"),
    E("cmove", "x86.cmov", "dst,src"),
    E("cmovg", "x86.cmov", "dst,src"),
    E("cmovge", "x86.cmov", "dst,src"),
    E("cmovl", "x86.cmov", "dst,src"),
    E("cmovle", "x86.cmov", "dst,src"),
    E("cmovna", "x86.cmov", "dst,src"),
    E("cmovnae", "x86.cmov", "dst,src"),
    E("cmovnb", "x86.cmov", "dst,src"),
    E("cmovnbe", "x86.cmov", "dst,src"),
    E("cmovnc", "x86.cmov", "dst,src"),
    E("cmovne", "x86.cmov", "dst,src"),
    E("cmovng", "x86.cmov", "dst,src"),
    E("cmovnge", "x86.cmov", "dst,src"),
    E("cmovnl", "x86.cmov", "dst,src"),
    E("cmovnle", "x86.cmov", "dst,src"),
    E("cmovno", "x86.cmov", "dst,src"),
    E("cmovnp", "x86.cmov", "dst,src"),
    E("cmovns", "x86.cmov", "dst,src"),
    E("cmovnz", "x86.cmov", "dst,src"),
    E("cmovo", "x86.cmov", "dst,src"),
    E("cmovp", "x86.cmov", "dst,src"),
    E("cmovpe", "x86.cmov", "dst,src"),
    E("cmovpo", "x86.cmov", "dst,src"),
    E("cmovs", "x86.cmov", "dst,src"),
    E("cmovz", "x86.cmov", "dst,src"),

    // SSE / 标量浮点
    E("movss", "x86.movss", "dst,src"),
    E("movsd", "x86.movsd", "dst,src"),
    E("movaps", "x86.movaps", "dst,src"),
    E("movapd", "x86.movapd", "dst,src"),
    E("movd", "x86.movd", "dst,src"),
    E("movdqa", "x86.movdqa", "dst,src"),
    E("movups", "x86.movups", "dst,src"),
    E("addss", "x86.addss", "dst,src"),
    E("addsd", "x86.addsd", "dst,src"),
    E("subss", "x86.subss", "dst,src"),
    E("subsd", "x86.subsd", "dst,src"),
    E("mulss", "x86.mulss", "dst,src"),
    E("mulsd", "x86.mulsd", "dst,src"),
    E("divss", "x86.divss", "dst,src"),
    E("divsd", "x86.divsd", "dst,src"),
    E("cvtss2sd", "x86.cvtss2sd", "dst,src"),
    E("cvtsd2ss", "x86.cvtsd2ss", "dst,src"),
    E("cvtsi2ssl", "x86.cvtsi2ss", "dst,src"),
    E("cvtsi2ssq", "x86.cvtsi2ss", "dst,src"),
    E("cvtsi2sdl", "x86.cvtsi2sd", "dst,src"),
    E("cvtsi2sdq", "x86.cvtsi2sd", "dst,src"),
    E("cvttsd2sil", "x86.cvttsd2si", "dst,src"),
    E("cvttsd2siq", "x86.cvttsd2si", "dst,src"),
    E("cvttss2sil", "x86.cvttss2si", "dst,src"),
    E("cvttss2siq", "x86.cvttss2si", "dst,src"),
    E("ucomiss", "x86.ucomiss", "lhs,rhs"),
    E("ucomisd", "x86.ucomisd", "lhs,rhs"),
    E("comisd", "x86.comisd", "lhs,rhs"),
    E("maxsd", "x86.maxsd", "dst,src"),
    E("pxor", "x86.pxor", "dst,src"),
    E("xorps", "x86.xorps", "dst,src"),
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

namespace {

struct DirEntry {
    std::string_view name;
    std::string_view id;
};

constexpr DirEntry kDirectives[] = {
    {".text", "x86.directive.text"},
    {".data", "x86.directive.data"},
    {".bss", "x86.directive.bss"},
    {".globl", "x86.directive.globl"},
    {".global", "x86.directive.globl"},
    {".type", "x86.directive.type"},
    {".size", "x86.directive.size"},
    {".section", "x86.directive.section"},
    {".string", "x86.directive.string"},
    {".ascii", "x86.directive.ascii"},
    {".asciz", "x86.directive.asciz"},
    {".long", "x86.directive.long"},
    {".quad", "x86.directive.quad"},
    {".byte", "x86.directive.byte"},
    {".align", "x86.directive.align"},
    {".p2align", "x86.directive.align"},
    {".balign", "x86.directive.align"},
    {".local", "x86.directive.local"},
    {".comm", "x86.directive.comm"},
    {".zero", "x86.directive.zero"},
    {".space", "x86.directive.space"},
    {".skip", "x86.directive.space"},
    {".file", "x86.directive.file"},
    {".ident", "x86.directive.ident"},
    {".weak", "x86.directive.weak"},
    {".hidden", "x86.directive.hidden"},
    {".set", "x86.directive.set"},
};

}  // namespace

std::string_view directiveSemanticId(std::string_view directiveName) {
    for (const auto& d : kDirectives) {
        if (d.name == directiveName) {
            return d.id;
        }
    }
    return {};
}

std::vector<std::string_view> allX86SemanticIds() {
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
    for (const auto& entry : kDirectives) {
        add(entry.id);
    }
    add("x86.directive");
    add("x86.directive.cfi");
    add("x86.directive.intel_syntax");
    add("x86.directive.att_syntax");
    add("x86.directive.equ");
    add("x86.directive.equ_len");
    add("x86.imul3");
    add("x86.mov_load");
    add("x86.mov_store");
    add("x86.prologue");
    add("x86.epilogue");
    return ids;
}

}  // namespace asm_explain::x86
