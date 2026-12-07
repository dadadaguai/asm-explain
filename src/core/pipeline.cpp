#include "asm_explain/pipeline.h"

#include "asm_explain/annotator.h"
#include "asm_explain/line_scanner.h"

namespace asm_explain {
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

// 约定：伪指令/结构行的语义 ID 含 ".directive"；
// LLVM 的顶层声明与子句另列。
bool isDirectiveId(std::string_view id) {
    if (id.find(".directive") != std::string_view::npos) {
        return true;
    }
    return id == "llvm.define" || id == "llvm.declare" || id == "llvm.global" ||
           id == "llvm.constant" || id == "llvm.clause";
}

}  // namespace

std::string annotateText(std::string_view input,
                         IDialect& dialect,
                         ILanguage& language,
                         std::size_t column,
                         bool noDirectives,
                         PipelineStats& stats,
                         const LineRange& range) {
    Annotator annotator(column);
    const std::string prefix(dialect.commentPrefix());
    LineScanner scanner(prefix);

    std::string out;
    std::size_t pos = 0;
    while (pos < input.size()) {
        const std::size_t nl = input.find('\n', pos);
        const bool hasNewline = nl != std::string_view::npos;
        std::string_view body = hasNewline ? input.substr(pos, nl - pos)
                                           : input.substr(pos);

        bool crlf = false;
        if (!body.empty() && body.back() == '\r') {
            crlf = true;
            body.remove_suffix(1);
        }

        ++stats.totalLines;
        std::string processed;
        if (range.enabled &&
            (stats.totalLines < range.start || stats.totalLines > range.end)) {
            processed = std::string(body); // 范围外原样输出
        } else if (auto explanation = dialect.explain(body)) {
            if (noDirectives && isDirectiveId(explanation->id)) {
                processed = std::string(body); // 伪指令原样输出
            } else {
                const bool firstAnnotation = stats.explained == 0;
                processed = annotator.annotate(body, prefix,
                                               language.render(*explanation),
                                               firstAnnotation);
                ++stats.explained;
            }
        } else {
            const auto scanned = scanner.scan(body);
            const std::string_view code = trim(scanned.code);
            if (!code.empty() && code.back() != ':' && code.front() != '.') {
                // R7：未收录指令。
                const std::string_view mnemonic =
                    code.substr(0, code.find_first_of(" \t"));
                processed = annotator.annotate(
                    body, prefix, "(未收录: " + std::string(mnemonic) + ")");
                ++stats.unknown;
            } else {
                processed = std::string(body); // 空行 / 标签 / 注释原样输出
            }
        }

        out += processed;
        if (hasNewline) {
            out += crlf ? "\r\n" : "\n";
            pos = nl + 1;
        } else {
            pos = input.size();
        }
    }
    return out;
}

}  // namespace asm_explain
