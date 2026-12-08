#include "asm_explain/x86/intel.h"

#include "asm_explain/registry.h"
#include "asm_explain/x86/att_operand.h"
#include "asm_explain/x86/instruction.h"

#include <cstdlib>
#include <memory>
#include <string>
#include <vector>

namespace asm_explain::x86 {
namespace {

std::string_view trim(std::string_view s) {
    while (!s.empty() && (s.front() == ' ' || s.front() == '\t')) {
        s.remove_prefix(1);
    }
    while (!s.empty() && (s.back() == ' ' || s.back() == '\t')) {
        s.remove_suffix(1);
    }
    return s;
}

std::vector<std::string_view> splitCsv(std::string_view s) {
    std::vector<std::string_view> out;
    if (s.empty()) {
        return out;
    }
    std::size_t start = 0;
    for (std::size_t i = 0; i < s.size(); ++i) {
        if (s[i] == ',') {
            out.push_back(s.substr(start, i - start));
            start = i + 1;
        }
    }
    out.push_back(s.substr(start));
    return out;
}

// 在方括号/字符串之外按逗号切分操作数。
std::vector<std::string_view> splitOperands(std::string_view s) {
    std::vector<std::string_view> out;
    int square = 0;
    bool inString = false;
    char quote = '\0';
    std::size_t start = 0;

    for (std::size_t i = 0; i < s.size(); ++i) {
        const char c = s[i];
        if (inString) {
            if (c == '\\') {
                ++i;
                continue;
            }
            if (c == quote) {
                inString = false;
            }
            continue;
        }
        if (c == '"' || c == '\'') {
            inString = true;
            quote = c;
        } else if (c == '[') {
            ++square;
        } else if (c == ']') {
            --square;
        } else if (c == ',' && square == 0) {
            out.push_back(s.substr(start, i - start));
            start = i + 1;
        }
    }
    out.push_back(s.substr(start));
    return out;
}

bool isNumber(std::string_view s) {
    if (s.empty()) {
        return false;
    }
    std::size_t i = 0;
    if (s[i] == '-' || s[i] == '+') {
        ++i;
    }
    if (i >= s.size()) {
        return false;
    }
    for (; i < s.size(); ++i) {
        if (s[i] < '0' || s[i] > '9') {
            return false;
        }
    }
    return true;
}

bool isX86Register(std::string_view n) {
    if (n == "rip") {
        return true;
    }
    if (n.size() >= 3 && (n.compare(0, 3, "xmm") == 0 ||
                          n.compare(0, 3, "ymm") == 0)) {
        return true;
    }
    if (n.size() >= 2 && n.compare(0, 2, "mm") == 0) {
        return true;
    }
    if (n.size() >= 2 && n[0] == 'r' && n[1] >= '0' && n[1] <= '9') {
        return true;
    }
    static const char* const kNames[] = {
        "rax", "rbx", "rcx", "rdx", "rsi", "rdi", "rbp", "rsp",
        "eax", "ebx", "ecx", "edx", "esi", "edi", "ebp", "esp",
        "ax", "bx", "cx", "dx", "si", "di", "bp", "sp",
        "al", "ah", "bl", "bh", "cl", "ch", "dl", "dh",
        "sil", "dil", "bpl", "spl", "st", "st(0)", "st(1)",
    };
    for (const auto* name : kNames) {
        if (n == name) {
            return true;
        }
    }
    return false;
}

void parseMemInside(std::string_view inside, Arg& a) {
    std::size_t i = 0;
    while (i < inside.size()) {
        while (i < inside.size() && inside[i] == ' ') {
            ++i;
        }
        if (i >= inside.size()) {
            break;
        }
        if (inside[i] == '+') {
            ++i;
            continue;
        }

        std::string term;
        if (inside[i] == '-') {
            term += '-';
            ++i;
        }
        while (i < inside.size() && inside[i] != '+' && inside[i] != '-') {
            if (inside[i] != ' ') {
                term += inside[i];
            }
            ++i;
        }

        const auto star = term.find('*');
        if (star != std::string::npos) {
            a.index = term.substr(0, star);
            a.scale = std::atoi(term.substr(star + 1).c_str());
            if (a.scale <= 0) {
                a.scale = 1;
            }
        } else if (isNumber(term)) {
            a.disp = term;
        } else if (isX86Register(term)) {
            if (a.base.empty()) {
                a.base = term;
            } else {
                a.index = term;
            }
        } else {
            a.disp = term;
        }
    }
}

std::optional<Arg> parseIntelOperand(std::string_view text) {
    text = trim(text);
    if (text.empty()) {
        return std::nullopt;
    }

    std::string_view expr = text;
    if (const auto ptr = text.find(" PTR "); ptr != std::string_view::npos) {
        expr = trim(text.substr(ptr + 5));
    }

    const auto open = expr.find('[');
    if (open != std::string_view::npos) {
        if (expr.back() != ']') {
            return std::nullopt;
        }
        Arg a;
        a.kind = Arg::Kind::Mem;
        a.value = std::string(text);
        if (open == 0) {
            parseMemInside(expr.substr(1, expr.size() - 2), a);
        } else {
            a.disp = std::string(trim(expr.substr(0, open)));
            a.base = std::string(trim(expr.substr(open + 1, expr.size() - open - 2)));
        }
        return a;
    }

    if (isX86Register(expr)) {
        Arg a;
        a.kind = Arg::Kind::Reg;
        a.value = std::string(expr);
        return a;
    }
    if (isNumber(expr)) {
        Arg a;
        a.kind = Arg::Kind::Imm;
        a.value = std::string(expr);
        return a;
    }

    Arg a;
    a.kind = Arg::Kind::Sym;
    a.value = std::string(expr);
    return a;
}

struct IntelSpec {
    std::string_view mnemonic;
    std::string_view semanticId;
    std::string_view roles;
};

#define I(mnemonic, id, roles) {mnemonic, id, roles}

constexpr IntelSpec kIntelInstructions[] = {
    I("mov", "x86.mov", "dst,src"),
    I("movzx", "x86.movzx", "dst,src"),
    I("movsx", "x86.movsx", "dst,src"),
    I("movsxd", "x86.movsx", "dst,src"),
    I("lea", "x86.lea", "dst,src"),
    I("add", "x86.add", "dst,src"),
    I("sub", "x86.sub", "dst,src"),
    I("imul", "x86.imul", "dst,src"),
    I("neg", "x86.neg", "dst"),
    I("inc", "x86.inc", "dst"),
    I("dec", "x86.dec", "dst"),
    I("and", "x86.and", "dst,src"),
    I("or", "x86.or", "dst,src"),
    I("xor", "x86.xor", "dst,src"),
    I("not", "x86.not", "dst"),
    I("sal", "x86.sal", "dst,src"),
    I("shl", "x86.shl", "dst,src"),
    I("sar", "x86.sar", "dst,src"),
    I("shr", "x86.shr", "dst,src"),
    I("test", "x86.test", "lhs,rhs"),
    I("cmp", "x86.cmp", "lhs,rhs"),
    I("call", "x86.call", "target"),
    I("ret", "x86.ret", ""),
    I("jmp", "x86.jmp", "target"),
    I("je", "x86.je", "target"),
    I("jz", "x86.je", "target"),
    I("jne", "x86.jne", "target"),
    I("jnz", "x86.jne", "target"),
    I("jg", "x86.jg", "target"),
    I("jge", "x86.jge", "target"),
    I("jl", "x86.jl", "target"),
    I("jle", "x86.jle", "target"),
    I("ja", "x86.ja", "target"),
    I("jae", "x86.jae", "target"),
    I("jb", "x86.jb", "target"),
    I("jnb", "x86.jae", "target"),
    I("jbe", "x86.jbe", "target"),
    I("js", "x86.js", "target"),
    I("jns", "x86.jns", "target"),
    I("leave", "x86.leave", ""),
    I("nop", "x86.nop", ""),
    I("endbr64", "x86.endbr64", ""),
    I("endbr32", "x86.endbr32", ""),
    I("push", "x86.push", "src"),
    I("pop", "x86.pop", "dst"),
    I("idiv", "x86.idiv", "src"),
    I("div", "x86.div", "src"),
    I("cdq", "x86.cltd", ""),
    I("cqo", "x86.cqto", ""),
    I("cdqe", "x86.cltq", ""),
    I("sete", "x86.sete", "dst"),
    I("setz", "x86.sete", "dst"),
    I("setne", "x86.setne", "dst"),
    I("setnz", "x86.setne", "dst"),
    I("setg", "x86.setg", "dst"),
    I("setge", "x86.setge", "dst"),
    I("setl", "x86.setl", "dst"),
    I("setle", "x86.setle", "dst"),
    I("seta", "x86.seta", "dst"),
    I("setae", "x86.setae", "dst"),
    I("setb", "x86.setb", "dst"),
    I("setbe", "x86.setbe", "dst"),
    I("setc", "x86.setc", "dst"),
    I("setnc", "x86.setnc", "dst"),

    // 条件移动
    I("cmova", "x86.cmov", "dst,src"),
    I("cmovae", "x86.cmov", "dst,src"),
    I("cmovb", "x86.cmov", "dst,src"),
    I("cmovbe", "x86.cmov", "dst,src"),
    I("cmovc", "x86.cmov", "dst,src"),
    I("cmove", "x86.cmov", "dst,src"),
    I("cmovg", "x86.cmov", "dst,src"),
    I("cmovge", "x86.cmov", "dst,src"),
    I("cmovl", "x86.cmov", "dst,src"),
    I("cmovle", "x86.cmov", "dst,src"),
    I("cmovna", "x86.cmov", "dst,src"),
    I("cmovnae", "x86.cmov", "dst,src"),
    I("cmovnb", "x86.cmov", "dst,src"),
    I("cmovnbe", "x86.cmov", "dst,src"),
    I("cmovnc", "x86.cmov", "dst,src"),
    I("cmovne", "x86.cmov", "dst,src"),
    I("cmovng", "x86.cmov", "dst,src"),
    I("cmovnge", "x86.cmov", "dst,src"),
    I("cmovnl", "x86.cmov", "dst,src"),
    I("cmovnle", "x86.cmov", "dst,src"),
    I("cmovno", "x86.cmov", "dst,src"),
    I("cmovnp", "x86.cmov", "dst,src"),
    I("cmovns", "x86.cmov", "dst,src"),
    I("cmovnz", "x86.cmov", "dst,src"),
    I("cmovo", "x86.cmov", "dst,src"),
    I("cmovp", "x86.cmov", "dst,src"),
    I("cmovpe", "x86.cmov", "dst,src"),
    I("cmovpo", "x86.cmov", "dst,src"),
    I("cmovs", "x86.cmov", "dst,src"),
    I("cmovz", "x86.cmov", "dst,src"),

    I("movss", "x86.movss", "dst,src"),
    I("movsd", "x86.movsd", "dst,src"),
    I("movaps", "x86.movaps", "dst,src"),
    I("movapd", "x86.movapd", "dst,src"),
    I("movd", "x86.movd", "dst,src"),
    I("movdqa", "x86.movdqa", "dst,src"),
    I("movups", "x86.movups", "dst,src"),
    I("movq", "x86.mov", "dst,src"),
    I("addss", "x86.addss", "dst,src"),
    I("addsd", "x86.addsd", "dst,src"),
    I("subss", "x86.subss", "dst,src"),
    I("subsd", "x86.subsd", "dst,src"),
    I("mulss", "x86.mulss", "dst,src"),
    I("mulsd", "x86.mulsd", "dst,src"),
    I("divss", "x86.divss", "dst,src"),
    I("divsd", "x86.divsd", "dst,src"),
    I("cvtss2sd", "x86.cvtss2sd", "dst,src"),
    I("cvtsd2ss", "x86.cvtsd2ss", "dst,src"),
    I("cvtsi2ss", "x86.cvtsi2ss", "dst,src"),
    I("cvtsi2sd", "x86.cvtsi2sd", "dst,src"),
    I("cvttsd2si", "x86.cvttsd2si", "dst,src"),
    I("cvttss2si", "x86.cvttss2si", "dst,src"),
    I("ucomiss", "x86.ucomiss", "lhs,rhs"),
    I("ucomisd", "x86.ucomisd", "lhs,rhs"),
    I("comisd", "x86.comisd", "lhs,rhs"),
    I("maxsd", "x86.maxsd", "dst,src"),
    I("pxor", "x86.pxor", "dst,src"),
    I("xorps", "x86.xorps", "dst,src"),
};

#undef I

const IntelSpec* findIntelInstruction(std::string_view mnemonic) {
    for (const auto& entry : kIntelInstructions) {
        if (entry.mnemonic == mnemonic) {
            return &entry;
        }
    }
    return nullptr;
}

std::optional<Explanation> explainIntelDirective(std::string_view code) {
    const std::size_t end = code.find_first_of(" \t");
    const std::string_view name = code.substr(0, end);
    if (name == ".intel_syntax") {
        Explanation e;
        e.id = "x86.directive.intel_syntax";
        return e;
    }
    if (name == ".att_syntax") {
        Explanation e;
        e.id = "x86.directive.att_syntax";
        return e;
    }

    const std::string_view id = directiveSemanticId(name);
    Explanation e;
    if (!id.empty()) {
        e.id = std::string(id);
    } else {
        e.id = "x86.directive";
        Arg a;
        a.kind = Arg::Kind::Text;
        a.value = std::string(name.substr(1));
        e.args.emplace_back("name", std::move(a));
    }
    return e;
}

}  // namespace

std::optional<Explanation> explainIntelCode(std::string_view code) {
    code = trim(code);
    if (code.empty() || code.back() == ':') {
        return std::nullopt;
    }
    if (code.front() == '.') {
        return explainIntelDirective(code);
    }

    const std::size_t sep = code.find_first_of(" \t");
    const std::string_view mnemonic = code.substr(0, sep);
    const std::string_view rest =
        sep == std::string_view::npos ? std::string_view{} : code.substr(sep + 1);

    const IntelSpec* spec = findIntelInstruction(mnemonic);
    if (spec == nullptr) {
        return std::nullopt;
    }

    auto roles = splitCsv(spec->roles);
    auto operands = splitOperands(trim(rest));
    if (operands.size() == 1 && trim(operands[0]).empty()) {
        operands.clear();
    }
    std::string semanticId(spec->semanticId);
    if (semanticId == "x86.imul" && operands.size() == 3) {
        // Intel: imul dst, src, imm
        roles = {"dst", "src", "imm"};
        semanticId = "x86.imul3";
    }
    if (roles.size() != operands.size()) {
        return std::nullopt;
    }

    Explanation e;
    e.id = std::move(semanticId);
    for (std::size_t i = 0; i < roles.size(); ++i) {
        auto arg = parseIntelOperand(trim(operands[i]));
        if (!arg) {
            return std::nullopt;
        }
        e.args.emplace_back(std::string(roles[i]), std::move(*arg));
    }
    if (e.id == "x86.lea") {
        // LEA 只做地址计算，不访问内存：把 Mem 源改写成地址表达式。
        for (auto& [role, arg] : e.args) {
            if (role == "src" && arg.kind == Arg::Kind::Mem) {
                Arg expr;
                expr.kind = Arg::Kind::Sym;
                expr.value = addressExpression(arg);
                arg = std::move(expr);
            }
        }
    } else if (e.id == "x86.mov" && e.args.size() == 2) {
        Arg& dst = e.args[0].second;
        Arg& src = e.args[1].second;
        if (src.kind == Arg::Kind::Mem && dst.kind == Arg::Kind::Reg) {
            e.id = "x86.mov_load";
            Arg addr;
            addr.kind = Arg::Kind::Sym;
            addr.value = memoryAddress(src);
            src = std::move(addr);
        } else if (dst.kind == Arg::Kind::Mem && src.kind != Arg::Kind::Mem) {
            e.id = "x86.mov_store";
            Arg addr;
            addr.kind = Arg::Kind::Sym;
            addr.value = memoryAddress(dst);
            dst = std::move(addr);
        }
    }
    return e;
}

std::string_view IntelParser::name() const {
    return "intel";
}

std::string_view IntelParser::commentPrefix() const {
    return "#";
}

bool IntelParser::detect(std::string_view fileHead) const {
    return fileHead.find(".intel_syntax") != std::string_view::npos;
}

std::optional<Explanation> IntelParser::explain(std::string_view line) {
    const auto scanned = scanner_.scan(line);
    return explainIntelCode(trim(scanned.code));
}

void registerIntelDialect(Registry& registry) {
    registry.registerDialect("intel",
                             [] { return std::make_unique<IntelParser>(); });
}

}  // namespace asm_explain::x86
