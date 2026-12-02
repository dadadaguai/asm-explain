#include "check.h"

int main() {
    CHECK(1 + 1 == 2);
    CHECK_EQ(2 + 3, 5);
    CHECK(42 != 0);
    return 0;
}
