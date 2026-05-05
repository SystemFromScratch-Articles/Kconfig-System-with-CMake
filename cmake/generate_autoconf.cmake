# SPDX-License-Identifier: MIT
# Copyright (c) 2026 SystemFromScratch
#
# This script converts a generated .config file into a simple autoconf.h header.
# It extracts CONFIG_* entries and maps them to C preprocessor definitions so
# the demo application can consume Kconfig values at compile time.

if(NOT DEFINED INPUT_FILE)
    message(FATAL_ERROR "INPUT_FILE is not set")
endif()

if(NOT DEFINED OUTPUT_FILE)
    message(FATAL_ERROR "OUTPUT_FILE is not set")
endif()

if(NOT EXISTS "${INPUT_FILE}")
    message(FATAL_ERROR "Input config file does not exist: ${INPUT_FILE}")
endif()

file(STRINGS "${INPUT_FILE}" config_lines REGEX "^CONFIG_")

set(header_content "")
foreach(line IN LISTS config_lines)
    # Convert common Kconfig output forms into C macros.
    if(line MATCHES "^CONFIG_([A-Za-z0-9_]+)=y$")
        string(APPEND header_content "#define CONFIG_${CMAKE_MATCH_1} 1\n")
    elseif(line MATCHES "^CONFIG_([A-Za-z0-9_]+)=n$")
    elseif(line MATCHES "^CONFIG_([A-Za-z0-9_]+)=\"(.*)\"$")
        string(APPEND header_content "#define CONFIG_${CMAKE_MATCH_1} \"${CMAKE_MATCH_2}\"\n")
    elseif(line MATCHES "^CONFIG_([A-Za-z0-9_]+)=(.*)$")
        string(APPEND header_content "#define CONFIG_${CMAKE_MATCH_1} ${CMAKE_MATCH_2}\n")
    endif()
endforeach()

file(WRITE "${OUTPUT_FILE}" "${header_content}")