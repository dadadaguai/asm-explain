#include "asm_explain/x86/att_parser.h"

#include "asm_explain/registry.h"
#include "asm_explain/x86/att_operand.h"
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

std::optional<Explanation> explainDirective(std::string_view code) {
    if (code.rfind(".cfi_", 0) == 0) {
        Explanation e;
        e.id = "x86.directive.cfi";
        return e;
    }

    const std::size_t end = code.find_first_of(" \t");
    const std::string_view name = code.substr(0, end);

    struct DirEntry {
        std::string_view name;
        std::string_view id;
    };
    static constexpr DirEntry kDirs[] = {
        {".text", "x86.directive.text"},       {".data", "x86.directive.data"},
        {".bss", "x86.directive.bss"},         {".globl", "x86.directive.globl"},
        {".global", "x86.directive.globl"},    {".type", "x86.directive.type"},
        {".size", "x86.directive.size"},       {".section", "x86.directive.section"},
        {".string", "x86.directive.string"},   {".asciz", "x86.directive.asciz"},
        {".long", "x86.directive.long"},       {".quad", "x86.directive.quad"},
        {".byte", "x86.directive.byte"},       {".align", "x86.directive.align"},
        {".p2align", "x86.directive.align"},   {".balign", "x86.directive.align"},
        {".local", "x86.directive.local"},     {".comm", "x86.directive.comm"},
        {".zero", "x86.directive.zero"},       {".file", "x86.directive.file"},
        {".ident", "x86.directive.ident"},     {".weak", "x86.directive.weak"},
        {".hidden", "x86.directive.hidden"},   {".set", "x86.directive.set"},
    };

    for (const auto& d : kDirs) {
        if (d.name == name) {
            Explanation e;
            e.id = std::string(d.id);
            return e;
        }
    }

    // 其余汇编器指令：通用条目，带指令名参数。
    Explanation e;
    e.id = "x86.directive";
    Arg a;
    a.kind = Arg::Kind::Text;
    a.value = std::string(name.substr(1));
    e.args.emplace_back("name", std::move(a));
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
    if (fileHead.find('%') != std::string_view::npos) {
        return true;
    }
    if (fileHead.find(".globl") != std::string_view::npos ||
        fileHead.find(".section") != std::string_view::npos) {
        return true;
    }
    return false;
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
    if (code.front() == '.') {
        return explainDirective(code);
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
    if (roles.size() != operands.size()) {
        return std::nullopt;
    }

    Explanation e;
    e.id = std::string(spec->semanticId);
    for (std::size_t i = 0; i < roles.size(); ++i) {
        // 规范顺序为目的操作数在前：AT&T 源在前，因此反转配对。
        const auto operand = trim(operands[roles.size() - 1 - i]);
        auto arg = parseAttOperand(operand);
        if (!arg) {
            return std::nullopt;
        }
        e.args.emplace_back(std::string(roles[i]), std::move(*arg));
    }
    return e;
}

void registerAttDialect(Registry& registry) {
    registry.registerDialect("att",
                             [] { return std::make_unique<AttParser>(); });
}

}  // namespace asm_explain::x86
