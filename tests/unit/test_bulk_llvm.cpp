#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/llvmir/parser.h"
#include "asm_explain/pipeline.h"
#include "asm_explain/registry.h"

#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>

namespace fs = std::filesystem;

static std::string readFile(const std::string& path) {
    std::ifstream f(path, std::ios::binary);
    std::ostringstream ss;
    ss << f.rdbuf();
    return ss.str();
}

int main(int argc, char** argv) {
    CHECK(argc == 2);
    const fs::path dir = argv[1];

    asm_explain::Registry reg;
    asm_explain::llvmir::registerLlvmIrDialect(reg);
    asm_explain::registerChineseLanguage(reg);

    auto dialect = reg.createDialect("llvm-ir");
    auto language = reg.createLanguage("chinese");
    CHECK(dialect != nullptr);
    CHECK(language != nullptr);

    std::size_t files = 0;
    for (const auto& entry : fs::directory_iterator(dir)) {
        if (entry.path().extension() != ".ll") {
            continue;
        }
        ++files;
        const std::string input = readFile(entry.path().string());
        asm_explain::PipelineStats stats;
        const std::string out =
            asm_explain::annotateText(input, *dialect, *language, 60, false, stats);
        CHECK_EQ(stats.unknown, 0u);

        std::istringstream in(input);
        std::istringstream annotated(out);
        std::string inputLine;
        std::string outputLine;
        while (std::getline(in, inputLine)) {
            CHECK(std::getline(annotated, outputLine));
            CHECK(outputLine.compare(0, inputLine.size(), inputLine) == 0);
        }
        CHECK(!std::getline(annotated, outputLine));
    }
    CHECK(files >= 100);
    return 0;
}
