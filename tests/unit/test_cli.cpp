#include "check.h"
#include "asm_explain/cli.h"

#include <string>
#include <vector>

using asm_explain::CliStatus;
using asm_explain::parseCli;

static asm_explain::CliResult run(std::vector<std::string> args) {
    std::vector<char*> argv;
    for (auto& s : args) {
        argv.push_back(s.data());
    }
    return parseCli(static_cast<int>(argv.size()), argv.data());
}

int main() {
    {
        auto r = run({"asm-explain", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Ok);
        CHECK(r.options.has_value());
        CHECK_EQ(r.options->type, std::string("att"));
        CHECK_EQ(r.options->lang, std::string("chinese"));
        CHECK_EQ(r.options->source, std::string("a.s"));
        CHECK_EQ(r.options->target, std::string("b.s"));
    }
    {
        auto r = run({"asm-explain", "-t", "att", "-l", "debug", "--column",
                      "50", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Ok);
        CHECK_EQ(r.options->column, 50u);
        CHECK_EQ(r.options->lang, std::string("debug"));
    }
    {
        auto r = run({"asm-explain", "--type=att", "--lang=chinese", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Ok);
        CHECK_EQ(r.options->type, std::string("att"));
    }
    {
        auto r = run({"asm-explain", "a.s"});
        CHECK(r.status == CliStatus::Error);
    }
    {
        auto r = run({"asm-explain", "--nope"});
        CHECK(r.status == CliStatus::Error);
    }

    CHECK(run({"asm-explain", "--help"}).status == CliStatus::Help);
    CHECK(run({"asm-explain", "-help"}).status == CliStatus::Help);
    CHECK(run({"asm-explain", "--version"}).status == CliStatus::Version);
    CHECK(run({"asm-explain", "-version"}).status == CliStatus::Version);

    {
        auto r = run({"asm-explain", "--list-langs"});
        CHECK(r.status == CliStatus::Ok);
        CHECK(r.options->listLangs == true);
    }
    {
        auto r = run({"asm-explain", "--no-directives", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Ok);
        CHECK(r.options->noDirectives == true);
    }
    {
        auto r = run({"asm-explain", "--begin", "30", "--offset", "20", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Ok);
        CHECK(r.options->begin.has_value());
        CHECK_EQ(*r.options->begin, 30);
        CHECK_EQ(*r.options->offset, 20);
    }
    {
        auto r = run({"asm-explain", "--begin", "abc", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Error);
    }
    {
        auto r = run({"asm-explain", "--offset", "-5", "a.s", "b.s"});
        CHECK(r.status == CliStatus::Ok);
        CHECK_EQ(*r.options->offset, -5);
    }

    return 0;
}
