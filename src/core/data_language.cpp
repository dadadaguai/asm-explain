#include "asm_explain/data_language.h"

#include <string>
#include <utility>

namespace asm_explain {
namespace {

std::string_view trim(std::string_view s) {
    while (!s.empty() && (s.front() == ' ' || s.front() == '\t')) {
        s.remove_prefix(1);
    }
    while (!s.empty() && (s.back() == ' ' || s.back() == '\t' || s.back() == '\r')) {
        s.remove_suffix(1);
    }
    return s;
}

std::string substitute(std::string_view t,
                       const std::map<std::string, std::string>& values) {
    std::string out;
    for (std::size_t i = 0; i < t.size();) {
        if (t[i] == '{') {
            const auto close = t.find('}', i + 1);
            if (close != std::string_view::npos) {
                const std::string key(t.substr(i + 1, close - i - 1));
                const auto it = values.find(key);
                if (it != values.end()) {
                    out += it->second;
                } else {
                    out.append(t.substr(i, close - i + 1));
                }
                i = close + 1;
                continue;
            }
        }
        out += t[i];
        ++i;
    }
    return out;
}

std::string registerWidth(std::string_view name) {
    if (name.size() >= 3 && name.compare(0, 3, "xmm") == 0) {
        return "128 位";
    }
    if (name == "rip") {
        return "64 位";
    }

    // r8b / r9w / r10d / r11 形式
    if (name.size() >= 2 && name[0] == 'r' && name[1] >= '0' && name[1] <= '9') {
        const char last = name.back();
        if (last == 'b') {
            return "8 位";
        }
        if (last == 'w') {
            return "16 位";
        }
        if (last == 'd') {
            return "32 位";
        }
        return "64 位";
    }

    if (name.size() == 2) {
        const char first = name[0];
        const char last = name[1];
        const bool ax = first == 'a' || first == 'b' || first == 'c' || first == 'd';
        if (ax && last == 'l') {
            return "8 位";
        }
        if (ax && last == 'h') {
            return "8 位";
        }
        if (ax && last == 'x') {
            return "16 位";
        }
        if ((first == 's' || first == 'd' || first == 'b') &&
            (last == 'i' || last == 'p')) {
            return "16 位";
        }
    }

    if (name.size() == 3) {
        const char first = name[0];
        const char second = name[1];
        const char third = name[2];
        const bool ex = second == 'a' || second == 'b' || second == 'c' ||
                        second == 'd';
        if (first == 'e' && ex && third == 'x') {
            return "32 位";
        }
        if (first == 'e' && (second == 's' || second == 'd' || second == 'b') &&
            third == 'p') {
            return "32 位";
        }
        if (first == 'e' && second == 's' && third == 'i') {
            return "32 位";
        }
        if (first == 'e' && second == 'd' && third == 'i') {
            return "32 位";
        }
        if (first == 'r' && ex && third == 'x') {
            return "64 位";
        }
        if (first == 'r' && (second == 's' || second == 'd' || second == 'b') &&
            third == 'p') {
            return "64 位";
        }
        if (first == 'r' && second == 's' && third == 'i') {
            return "64 位";
        }
        if (first == 'r' && second == 'd' && third == 'i') {
            return "64 位";
        }
    }
    return "";
}

std::string formatMemAddress(const Arg& a) {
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

}  // namespace

DataLanguage::DataLanguage(std::string name, std::string_view data)
    : name_(std::move(name)) {
    std::size_t start = 0;
    while (start < data.size()) {
        const auto eol = data.find('\n', start);
        const std::string_view line =
            eol == std::string_view::npos
                ? data.substr(start)
                : data.substr(start, eol - start);
        const std::string_view trimmed = trim(line);
        if (!trimmed.empty() && trimmed.front() != '#') {
            const auto eq = trimmed.find('=');
            if (eq != std::string_view::npos) {
                const auto key = trim(trimmed.substr(0, eq));
                const auto value = trim(trimmed.substr(eq + 1));
                if (!key.empty()) {
                    templates_[std::string(key)] = std::string(value);
                }
            }
        }
        if (eol == std::string_view::npos) {
            break;
        }
        start = eol + 1;
    }
}

std::string_view DataLanguage::name() const {
    return name_;
}

bool DataLanguage::hasTemplate(std::string_view id) const {
    return templates_.find(std::string(id)) != templates_.end();
}

std::string DataLanguage::render(const Explanation& e) const {
    std::map<std::string, std::string> values;
    for (const auto& [argName, arg] : e.args) {
        values[argName] = renderOperand(arg);
    }

    const auto it = templates_.find(e.id);
    if (it == templates_.end()) {
        // 回退：当前语言缺失 -> 英文（P2 暂缺）-> 语义 ID 原文。
        return e.id;
    }
    return substitute(it->second, values);
}

std::string DataLanguage::renderOperand(const Arg& a) const {
    switch (a.kind) {
    case Arg::Kind::Reg: {
        const std::string w = registerWidth(a.value);
        const std::string width = w.empty() ? "" : "（" + w + "）";
        return fill("operand.reg", {{"name", a.value}, {"width", width}});
    }
    case Arg::Kind::Imm:
        return fill("operand.imm", {{"value", a.value}});
    case Arg::Kind::Sym:
        return fill("operand.sym", {{"name", a.value}});
    case Arg::Kind::Text:
        return fill("operand.text", {{"value", a.value}});
    case Arg::Kind::Mem:
        return fill("operand.mem", {{"addr", formatMemAddress(a)}});
    }
    return a.value;
}

std::string DataLanguage::fill(
    std::string_view templateKey,
    const std::map<std::string, std::string>& values) const {
    const auto it = templates_.find(std::string(templateKey));
    if (it == templates_.end()) {
        for (const char* key : {"value", "name", "addr"}) {
            const auto v = values.find(key);
            if (v != values.end()) {
                return v->second;
            }
        }
        return {};
    }
    return substitute(it->second, values);
}

}  // namespace asm_explain
