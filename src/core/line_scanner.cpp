#include "asm_explain/line_scanner.h"

#include <algorithm>

namespace asm_explain {

LineScanner::LineScanner(std::string_view commentPrefix)
    : commentPrefix_(commentPrefix) {}

namespace {

bool isSpace(char c) {
    return c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\f' ||
           c == '\v';
}

bool isBlank(std::string_view s) {
    return std::all_of(s.begin(), s.end(), isSpace);
}

}  // namespace

LineScanner::Result LineScanner::scan(std::string_view line) const {
    Result r;
    r.code = line;
    r.commentPos = line.size();

    bool inString = false;
    char quote = '\0';

    for (std::size_t i = 0; i < line.size(); ++i) {
        const char c = line[i];

        if (inString) {
            if (c == '\\') {
                ++i; // 跳过被转义的字符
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
            continue;
        }

        if (line.compare(i, commentPrefix_.size(), commentPrefix_) == 0) {
            r.commentPos = i;
            break;
        }
    }

    if (r.commentPos < line.size()) {
        r.code = line.substr(0, r.commentPos);
        r.comment = line.substr(r.commentPos);
    }

    if (isBlank(line)) {
        r.kind = Result::Kind::Empty;
    } else if (r.commentPos < line.size()) {
        r.kind = isBlank(r.code) ? Result::Kind::CommentOnly
                                 : Result::Kind::CodeWithComment;
    } else {
        r.kind = Result::Kind::Code;
    }

    return r;
}

}  // namespace asm_explain
