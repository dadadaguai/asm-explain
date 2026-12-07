#include "asm_explain/annotator.h"

#include "asm_explain/line_scanner.h"

#include <string>
#include <string_view>

namespace asm_explain {

namespace {

// 追加的解释注释以该标记开头，用于幂等识别（重复运行会替换而非叠加）。
constexpr std::string_view kMarker = "asm-explain:";

std::size_t displayWidth(std::string_view s) {
    std::size_t width = 0;
    for (const char c : s) {
        if (c == '\t') {
            width = (width / 8 + 1) * 8;
        } else {
            ++width;
        }
    }
    return width;
}

std::string_view trim(std::string_view s) {
    while (!s.empty() && (s.front() == ' ' || s.front() == '\t')) {
        s.remove_prefix(1);
    }
    while (!s.empty() && (s.back() == ' ' || s.back() == '\t')) {
        s.remove_suffix(1);
    }
    return s;
}

// 剥掉上一次追加的解释，返回「原始行」（可能仍带用户自己的注释）。
std::string stripPreviousAnnotation(std::string_view line,
                                    std::string_view commentPrefix) {
    const auto markerPos = line.find(kMarker);
    if (markerPos == std::string_view::npos) {
        return std::string(line);
    }

    LineScanner scanner(commentPrefix);
    const auto scanned = scanner.scan(line);
    if (scanned.commentPos >= line.size() || markerPos < scanned.commentPos) {
        return std::string(line);
    }

    // marker 之前、注释起始之后的内容：若只有注释前缀本身，说明整个注释都是我们加的。
    const std::string_view between =
        trim(line.substr(scanned.commentPos, markerPos - scanned.commentPos));
    if (between == commentPrefix) {
        // 只保留代码部分（去掉我们之前追加的对齐空格）。
        return std::string(trim(scanned.code));
    }

    // 有用户注释：保留用户注释，去掉 marker 及其后的解释。
    std::size_t stripFrom = markerPos;
    while (stripFrom > 0 &&
           (line[stripFrom - 1] == ' ' || line[stripFrom - 1] == '\t')) {
        --stripFrom;
    }
    return std::string(line.substr(0, stripFrom));
}

}  // namespace

Annotator::Annotator(std::size_t column) : column_(column) {}

std::string Annotator::annotate(std::string_view line,
                                std::string_view commentPrefix,
                                std::string_view explanation,
                                bool includeMarker) const {
    const std::string base = stripPreviousAnnotation(line, commentPrefix);

    LineScanner scanner(commentPrefix);
    const auto scanned = scanner.scan(base);

    std::string out(base);
    if (scanned.commentPos < base.size()) {
        // R5：行尾已有注释，保留原注释并在其后追加。
        out += "  ";
        if (includeMarker) {
            out += kMarker;
            out += ' ';
        }
        out += explanation;
        return out;
    }

    const std::size_t width = displayWidth(scanned.code);
    if (width < column_) {
        out.append(column_ - width, ' ');
    } else {
        out += "  ";
    }
    out += commentPrefix;
    out += ' ';
    if (includeMarker) {
        out += kMarker;
        out += ' ';
    }
    out += explanation;
    return out;
}

}  // namespace asm_explain
