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

add_test(NAME check_self COMMAND test_check)
add_test(NAME line_scanner COMMAND test_line_scanner)
add_test(NAME annotator COMMAND test_annotator)
add_test(NAME registry COMMAND test_registry)
add_test(NAME att_operand COMMAND test_att_operand)
add_test(NAME att_parser COMMAND test_att_parser)
add_test(NAME language COMMAND test_language)
add_test(NAME cli COMMAND test_cli)
add_test(NAME pipeline COMMAND test_pipeline)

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
