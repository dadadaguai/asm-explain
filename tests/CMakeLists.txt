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

add_test(NAME check_self COMMAND test_check)
add_test(NAME line_scanner COMMAND test_line_scanner)
add_test(NAME annotator COMMAND test_annotator)
add_test(NAME registry COMMAND test_registry)
add_test(NAME att_operand COMMAND test_att_operand)
add_test(NAME att_parser COMMAND test_att_parser)
add_test(NAME language COMMAND test_language)
