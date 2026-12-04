#include "asm_explain/cli.h"

#include <cstdlib>
#include <string_view>
#include <vector>

namespace asm_explain {
namespace {

bool isNumber(std::string_view s) {
    if (s.empty()) {
        return false;
    }
    for (const char c : s) {
        if (c < '0' || c > '9') {
            return false;
        }
    }
    return true;
}

bool parseInteger(std::string_view s, int& out) {
    if (s.empty()) {
        return false;
    }
    const std::string tmp(s);
    char* end = nullptr;
    const long value = std::strtol(tmp.c_str(), &end, 10);
    if (end == tmp.c_str() || *end != '\0') {
        return false;
    }
    out = static_cast<int>(value);
    return true;
}

// 支持 "--opt value" 与 "--opt=value"。
bool takeValue(int& i, int argc, char** argv, const std::string& arg,
               std::string& out) {
    const auto eq = arg.find('=');
    if (eq != std::string::npos) {
        out = arg.substr(eq + 1);
        return !out.empty();
    }
    if (i + 1 >= argc) {
        return false;
    }
    out = argv[++i];
    return true;
}

}  // namespace

CliResult parseCli(int argc, char** argv) {
    CliOptions opt;
    std::vector<std::string> positional;

    for (int i = 1; i < argc; ++i) {
        const std::string arg = argv[i];
        if (arg == "-h" || arg == "--help" || arg == "-help") {
            return {CliStatus::Help, std::nullopt, {}};
        }
        if (arg == "--version" || arg == "-version") {
            return {CliStatus::Version, std::nullopt, {}};
        }
        if (arg == "-v") {
            opt.verbose = true;
        } else if (arg == "--no-directives") {
            opt.noDirectives = true;
        } else if (arg == "--begin") {
            std::string value;
            if (!takeValue(i, argc, argv, arg, value)) {
                return {CliStatus::Error, std::nullopt, "缺少 --begin 的值"};
            }
            int v = 0;
            if (!parseInteger(value, v)) {
                return {CliStatus::Error, std::nullopt, "--begin 需要整数"};
            }
            opt.begin = v;
        } else if (arg == "--offset") {
            std::string value;
            if (!takeValue(i, argc, argv, arg, value)) {
                return {CliStatus::Error, std::nullopt, "缺少 --offset 的值"};
            }
            int v = 0;
            if (!parseInteger(value, v)) {
                return {CliStatus::Error, std::nullopt, "--offset 需要整数"};
            }
            opt.offset = v;
        } else if (arg == "--list-types") {
            opt.listTypes = true;
        } else if (arg == "--list-langs") {
            opt.listLangs = true;
        } else if (arg == "-t" || arg == "--type") {
            std::string value;
            if (!takeValue(i, argc, argv, arg, value)) {
                return {CliStatus::Error, std::nullopt, "缺少 --type 的值"};
            }
            opt.type = value;
        } else if (arg.rfind("--type=", 0) == 0) {
            opt.type = arg.substr(7);
        } else if (arg == "-l" || arg == "--lang") {
            std::string value;
            if (!takeValue(i, argc, argv, arg, value)) {
                return {CliStatus::Error, std::nullopt, "缺少 --lang 的值"};
            }
            opt.lang = value;
        } else if (arg.rfind("--lang=", 0) == 0) {
            opt.lang = arg.substr(7);
        } else if (arg == "--column") {
            std::string value;
            if (!takeValue(i, argc, argv, arg, value) || !isNumber(value)) {
                return {CliStatus::Error, std::nullopt, "--column 需要正整数"};
            }
            opt.column = static_cast<std::size_t>(std::strtoul(value.c_str(), nullptr, 10));
        } else if (arg.rfind("--column=", 0) == 0) {
            const std::string value = arg.substr(9);
            if (!isNumber(value)) {
                return {CliStatus::Error, std::nullopt, "--column 需要正整数"};
            }
            opt.column = static_cast<std::size_t>(std::strtoul(value.c_str(), nullptr, 10));
        } else if (arg == "-") {
            positional.push_back(arg);
        } else if (!arg.empty() && arg[0] == '-') {
            return {CliStatus::Error, std::nullopt, "未知选项: " + arg};
        } else {
            positional.push_back(arg);
        }
    }

    if (opt.listTypes || opt.listLangs) {
        return {CliStatus::Ok, opt, {}};
    }

    if (positional.size() != 2) {
        return {CliStatus::Error, std::nullopt, "需要源文件与目标文件两个参数"};
    }
    opt.source = positional[0];
    opt.target = positional[1];
    return {CliStatus::Ok, opt, {}};
}

}  // namespace asm_explain
