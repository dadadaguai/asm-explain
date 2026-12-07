#pragma once

#include <cstddef>
#include <optional>
#include <string>

namespace asm_explain {

struct CliOptions {
    std::string type = "att";
    std::string lang = "chinese";
    std::size_t column = 40;
    bool listTypes = false;
    bool listLangs = false;
    bool verbose = false;
    bool noDirectives = false;
    std::optional<int> begin;
    std::optional<int> offset;
    std::string source;
    std::string target;
};

enum class CliStatus { Ok, Help, Version, Error };

struct CliResult {
    CliStatus status = CliStatus::Error;
    std::optional<CliOptions> options;
    std::string error;
};

CliResult parseCli(int argc, char** argv);

}  // namespace asm_explain
