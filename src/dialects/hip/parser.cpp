#include "asm_explain/hip/parser.h"

#include "asm_explain/hip/instruction.h"
#include "asm_explain/registry.h"

#include <memory>
#include <string>

namespace asm_explain::hip {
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

}  // namespace

std::string_view HipParser::name() const {
    return "hip";
}

std::string_view HipParser::commentPrefix() const {
    return ";";
}

bool HipParser::detect(std::string_view fileHead) const {
    return fileHead.find(".amdgcn_target") != std::string_view::npos ||
           fileHead.find(".amdhsa_code_object_version") != std::string_view::npos ||
           fileHead.find(".amdgpu_metadata") != std::string_view::npos ||
           fileHead.find("s_endpgm") != std::string_view::npos;
}

std::optional<Explanation> HipParser::explain(std::string_view line) {
    const auto scanned = scanner_.scan(line);
    const std::string_view code = trim(scanned.code);
    if (code.empty() || code.back() == ':') {
        return std::nullopt; // 空行 / 标签
    }

    // 伪指令与元数据
    if (code.front() == '.' || code == "---" || code.front() == '-') {
        Explanation e;
        e.id = "hip.directive";
        Arg a;
        a.kind = Arg::Kind::Text;
        a.value = std::string(code.substr(0, code.find_first_of(" \t")));
        e.args.emplace_back("name", std::move(a));
        return e;
    }

    const std::size_t sep = code.find_first_of(" \t");
    const std::string_view mnemonic = code.substr(0, sep);
    if (!mnemonic.empty() && mnemonic.back() == ':') {
        Explanation e;
        e.id = "hip.directive";
        Arg a;
        a.kind = Arg::Kind::Text;
        a.value = std::string(mnemonic.substr(0, mnemonic.size() - 1));
        e.args.emplace_back("name", std::move(a));
        return e;
    }
    const std::string_view base = stripEncoding(mnemonic);
    const std::string_view id = instructionSemanticId(base);
    if (id.empty()) {
        return std::nullopt;
    }

    Explanation e;
    e.id = std::string(id);
    return e;
}

void registerHipDialect(Registry& registry) {
    registry.registerDialect("hip", [] { return std::make_unique<HipParser>(); });
}

}  // namespace asm_explain::hip
