#include "check.h"

#include <fstream>
#include <sstream>
#include <string>

static std::string readFile(const std::string& path) {
    std::ifstream f(path, std::ios::binary);
    std::ostringstream ss;
    ss << f.rdbuf();
    return ss.str();
}

int main(int argc, char** argv) {
    if (argc != 3) {
        return 1;
    }
    const std::string fixture = readFile(argv[1]);
    const std::string annotated = readFile(argv[2]);

    std::istringstream fs(fixture);
    std::istringstream as(annotated);
    std::string fixtureLine;
    std::string annotatedLine;

    while (std::getline(fs, fixtureLine)) {
        CHECK(std::getline(as, annotatedLine));
        CHECK(annotatedLine.compare(0, fixtureLine.size(), fixtureLine) == 0);
    }
    CHECK(!std::getline(as, annotatedLine));
    return 0;
}
