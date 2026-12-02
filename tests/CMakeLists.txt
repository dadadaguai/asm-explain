add_executable(test_check unit/test_check.cpp)
target_include_directories(test_check PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

add_test(NAME check_self COMMAND test_check)
