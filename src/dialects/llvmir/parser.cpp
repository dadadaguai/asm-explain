#include "asm_explain/llvmir/parser.h"

#include "asm_explain/llvmir/instruction.h"
#include "asm_explain/registry.h"

#include <memory>
#include <string>
#include <vector>

namespace asm_explain::llvmir {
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

std::vector<std::string_view> splitTopLevel(std::string_view s, char sep) {
    std::vector<std::string_view> out;
    int depth = 0;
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
        } else if (c == '[' || c == '(' || c == '{') {
            ++depth;
        } else if (c == ']' || c == ')' || c == '}') {
            --depth;
        } else if (c == sep && depth == 0) {
            out.push_back(s.substr(start, i - start));
            start = i + 1;
        }
    }
    out.push_back(s.substr(start));
    return out;
}

std::string_view lastToken(std::string_view s) {
    s = trim(s);
    const auto pos = s.find_last_of(" \t");
    return pos == std::string_view::npos ? s : s.substr(pos + 1);
}

std::string_view firstToken(std::string_view s) {
    s = trim(s);
    const auto pos = s.find_first_of(" \t");
    return pos == std::string_view::npos ? s : s.substr(0, pos);
}

std::string_view firstTokenStartingWith(std::string_view s, char prefix) {
    std::size_t i = 0;
    while (i < s.size()) {
        while (i < s.size() && (s[i] == ' ' || s[i] == '\t' || s[i] == ',')) {
            ++i;
        }
        if (i >= s.size()) {
            break;
        }
        if (s[i] == '(' || s[i] == '[' || s[i] == ')' || s[i] == ']' ||
            s[i] == '{' || s[i] == '}') {
            ++i; // 跳过括号类分隔符，避免死循环
            continue;
        }
        const std::size_t start = i;
        while (i < s.size() && s[i] != ' ' && s[i] != '\t' && s[i] != ',' &&
               s[i] != '(' && s[i] != '[') {
            ++i;
        }
        const std::string_view tok = s.substr(start, i - start);
        if (!tok.empty() && tok.front() == prefix) {
            return tok;
        }
    }
    return {};
}

Arg makeArg(std::string_view v) {
    Arg a;
    if (!v.empty() && v.front() == '%') {
        a.kind = Arg::Kind::Reg;
    } else if (!v.empty() && v.front() == '@') {
        a.kind = Arg::Kind::Sym;
    } else {
        a.kind = Arg::Kind::Imm;
    }
    a.value = std::string(v);
    return a;
}

Arg symArg(std::string_view v) {
    Arg a;
    a.kind = Arg::Kind::Sym;
    a.value = std::string(v);
    return a;
}

bool isClauseKeyword(std::string_view t) {
    if (t == "to" || t == "catch" || t == "cleanup" || t == "unwind" ||
        t == "filter") {
        return true;
    }
    // switch case 续行的类型 token（i8/i16/i32/i64 等）
    return t.size() >= 2 && t[0] == 'i' && t[1] >= '0' && t[1] <= '9';
}

}  // namespace

std::string_view LlvmIrParser::name() const {
    return "llvm-ir";
}

std::string_view LlvmIrParser::commentPrefix() const {
    return ";";
}

bool LlvmIrParser::detect(std::string_view fileHead) const {
    return fileHead.find("target datalayout") != std::string_view::npos ||
           fileHead.find("target triple") != std::string_view::npos ||
           fileHead.find("define ") != std::string_view::npos;
}

std::optional<Explanation> LlvmIrParser::explain(std::string_view line) {
    const auto scanned = scanner_.scan(line);
    const std::string_view code = trim(scanned.code);
    if (code.empty() || code.back() == ':') {
        return std::nullopt; // 空行 / 块结束 / 基本块标签
    }

    Explanation e;
    if (code.rfind("define ", 0) == 0) {
        e.id = "llvm.define";
        return e;
    }
    if (code.rfind("declare ", 0) == 0) {
        e.id = "llvm.declare";
        return e;
    }
    if (code.rfind("source_filename", 0) == 0) {
        e.id = "llvm.directive.source_filename";
        return e;
    }
    if (code.rfind("target datalayout", 0) == 0) {
        e.id = "llvm.directive.datalayout";
        return e;
    }
    if (code.rfind("target triple", 0) == 0) {
        e.id = "llvm.directive.triple";
        return e;
    }
    if (code.rfind("attributes ", 0) == 0) {
        e.id = "llvm.directive.attributes";
        return e;
    }
    if (code.front() == '!') {
        e.id = "llvm.directive.metadata";
        return e;
    }
    if (code.front() == '@') {
        if (code.find("constant") != std::string_view::npos) {
            e.id = "llvm.constant";
            return e;
        }
        if (code.find("global") != std::string_view::npos ||
            code.find(" = ") != std::string_view::npos) {
            e.id = "llvm.global";
            return e;
        }
        return std::nullopt;
    }
    if (code.front() == '$') {
        e.id = "llvm.directive.comdat";
        return e;
    }
    if (code == "}" || code == "]") {
        e.id = "llvm.clause";
        Arg a;
        a.kind = Arg::Kind::Text;
        a.value = std::string(code);
        e.args.emplace_back("name", std::move(a));
        return e;
    }

    std::string_view dst;
    std::string_view rest = code;
    if (code.front() == '%') {
        const auto eq = code.find(" = ");
        if (eq == std::string_view::npos) {
            return std::nullopt;
        }
        dst = code.substr(0, eq);
        rest = trim(code.substr(eq + 3));
    }

    const std::size_t sp = rest.find_first_of(" \t");
    std::string_view mnemonic = rest.substr(0, sp);
    std::string_view region =
        sp == std::string_view::npos ? std::string_view{} : trim(rest.substr(sp + 1));

    // 处理 tail call / notail call 等调用修饰
    if ((mnemonic == "tail" || mnemonic == "notail" || mnemonic == "musttail" ||
         mnemonic == "fast" || mnemonic == "convergent" || mnemonic == "cold") &&
        region.rfind("call", 0) == 0) {
        mnemonic = "call";
        region = trim(region.substr(4));
    }

    if (mnemonic == "type") {
        e.id = "llvm.directive.type";
        return e;
    }
    if (isClauseKeyword(mnemonic)) {
        Explanation clause;
        clause.id = "llvm.clause";
        Arg a;
        a.kind = Arg::Kind::Text;
        a.value = std::string(mnemonic);
        clause.args.emplace_back("name", std::move(a));
        return clause;
    }

    const InstructionSpec* spec = findInstruction(mnemonic);
    if (spec == nullptr) {
        return std::nullopt;
    }

    auto pieces = splitTopLevel(region, ',');
    std::vector<std::string_view> vals;
    for (const auto p : pieces) {
        const auto t = trim(p);
        if (!t.empty()) {
            vals.push_back(lastToken(t));
        }
    }

    e.id = std::string(spec->semanticId);
    const std::string_view id = spec->semanticId;

    if (id == "llvm.br") {
        if (vals.size() >= 3) {
            e.id = "llvm.brcond";
            e.args = {{"cond", makeArg(vals[0])},
                      {"then", symArg(vals[1])},
                      {"else", symArg(vals[2])}};
        } else {
            e.args = {{"target", symArg(firstTokenStartingWith(region, '%'))}};
        }
        return e;
    }
    if (id == "llvm.ret") {
        std::string_view v = firstTokenStartingWith(region, '%');
        if (v.empty()) {
            v = lastToken(region);
        }
        if (v != "void") {
            e.args = {{"value", makeArg(v)}};
        }
        return e;
    }
    if (id == "llvm.call" || id == "llvm.invoke") {
        const std::string_view target = firstTokenStartingWith(region, '@');
        if (!dst.empty()) {
            e.args = {{"dst", makeArg(dst)}, {"target", symArg(target)}};
        } else {
            e.args = {{"target", symArg(target)}};
        }
        return e;
    }

    const auto roles = splitCsv(spec->roles);
    if (roles.size() == 3 && roles[0] == "dst" && roles[1] == "a") {
        e.args = {{"dst", makeArg(dst)},
                  {"a", makeArg(vals[vals.size() - 2])},
                  {"b", makeArg(vals[vals.size() - 1])}};
    } else if (roles.size() == 2 && roles[0] == "dst" && roles[1] == "src") {
        std::string_view src = firstTokenStartingWith(region, '%');
        if (src.empty() && !vals.empty()) {
            src = vals.back();
        }
        e.args = {{"dst", makeArg(dst)}, {"src", makeArg(src)}};
    } else if (roles.size() == 2 && roles[0] == "dst" && roles[1] == "type") {
        e.args = {{"dst", makeArg(dst)}, {"type", symArg(firstToken(region))}};
    } else if (roles.size() == 2 && roles[0] == "value") {
        e.args = {{"value", makeArg(vals[0])}, {"ptr", makeArg(vals[1])}};
    } else if (roles.size() == 1 && roles[0] == "dst") {
        e.args = {{"dst", makeArg(dst)}};
    } else if (roles.size() == 1 && roles[0] == "cond") {
        e.args = {{"cond", makeArg(firstTokenStartingWith(region, '%'))}};
    } else if (roles.size() == 1 && roles[0] == "target") {
        e.args = {{"target", symArg(firstTokenStartingWith(region, '%'))}};
    }
    return e;
}

void registerLlvmIrDialect(Registry& registry) {
    registry.registerDialect("llvm-ir",
                             [] { return std::make_unique<LlvmIrParser>(); });
}

}  // namespace asm_explain::llvmir
