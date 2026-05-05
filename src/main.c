/**
 * @file main.c
 * @brief Minimal demo application using generated Kconfig values.
 * @copyright Copyright (c) 2026 SystemFromScratch
 * @license SPDX-License-Identifier: MIT
 */

#include "autoconf.h"
#include <stdio.h>

int main( void )
{
    #ifdef CONFIG_DEMO_FEATURE
    printf("Feature enabled!\n");
    #endif

    printf("Value: %d\n", CONFIG_DEMO_VALUE);
    return 0;
}
