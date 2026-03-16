cmake_minimum_required(VERSION 3.10)
project(cross_compile_test)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(test_app src/main.cpp)