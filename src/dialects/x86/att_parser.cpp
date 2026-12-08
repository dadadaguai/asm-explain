#include "asm_explain/x86/att_parser.h"

#include "asm_explain/registry.h"
#include "asm_explain/x86/att_operand.h"
#include "asm_explain/x86/intel.h"
#include "asm_explain/x86/instruction.h"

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

// 按逗号切分角色串；空串返回空。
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

// 在括号/字符串之外按分隔符切分操作数。
std::vector<std::string_view> splitOperands(std::string_view s) {
    std::vector<std::string_view> out;
    int paren = 0;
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
        } else if (c == '(') {
            ++paren;
        } else if (c == ')') {
            --paren;
        } else if (c == ',' && paren == 0) {
            out.push_back(s.substr(start, i - start));
            start = i + 1;
        }
    }
    out.push_back(s.substr(start));
    return out;
}

Arg symArg(std::string_view v) {
    Arg a;
    a.kind = Arg::Kind::Sym;
    a.value = std::string(v);
    return a;
}

std::string friendlySection(std::string_view section) {
    if (section == ".text") {
        return "代码段";
    }
    if (section == ".rodata" || section == ".data.rel.ro") {
        return "只读数据段";
    }
    if (section == ".data") {
        return "已初始化数据段";
    }
    if (section == ".bss") {
        return "未初始化数据段（运行时自动清零）";
    }
    return "指定段（" + std::string(section) + "）";
}

std::optional<Explanation> explainDirective(std::string_view code) {
    if (code.rfind(".cfi_", 0) == 0) {
        Explanation e;
        e.id = "x86.directive.cfi";
        return e;
    }

    const std::size_t end = code.find_first_of(" \t");
    const std::string_view name = code.substr(0, end);
    const std::string_view operand =
        end == std::string_view::npos ? std::string_view{} : trim(code.substr(end + 1));
    Explanation e;
    const std::string_view id = directiveSemanticId(name);
    if (!id.empty()) {
        e.id = std::string(id);
        if (id == "x86.directive.section") {
            const std::string_view section =
                operand.substr(0, operand.find_first_of(" \t,"));
            e.args = {{"section", symArg(friendlySection(section))}};
        } else if (id == "x86.directive.globl") {
            const std::string_view symbol =
                operand.substr(0, operand.find_first_of(" \t,"));
            e.args = {{"name", symArg(symbol)}};
        } else if (id == "x86.directive.space") {
            const std::string_view count =
                operand.substr(0, operand.find_first_of(" \t,"));
            e.args = {{"count", symArg(count)}};
        }
        return e;
    } else {
        // 其余汇编器指令：通用条目，带指令名参数。
        e.id = "x86.directive";
        e.args = {{"name", symArg(name.substr(1))}};
    }
    return e;
}

}  // namespace

std::string_view AttParser::name() const {
    return "att";
}

std::string_view AttParser::commentPrefix() const {
    return "#";
}

bool AttParser::detect(std::string_view fileHead) const {
    // AT&T 的特征是 % 寄存器前缀；Intel/PTX 不用它（PTX 另由 .version 等优先匹配）。
    return fileHead.find('%') != std::string_view::npos;
}

std::optional<Explanation> AttParser::explain(std::string_view line) {
    const auto scanned = scanner_.scan(line);
    const std::string_view code = trim(scanned.code);
    if (code.empty()) {
        return std::nullopt; // 空行 / 纯注释行
    }
    if (code.back() == ':') {
        return std::nullopt; // 标签
    }
    // 汇编期常量赋值：symbol = expression（GAS 中等价于 .equ）。
    {
        const std::size_t eq = code.find('=');
        if (eq != std::string_view::npos) {
            const std::string_view lhs = trim(code.substr(0, eq));
            const std::string_view rhs = trim(code.substr(eq + 1));
            bool valid = !lhs.empty();
            for (const char c : lhs) {
                if (!(isalnum(static_cast<unsigned char>(c)) || c == '_' ||
                      c == '.' || c == '$')) {
                    valid = false;
                    break;
                }
            }
            if (valid && (isalpha(static_cast<unsigned char>(lhs[0])) ||
                          lhs[0] == '_' || lhs[0] == '.')) {
                Explanation e;
                if (rhs.size() >= 3 && rhs[0] == '.' && rhs[1] == ' ' &&
                    rhs[2] == '-') {
                    // 经典字符串长度惯用法：name = . - msg
                    e.id = "x86.directive.equ_len";
                    e.args = {{"sym", symArg(trim(rhs.substr(3)))}};
                } else {
                    e.id = "x86.directive.equ";
                    e.args = {{"name", symArg(lhs)}, {"expr", symArg(rhs)}};
                }
                return e;
            }
        }
    }
    if (code.front() == '.') {
        if (code.rfind(".intel_syntax", 0) == 0) {
            intelMode_ = true;
            Explanation e;
            e.id = "x86.directive.intel_syntax";
            return e;
        }
        if (code.rfind(".att_syntax", 0) == 0) {
            intelMode_ = false;
            Explanation e;
            e.id = "x86.directive.att_syntax";
            return e;
        }
        return explainDirective(code);
    }
    if (intelMode_) {
        return explainIntelCode(code);
    }

    const std::size_t sep = code.find_first_of(" \t");
    const std::string_view mnemonic = code.substr(0, sep);
    const std::string_view rest =
        sep == std::string_view::npos ? std::string_view{} : code.substr(sep + 1);

    const InstructionSpec* spec = findInstruction(mnemonic);
    if (spec == nullptr) {
        return std::nullopt;
    }

    auto roles = splitCsv(spec->roles);
    auto operands = splitOperands(trim(rest));
    // 去掉可能存在的空串（无操作数时 split 产生一个空元素）。
    if (operands.size() == 1 && trim(operands[0]).empty()) {
        operands.clear();
    }

    // 跨行识别：函数序言 / 尾声（依据上一行的状态）。
    bool prologue = false;
    bool epilogue = false;
    {
        const bool frameMov =
            (mnemonic == "movq" || mnemonic == "movl") && operands.size() == 2 &&
            ((trim(operands[0]) == "%rsp" && trim(operands[1]) == "%rbp") ||
             (trim(operands[0]) == "%esp" && trim(operands[1]) == "%ebp"));
        const bool prevPushRbp =
            prevMnemonic_.size() >= 4 &&
            prevMnemonic_.compare(0, 4, "push") == 0 &&
            prevOperands_.size() == 1 &&
            (prevOperands_[0] == "%rbp" || prevOperands_[0] == "%ebp");
        const bool prevPopRbp =
            prevMnemonic_.size() >= 3 &&
            prevMnemonic_.compare(0, 3, "pop") == 0 &&
            prevOperands_.size() == 1 &&
            (prevOperands_[0] == "%rbp" || prevOperands_[0] == "%ebp");
        prologue = frameMov && prevPushRbp;
        epilogue = (mnemonic == "ret" || mnemonic == "retq") &&
                   (prevMnemonic_ == "leave" || prevPopRbp);
    }

    // 更新状态为当前行。
    prevMnemonic_ = std::string(mnemonic);
    prevOperands_.clear();
    for (const auto op : operands) {
        prevOperands_.push_back(std::string(trim(op)));
    }

    if (prologue) {
        Explanation e;
        e.id = "x86.prologue";
        e.args = {{"dst", *parseAttOperand(trim(operands[1]))},
                  {"src", *parseAttOperand(trim(operands[0]))}};
        return e;
    }
    if (epilogue) {
        Explanation e;
        e.id = "x86.epilogue";
        return e;
    }

    std::string semanticId(spec->semanticId);
    if (semanticId == "x86.imul" && operands.size() == 3) {
        // AT&T 三操作数 imul：imm, src, dst
        roles = {"dst", "src", "imm"};
        semanticId = "x86.imul3";
    } else if (operands.size() == 1 &&
               (semanticId == "x86.sal" || semanticId == "x86.shl" ||
                semanticId == "x86.sar" || semanticId == "x86.shr")) {
        // 单操作数移位：隐含移位量为 1。
        operands.push_back("$1");
    }
    if (roles.size() != operands.size()) {
        return std::nullopt;
    }

    Explanation e;
    e.id = std::move(semanticId);
    for (std::size_t i = 0; i < roles.size(); ++i) {
        // 规范顺序为目的操作数在前：AT&T 源在前，因此反转配对。
        const auto operand = trim(operands[roles.size() - 1 - i]);
        auto arg = parseAttOperand(operand);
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

void registerAttDialect(Registry& registry) {
    registry.registerDialect("att",
                             [] { return std::make_unique<AttParser>(); });
}

}  // namespace asm_explain::x86
