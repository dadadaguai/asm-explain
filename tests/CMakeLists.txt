add_executable(test_check unit/test_check.cpp)
target_include_directories(test_check PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(test_line_scanner unit/test_line_scanner.cpp)
target_include_directories(test_line_scanner PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_line_scanner PRIVATE asm_explain_core)

add_executable(test_annotator unit/test_annotator.cpp)
target_include_directories(test_annotator PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_annotator PRIVATE asm_explain_core)

add_executable(test_registry unit/test_registry.cpp)
target_include_directories(test_registry PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_registry PRIVATE asm_explain_core)

add_executable(test_att_operand unit/test_att_operand.cpp)
target_include_directories(test_att_operand PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_att_operand PRIVATE asm_explain_core)

add_executable(test_att_parser unit/test_att_parser.cpp)
target_include_directories(test_att_parser PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_att_parser PRIVATE asm_explain_core)

add_executable(test_language unit/test_language.cpp)
target_include_directories(test_language PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_language PRIVATE asm_explain_core)

add_executable(test_cli unit/test_cli.cpp)
target_include_directories(test_cli PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_cli PRIVATE asm_explain_core)

add_executable(test_pipeline unit/test_pipeline.cpp)
target_include_directories(test_pipeline PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_pipeline PRIVATE asm_explain_core)

add_executable(test_properties unit/test_properties.cpp)
target_include_directories(test_properties PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(test_ptx unit/test_ptx.cpp)
target_include_directories(test_ptx PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_ptx PRIVATE asm_explain_core)

add_executable(test_intel unit/test_intel.cpp)
target_include_directories(test_intel PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_intel PRIVATE asm_explain_core)

add_executable(test_english unit/test_english.cpp)
target_include_directories(test_english PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_english PRIVATE asm_explain_core)

add_executable(test_auto unit/test_auto.cpp)
target_include_directories(test_auto PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_auto PRIVATE asm_explain_core)

add_executable(test_bulk unit/test_bulk.cpp)
target_include_directories(test_bulk PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_bulk PRIVATE asm_explain_core)

add_executable(test_llvmir unit/test_llvmir.cpp)
target_include_directories(test_llvmir PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_llvmir PRIVATE asm_explain_core)

add_executable(test_bulk_llvm unit/test_bulk_llvm.cpp)
target_include_directories(test_bulk_llvm PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_bulk_llvm PRIVATE asm_explain_core)

add_executable(test_line_range unit/test_line_range.cpp)
target_include_directories(test_line_range PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_line_range PRIVATE asm_explain_core)

add_executable(test_hip unit/test_hip.cpp)
target_include_directories(test_hip PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_hip PRIVATE asm_explain_core)

add_executable(test_bulk_hip unit/test_bulk_hip.cpp)
target_include_directories(test_bulk_hip PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(test_bulk_hip PRIVATE asm_explain_core)

# GCC 8 的 std::filesystem 在单独的 libstdc++fs 中，需显式链接。
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU" AND
   CMAKE_CXX_COMPILER_VERSION VERSION_LESS 9.0)
    target_link_libraries(test_bulk PRIVATE stdc++fs)
    target_link_libraries(test_bulk_llvm PRIVATE stdc++fs)
    target_link_libraries(test_bulk_hip PRIVATE stdc++fs)
endif()

add_test(NAME check_self COMMAND test_check)
add_test(NAME line_scanner COMMAND test_line_scanner)
add_test(NAME annotator COMMAND test_annotator)
add_test(NAME registry COMMAND test_registry)
add_test(NAME att_operand COMMAND test_att_operand)
add_test(NAME att_parser COMMAND test_att_parser)
add_test(NAME language COMMAND test_language)
add_test(NAME cli COMMAND test_cli)
add_test(NAME pipeline COMMAND test_pipeline)
add_test(NAME ptx COMMAND test_ptx)
add_test(NAME intel COMMAND test_intel)
add_test(NAME english COMMAND test_english)
add_test(NAME auto_detect COMMAND test_auto)
add_test(NAME bulk COMMAND test_bulk ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/bulk)
add_test(NAME llvmir COMMAND test_llvmir)
add_test(NAME bulk_llvm COMMAND test_bulk_llvm ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/bulk-llvm)
add_test(NAME line_range COMMAND test_line_range)
add_test(NAME hip COMMAND test_hip)
add_test(NAME bulk_hip COMMAND test_bulk_hip ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/bulk-hip)

# llvm-as 位码一致性（注释不改变语义）
add_test(NAME llvm_as_annotate
         COMMAND $<TARGET_FILE:asm-explain> -t llvm-ir -l chinese
                 ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/bulk-llvm/g_arith_int.ll
                 ${CMAKE_CURRENT_BINARY_DIR}/g_arith_int.annotated.ll)
add_test(NAME llvm_as_orig
         COMMAND llvm-as ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/bulk-llvm/g_arith_int.ll
                 -o ${CMAKE_CURRENT_BINARY_DIR}/g_arith_int.orig.bc)
add_test(NAME llvm_as_annotated
         COMMAND llvm-as ${CMAKE_CURRENT_BINARY_DIR}/g_arith_int.annotated.ll
                 -o ${CMAKE_CURRENT_BINARY_DIR}/g_arith_int.annotated.bc)
add_test(NAME llvm_as_cmp
         COMMAND ${CMAKE_COMMAND} -E compare_files
                 ${CMAKE_CURRENT_BINARY_DIR}/g_arith_int.orig.bc
                 ${CMAKE_CURRENT_BINARY_DIR}/g_arith_int.annotated.bc)
set_tests_properties(llvm_as_annotated PROPERTIES DEPENDS llvm_as_annotate)
set_tests_properties(llvm_as_cmp PROPERTIES DEPENDS "llvm_as_orig;llvm_as_annotated")

# CLI 集成测试（运行真实可执行文件）
add_test(NAME cli_help COMMAND $<TARGET_FILE:asm-explain> --help)
set_tests_properties(cli_help PROPERTIES PASS_REGULAR_EXPRESSION "asm-explain")

add_test(NAME cli_version COMMAND $<TARGET_FILE:asm-explain> --version)
set_tests_properties(cli_version PROPERTIES PASS_REGULAR_EXPRESSION "0\\.1\\.0")

add_test(NAME cli_list_types COMMAND $<TARGET_FILE:asm-explain> --list-types)
set_tests_properties(cli_list_types PROPERTIES PASS_REGULAR_EXPRESSION "att")

add_test(NAME cli_list_langs COMMAND $<TARGET_FILE:asm-explain> --list-langs)
set_tests_properties(cli_list_langs PROPERTIES PASS_REGULAR_EXPRESSION "chinese")

add_test(NAME cli_bad_option COMMAND $<TARGET_FILE:asm-explain> --nope)
set_tests_properties(cli_bad_option PROPERTIES WILL_FAIL TRUE)

add_test(NAME cli_missing_args COMMAND $<TARGET_FILE:asm-explain> onlyone.s)
set_tests_properties(cli_missing_args PROPERTIES WILL_FAIL TRUE)

add_test(NAME cli_bad_lang COMMAND $<TARGET_FILE:asm-explain> -l klingon a.s b.s)
set_tests_properties(cli_bad_lang PROPERTIES WILL_FAIL TRUE)

# 标准输出 "-" 的回归测试（之前被误判为未知选项）
add_test(NAME cli_stdout_dash
         COMMAND $<TARGET_FILE:asm-explain> -t att -l chinese
                 ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/simple.s -)
set_tests_properties(cli_stdout_dash PROPERTIES PASS_REGULAR_EXPRESSION "寄存器|MOV")

# --type auto 集成测试
add_test(NAME auto_run_simple
         COMMAND $<TARGET_FILE:asm-explain> -t auto -l chinese
                 ${CMAKE_CURRENT_SOURCE_DIR}/fixtures/simple.s
                 ${CMAKE_CURRENT_BINARY_DIR}/golden_out/auto.s)
add_test(NAME auto_cmp_simple
         COMMAND ${CMAKE_COMMAND} -E compare_files
                 ${CMAKE_CURRENT_SOURCE_DIR}/golden/simple.chinese.s
                 ${CMAKE_CURRENT_BINARY_DIR}/golden_out/auto.s)
set_tests_properties(auto_cmp_simple PROPERTIES DEPENDS auto_run_simple)

# 黄金文件测试：用真实 gcc -O0 生成的 .s 作为 fixtures
set(GOLDEN_CASES simple control float)
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/golden_out")

foreach(case IN LISTS GOLDEN_CASES)
    set(fixture "${CMAKE_CURRENT_SOURCE_DIR}/fixtures/${case}.s")
    set(golden "${CMAKE_CURRENT_SOURCE_DIR}/golden/${case}.chinese.s")
    set(out "${CMAKE_CURRENT_BINARY_DIR}/golden_out/${case}.chinese.s")

    add_test(NAME golden_run_${case}
             COMMAND $<TARGET_FILE:asm-explain> -t att -l chinese ${fixture} ${out})
    add_test(NAME golden_cmp_${case}
             COMMAND ${CMAKE_COMMAND} -E compare_files ${golden} ${out})
    set_tests_properties(golden_cmp_${case} PROPERTIES DEPENDS golden_run_${case})

    add_test(NAME property_${case}
             COMMAND test_properties ${fixture} ${golden})
endforeach()
