#include "asm_explain/chinese_language.h"
#include "asm_explain/cli.h"
#include "asm_explain/debug_language.h"
#include "asm_explain/english_language.h"
#include "asm_explain/hip/parser.h"
#include "asm_explain/llvmir/parser.h"
#include "asm_explain/line_range.h"
#include "asm_explain/pipeline.h"
#include "asm_explain/ptx/parser.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"
#include "asm_explain/x86/intel.h"

#include <cstdio>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>

namespace {

constexpr const char* kVersion = "0.1.0";

void printHelp() {
    std::puts(
        "用法: asm-explain [选项] <源文件> <目标文件>\n"
        "\n"
        "选项:\n"
        "  -t, --type <方言>   输入形态：att（默认）、intel、ptx、llvm-ir、hip、auto\n"
        "  -l, --lang <语言>   注释语言：chinese（默认）、english、debug\n"
        "  --column <N>        注释起始列（默认 40）\n"
        "  --no-directives     不注释伪指令（如 .text/.globl/.cfi_*）\n"
        "  --begin <N>         只注释从第 N 行开始（1-based，负值按 1）\n"
        "  --offset <M>        结束行 = 起始行 + M；负值向前偏移\n"
        "  --list-types        列出已注册的方言\n"
        "  --list-langs        列出已注册的语言\n"
        "  -v                  向 stderr 输出统计\n"
        "  -h, -help, --help   显示帮助\n"
        "  -version, --version 显示版本\n"
        "\n"
        "源文件或目标文件写 - 表示标准输入/标准输出。\n");
}

bool readAll(const std::string& path, std::string& out) {
    if (path == "-") {
        std::ostringstream ss;
        ss << std::cin.rdbuf();
        out = ss.str();
        return true;
    }
    std::ifstream f(path, std::ios::binary);
    if (!f) {
        return false;
    }
    std::ostringstream ss;
    ss << f.rdbuf();
    out = ss.str();
    return true;
}

bool writeAll(const std::string& path, const std::string& data) {
    if (path == "-") {
        std::cout.write(data.data(), static_cast<std::streamsize>(data.size()));
        return true;
    }
    std::ofstream f(path, std::ios::binary | std::ios::trunc);
    if (!f) {
        return false;
    }
    f.write(data.data(), static_cast<std::streamsize>(data.size()));
    return f.good();
}

}  // namespace

int main(int argc, char** argv) {
    const auto cli = asm_explain::parseCli(argc, argv);
    if (cli.status == asm_explain::CliStatus::Help) {
        printHelp();
        return 0;
    }
    if (cli.status == asm_explain::CliStatus::Version) {
        std::puts(kVersion);
        return 0;
    }
    if (cli.status == asm_explain::CliStatus::Error) {
        std::fprintf(stderr, "错误: %s\n", cli.error.c_str());
        return 1;
    }
    const auto& opt = *cli.options;

    asm_explain::Registry registry;
    asm_explain::x86::registerAttDialect(registry);
    asm_explain::x86::registerIntelDialect(registry);
    asm_explain::ptx::registerPtxDialect(registry);
    asm_explain::llvmir::registerLlvmIrDialect(registry);
    asm_explain::hip::registerHipDialect(registry);
    asm_explain::registerDebugLanguage(registry);
    asm_explain::registerChineseLanguage(registry);
    asm_explain::registerEnglishLanguage(registry);

    if (opt.listTypes) {
        for (const auto& name : registry.dialectNames()) {
            std::puts(name.c_str());
        }
        return 0;
    }
    if (opt.listLangs) {
        for (const auto& name : registry.languageNames()) {
            std::puts(name.c_str());
        }
        return 0;
    }

    if (opt.source != "-" && opt.source == opt.target) {
        std::fprintf(stderr, "错误: 源文件与目标文件不能相同\n");
        return 1;
    }

    std::string input;
    if (!readAll(opt.source, input)) {
        std::fprintf(stderr, "错误: 无法读取源文件: %s\n", opt.source.c_str());
        return 2;
    }

    auto dialect = registry.createDialect(opt.type);
    if (opt.type == "auto") {
        const std::string detected =
            registry.autoDetectDialectName(input.substr(0, 4096));
        if (detected.empty()) {
            std::fprintf(stderr, "错误: 无法自动识别方言\n");
            return 3;
        }
        dialect = registry.createDialect(detected);
    }
    if (!dialect) {
        std::fprintf(stderr, "错误: 未注册的方言: %s\n", opt.type.c_str());
        return 3;
    }

    auto language = registry.createLanguage(opt.lang);
    if (!language) {
        std::fprintf(stderr, "错误: 未注册的语言: %s\n", opt.lang.c_str());
        return 3;
    }

    asm_explain::PipelineStats stats;
    const asm_explain::LineRange range =
        asm_explain::computeLineRange(asm_explain::countLines(input),
                                      opt.begin, opt.offset);
    const std::string output =
        asm_explain::annotateText(input, *dialect, *language, opt.column,
                                  opt.noDirectives, stats, range);

    if (!writeAll(opt.target, output)) {
        std::fprintf(stderr, "错误: 无法写入目标文件: %s\n", opt.target.c_str());
        return 2;
    }

    if (opt.verbose) {
        std::fprintf(stderr, "总行数: %zu  已注释: %zu  未收录: %zu\n",
                     stats.totalLines, stats.explained, stats.unknown);
    }
    return 0;
}
