#include "asm_explain/ptx/parser.h"

#include "asm_explain/registry.h"
#include "asm_explain/ptx/instruction.h"

#include <memory>
#include <string>
#include <vector>

namespace asm_explain::ptx {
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

// 在括号/方括号/字符串之外按逗号切分。
std::vector<std::string_view> splitOperands(std::string_view s) {
    std::vector<std::string_view> out;
    int square = 0;
    int round = 0;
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
        } else if (c == '(') {
            ++round;
        } else if (c == ')') {
            --round;
        } else if (c == ',' && square == 0 && round == 0) {
            out.push_back(s.substr(start, i - start));
            start = i + 1;
        }
    }
    out.push_back(s.substr(start));
    return out;
}

std::string stripPercent(std::string_view s) {
    if (!s.empty() && s.front() == '%') {
        s.remove_prefix(1);
    }
    return std::string(s);
}

std::optional<Arg> parsePtxOperand(std::string_view text) {
    text = trim(text);
    if (text.empty()) {
        return std::nullopt;
    }

    if (text.front() == '%') {
        Arg a;
        a.kind = Arg::Kind::Reg;
        a.value = std::string(text.substr(1));
        return a;
    }

    if (text.front() == '[') {
        if (text.back() != ']') {
            return std::nullopt;
        }
        const auto inner = trim(text.substr(1, text.size() - 2));
        Arg a;
        a.kind = Arg::Kind::Mem;
        a.value = std::string(text);
        const auto plus = inner.find('+');
        if (plus == std::string_view::npos) {
            a.base = stripPercent(inner);
        } else {
            a.base = stripPercent(trim(inner.substr(0, plus)));
            a.disp = std::string(trim(inner.substr(plus + 1)));
        }
        return a;
    }

    if ((text.front() >= '0' && text.front() <= '9') || text.front() == '-') {
        Arg a;
        a.kind = Arg::Kind::Imm;
        a.value = std::string(text);
        return a;
    }

    Arg a;
    a.kind = Arg::Kind::Sym;
    a.value = std::string(text);
    return a;
}

std::optional<Explanation> explainDirective(std::string_view code) {
    const std::size_t end = code.find_first_of(" \t");
    const std::string_view name = code.substr(0, end);

    struct DirEntry {
        std::string_view name;
        std::string_view id;
    };
    static constexpr DirEntry kDirs[] = {
        {".version", "ptx.directive.version"},
        {".target", "ptx.directive.target"},
        {".address_size", "ptx.directive.address_size"},
        {".entry", "ptx.directive.entry"},
        {".func", "ptx.directive.func"},
        {".param", "ptx.directive.param"},
        {".local", "ptx.directive.local"},
        {".global", "ptx.directive.global"},
    };
    for (const auto& d : kDirs) {
        if (d.name == name) {
            Explanation e;
            e.id = std::string(d.id);
            return e;
        }
    }

    Explanation e;
    e.id = "ptx.directive";
    Arg a;
    a.kind = Arg::Kind::Text;
    a.value = std::string(name.substr(1));
    e.args.emplace_back("name", std::move(a));
    return e;
}

}  // namespace

std::string_view PtxParser::name() const {
    return "ptx";
}

std::string_view PtxParser::commentPrefix() const {
    return "//";
}

bool PtxParser::detect(std::string_view fileHead) const {
    return fileHead.find(".version") != std::string_view::npos ||
           fileHead.find(".target") != std::string_view::npos ||
           fileHead.find(".address_size") != std::string_view::npos;
}

std::optional<Explanation> PtxParser::explain(std::string_view line) {
    const auto scanned = scanner_.scan(line);
    std::string_view code = trim(scanned.code);
    if (code.empty()) {
        return std::nullopt;
    }
    if (code.back() == ';') {
        code.remove_suffix(1);
        code = trim(code);
    }
    if (code.empty()) {
        return std::nullopt;
    }
    if (code.back() == ':') {
        return std::nullopt; // 标签
    }
    if (code.front() == '.') {
        return explainDirective(code);
    }

    // 去掉前置谓词 @%p1
    if (code.front() == '@') {
        const auto sp = code.find_first_of(" \t");
        if (sp == std::string_view::npos) {
            return std::nullopt;
        }
        code = trim(code.substr(sp + 1));
    }

    const std::size_t sep = code.find_first_of(" \t");
    const std::string_view mnemonic = code.substr(0, sep);
    const std::string_view rest =
        sep == std::string_view::npos ? std::string_view{} : code.substr(sep + 1);
    const std::string_view base = mnemonic.substr(0, mnemonic.find('.'));

    const InstructionSpec* spec = findInstruction(base);
    if (spec == nullptr) {
        return std::nullopt;
    }

    auto roles = splitCsv(spec->roles);
    auto operands = splitOperands(trim(rest));

    // 过滤 call 的 (返回/参数) 括号组。
    std::vector<std::string_view> filtered;
    for (const auto op : operands) {
        const auto t = trim(op);
        if (t.empty()) {
            continue;
        }
        if (t.front() == '(' && t.back() == ')') {
            continue;
        }
        filtered.push_back(t);
    }
    if (roles.size() != filtered.size()) {
        return std::nullopt;
    }

    Explanation e;
    e.id = std::string(spec->semanticId);
    for (std::size_t i = 0; i < roles.size(); ++i) {
        auto arg = parsePtxOperand(filtered[i]);
        if (!arg) {
            return std::nullopt;
        }
        e.args.emplace_back(std::string(roles[i]), std::move(*arg));
    }
    return e;
}

void registerPtxDialect(Registry& registry) {
    registry.registerDialect("ptx",
                             [] { return std::make_unique<PtxParser>(); });
}

}  // namespace asm_explain::ptx
