cmake_minimum_required(VERSION 3.16)
project(asm-explain VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(MSVC)
    add_compile_options(/W4)
else()
    add_compile_options(-Wall -Wextra)
endif()

add_library(asm_explain_core STATIC
    src/dialects/x86/att_parser.cpp
    src/dialects/x86/att_operand.cpp
    src/dialects/x86/instruction_table.cpp
    src/core/annotator.cpp
    src/core/debug_language.cpp
    src/core/line_scanner.cpp
    src/core/registry.cpp
)
target_include_directories(asm_explain_core PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)

add_executable(asm-explain src/main.cpp)
target_link_libraries(asm-explain PRIVATE asm_explain_core)

include(CTest)
if(BUILD_TESTING)
    add_subdirectory(tests)
endif()
