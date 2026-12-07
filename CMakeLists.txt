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

# 嵌入中文语言数据（data/lang/chinese/*.msg -> generated/chinese_messages.h）
set(ASMEXPLAIN_CHINESE_MSG_FILES
    data/lang/chinese/hip.msg
    data/lang/chinese/llvmir.msg
    data/lang/chinese/operand.msg
    data/lang/chinese/ptx.msg
    data/lang/chinese/x86.msg
)
set(ASMEXPLAIN_CHINESE_MESSAGES "")
foreach(_msg_file IN LISTS ASMEXPLAIN_CHINESE_MSG_FILES)
    file(READ "${CMAKE_CURRENT_SOURCE_DIR}/${_msg_file}" _msg_content)
    string(APPEND ASMEXPLAIN_CHINESE_MESSAGES "${_msg_content}")
endforeach()
configure_file(
    cmake/chinese_messages.h.in
    "${CMAKE_BINARY_DIR}/generated/chinese_messages.h"
    @ONLY
)

# 嵌入英文语言数据
set(ASMEXPLAIN_ENGLISH_MSG_FILES
    data/lang/english/hip.msg
    data/lang/english/llvmir.msg
    data/lang/english/operand.msg
    data/lang/english/ptx.msg
    data/lang/english/x86.msg
)
set(ASMEXPLAIN_ENGLISH_MESSAGES "")
foreach(_msg_file IN LISTS ASMEXPLAIN_ENGLISH_MSG_FILES)
    file(READ "${CMAKE_CURRENT_SOURCE_DIR}/${_msg_file}" _msg_content)
    string(APPEND ASMEXPLAIN_ENGLISH_MESSAGES "${_msg_content}")
endforeach()
configure_file(
    cmake/english_messages.h.in
    "${CMAKE_BINARY_DIR}/generated/english_messages.h"
    @ONLY
)

add_library(asm_explain_core STATIC
    src/dialects/hip/instruction_table.cpp
    src/dialects/hip/parser.cpp
    src/dialects/x86/att_parser.cpp
    src/dialects/x86/att_operand.cpp
    src/dialects/x86/intel.cpp
    src/dialects/x86/instruction_table.cpp
    src/dialects/llvmir/instruction_table.cpp
    src/dialects/llvmir/parser.cpp
    src/dialects/ptx/instruction_table.cpp
    src/dialects/ptx/parser.cpp
    src/core/annotator.cpp
    src/core/chinese_language.cpp
    src/core/cli.cpp
    src/core/data_language.cpp
    src/core/debug_language.cpp
    src/core/english_language.cpp
    src/core/line_scanner.cpp
    src/core/pipeline.cpp
    src/core/registry.cpp
)
target_include_directories(asm_explain_core PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_include_directories(asm_explain_core PUBLIC "${CMAKE_BINARY_DIR}/generated")

add_executable(asm-explain src/main.cpp)
target_link_libraries(asm-explain PRIVATE asm_explain_core)

include(CTest)
if(BUILD_TESTING)
    add_subdirectory(tests)
endif()
