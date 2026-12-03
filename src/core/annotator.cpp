#include "asm_explain/annotator.h"

#include "asm_explain/line_scanner.h"

namespace asm_explain {

namespace {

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

}  // namespace

Annotator::Annotator(std::size_t column) : column_(column) {}

std::string Annotator::annotate(std::string_view line,
                                std::string_view commentPrefix,
                                std::string_view explanation) const {
    LineScanner scanner(commentPrefix);
    const auto scanned = scanner.scan(line);

    std::string out(line);
    if (scanned.commentPos < line.size()) {
        // R5：行尾已有注释，保留原注释并在其后追加。
        out += "  | ";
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
    out += explanation;
    return out;
}

}  // namespace asm_explain
