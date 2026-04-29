cmake_minimum_required(VERSION 3.13)
project(pico_w_keypad_led C CXX)

set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 17)

message(STATUS "This repository uses Arduino-style source (Keypad.h + setup/loop).")
message(STATUS "Use this CMake file as project metadata/structure baseline.")
message(STATUS "For pure Pico SDK builds, port framework glue while preserving src/main.cpp logic.")
