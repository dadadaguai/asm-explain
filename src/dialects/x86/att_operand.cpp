#include "asm_explain/x86/att_operand.h"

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

bool parsePositiveInt(std::string_view s, int& out) {
    if (s.empty()) {
        return false;
    }
    int value = 0;
    for (const char c : s) {
        if (c < '0' || c > '9') {
            return false;
        }
        value = value * 10 + (c - '0');
        if (value < 0) {
            return false; // 溢出保护（简化）
        }
    }
    if (value == 0) {
        return false;
    }
    out = value;
    return true;
}

std::string stripPercent(std::string_view s) {
    if (!s.empty() && s.front() == '%') {
        s.remove_prefix(1);
    }
    return std::string(s);
}

std::optional<std::string> unquote(std::string_view s) {
    if (s.size() < 2) {
        return std::nullopt;
    }
    const char quote = s.front();
    if ((quote != '"' && quote != '\'') || s.back() != quote) {
        return std::nullopt;
    }
    std::string out;
    for (std::size_t i = 1; i + 1 < s.size(); ++i) {
        const char c = s[i];
        if (c == '\\' && i + 2 < s.size()) {
            out += s[++i];
        } else {
            out += c;
        }
    }
    return out;
}

}  // namespace

std::optional<Arg> parseAttOperand(std::string_view text) {
    text = trim(text);
    if (text.empty()) {
        return std::nullopt;
    }

    // 寄存器：%eax
    if (text.front() == '%') {
        const auto name = text.substr(1);
        if (name.empty()) {
            return std::nullopt;
        }
        Arg a;
        a.kind = Arg::Kind::Reg;
        a.value = std::string(name);
        return a;
    }

    // 立即数：$42；若 $ 后是符号（如 $msg_len）则按符号处理。
    if (text.front() == '$') {
        const auto v = text.substr(1);
        if (v.empty()) {
            return std::nullopt;
        }
        Arg a;
        const bool isNumber =
            (v[0] >= '0' && v[0] <= '9') || v[0] == '-' || v[0] == '+';
        a.kind = isNumber ? Arg::Kind::Imm : Arg::Kind::Sym;
        a.value = std::string(v);
        return a;
    }

    // 字符串："..." 或 '...'
    if (text.front() == '"' || text.front() == '\'') {
        const auto content = unquote(text);
        if (!content) {
            return std::nullopt;
        }
        Arg a;
        a.kind = Arg::Kind::Text;
        a.value = *content;
        return a;
    }

    // 内存寻址：disp(base,index,scale)
    const auto open = text.find('(');
    if (open != std::string_view::npos) {
        if (text.back() != ')') {
            return std::nullopt;
        }
        const auto disp = text.substr(0, open);
        const auto inner = text.substr(open + 1, text.size() - open - 2);

        std::vector<std::string_view> parts;
        std::size_t pos = 0;
        std::size_t sep = inner.find(',');
        while (sep != std::string_view::npos) {
            parts.push_back(inner.substr(pos, sep - pos));
            pos = sep + 1;
            sep = inner.find(',', pos);
        }
        parts.push_back(inner.substr(pos));

        if (parts.size() > 3) {
            return std::nullopt;
        }
        bool hasAny = false;
        for (const auto p : parts) {
            if (!p.empty()) {
                hasAny = true;
                break;
            }
        }
        if (!hasAny) {
            return std::nullopt;
        }

        std::string base;
        std::string index;
        int scale = 1;

        base = stripPercent(parts[0]);
        if (parts.size() >= 2) {
            index = stripPercent(parts[1]);
        }
        if (parts.size() == 3) {
            if (!parsePositiveInt(parts[2], scale)) {
                return std::nullopt;
            }
        }

        Arg a;
        a.kind = Arg::Kind::Mem;
        a.value = std::string(text);
        a.disp = std::string(disp);
        a.base = std::move(base);
        a.index = std::move(index);
        a.scale = scale;
        return a;
    }

    // 符号 / 标签：main、.LC0
    Arg a;
    a.kind = Arg::Kind::Sym;
    a.value = std::string(text);
    return a;
}

std::string addressExpression(const Arg& a) {
    std::string out;
    auto addTerm = [&](const std::string& term) {
        if (term.empty()) {
            return;
        }
        if (out.empty()) {
            out = term;
            return;
        }
        if (term[0] == '-') {
            out += " - ";
            out += term.substr(1);
        } else {
            out += " + ";
            out += term;
        }
    };

    addTerm(a.base);
    if (!a.index.empty()) {
        std::string term = a.index;
        if (a.scale != 1) {
            term += "*";
            term += std::to_string(a.scale);
        }
        addTerm(term);
    }
    addTerm(a.disp);
    return out;
}

std::string memoryAddress(const Arg& mem) {
    return "[" + addressExpression(mem) + "]";
}

}  // namespace asm_explain::x86
