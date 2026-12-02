#pragma once

#include <cstdio>
#include <cstdlib>

#define CHECK(expr)                                                          \
    do {                                                                     \
        if (!(expr)) {                                                       \
            std::fprintf(stderr, "CHECK failed: %s\n  at %s:%d\n",           \
                         #expr, __FILE__, __LINE__);                         \
            std::exit(1);                                                    \
        }                                                                    \
    } while (0)

#define CHECK_EQ(a, b)                                                       \
    do {                                                                     \
        if (!((a) == (b))) {                                                 \
            std::fprintf(stderr, "CHECK_EQ failed: %s == %s\n  at %s:%d\n",  \
                         #a, #b, __FILE__, __LINE__);                        \
            std::exit(1);                                                    \
        }                                                                    \
    } while (0)
