// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#include "vive_recover.abi.h"
#include <inttypes.h>
#include <stdio.h>

void observed(const char *action, uint64_t db, uint64_t statement, int rc) {
    (void)db;
    (void)statement;
    printf("%s %d\n", action, rc);
}

int main(void) {
    uint64_t value;
    if (!vive_recover(99, 1, &value)) return 1;
    printf("user_version %" PRIu64 "\n", value);
    return 0;
}
