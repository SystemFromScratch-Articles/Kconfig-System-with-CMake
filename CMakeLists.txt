# SPDX-License-Identifier: MIT
# Copyright (c) 2026 SystemFromScratch

cmake_minimum_required(VERSION 3.16)

project(DemoKconfig C)

set(KCONFIG_ROOT ${CMAKE_SOURCE_DIR}/Kconfig)
set(PRJ_CONF ${CMAKE_SOURCE_DIR}/prj.conf)

include(cmake/kconfig.cmake)

add_executable(demo src/main.c)
add_dependencies(demo kconfig)

target_include_directories(demo PRIVATE ${CMAKE_BINARY_DIR}/include)
