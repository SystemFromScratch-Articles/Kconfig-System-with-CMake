# SPDX-License-Identifier: MIT
# Copyright (c) 2026 SystemFromScratch

find_program(KCONFIG_CONF kconfig-conf)
find_program(KCONFIG_MENUCONFIG kconfig-mconf)

if(NOT KCONFIG_CONF)
    message(FATAL_ERROR "kconfig-conf not found")
endif()

set(CONFIG_OUTPUT ${CMAKE_BINARY_DIR}/.config)
set(AUTOCONF_H ${CMAKE_BINARY_DIR}/include/autoconf.h)
set(AUTOCONF_SCRIPT ${CMAKE_CURRENT_LIST_DIR}/generate_autoconf.cmake)

file(MAKE_DIRECTORY ${CMAKE_BINARY_DIR}/include)

add_custom_target(menuconfig
    COMMAND ${KCONFIG_MENUCONFIG} ${KCONFIG_ROOT}
    WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
    USES_TERMINAL
)

add_custom_command(
    OUTPUT ${CONFIG_OUTPUT} ${AUTOCONF_H}
    COMMAND ${KCONFIG_CONF} --defconfig=${PRJ_CONF} ${KCONFIG_ROOT}
    COMMAND ${CMAKE_COMMAND}
            -DINPUT_FILE=${CONFIG_OUTPUT}
            -DOUTPUT_FILE=${AUTOCONF_H}
            -P ${AUTOCONF_SCRIPT}
    WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
    DEPENDS ${KCONFIG_ROOT} ${PRJ_CONF} ${AUTOCONF_SCRIPT}
    VERBATIM
)

add_custom_target(kconfig DEPENDS ${CONFIG_OUTPUT} ${AUTOCONF_H})
