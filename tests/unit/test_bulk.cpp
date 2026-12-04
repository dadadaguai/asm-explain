#include "check.h"
#include "asm_explain/chinese_language.h"
#include "asm_explain/pipeline.h"
#include "asm_explain/registry.h"
#include "asm_explain/x86/att_parser.h"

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
    asm_explain::x86::registerAttDialect(reg);
    asm_explain::registerChineseLanguage(reg);

    auto dialect = reg.createDialect("att");
    auto language = reg.createLanguage("chinese");
    CHECK(dialect != nullptr);
    CHECK(language != nullptr);

    std::size_t files = 0;
    for (const auto& entry : fs::directory_iterator(dir)) {
        if (entry.path().extension() != ".s") {
            continue;
        }
        ++files;

        const std::string input = readFile(entry.path().string());
        asm_explain::PipelineStats stats;
        const std::string out =
            asm_explain::annotateText(input, *dialect, *language, 40, false, stats);

        // 未收录指令必须为 0
        CHECK_EQ(stats.unknown, 0u);

        // 性质：去掉追加注释后与原文件逐字节一致（每行前缀一致）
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
