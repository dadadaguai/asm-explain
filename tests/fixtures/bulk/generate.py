#!/usr/bin/env python3
"""生成覆盖常规 C/C++ 特性的汇编测试源文件（bulk fixtures）。"""

import os

OUT_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "src")
os.makedirs(OUT_DIR, exist_ok=True)

# 类型通用模板（int / long / double / unsigned）
GENERIC = [
    ("arith", """{T} f({T} a, {T} b) { {T} c = a + b; {T} d = a * b; return c - d / (a + 1); }
int main() { {T} x = 11; {T} y = 4; return (int)f(x, y); }
"""),
    ("loop_sum", """{T} f({T} n) { {T} s = 0; for ({T} i = 0; i < n; ++i) s += i; return s; }
int main() { return (int)f(50); }
"""),
    ("while_product", """{T} f({T} n) { {T} p = 1; {T} i = 1; while (i <= n) { p *= i; i += 1; } return p; }
int main() { return (int)f(6); }
"""),
    ("array_sum", """{T} f(const {T}* a, int n) { {T} s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
int main() { {T} a[5] = {1,2,3,4,5}; return (int)f(a, 5); }
"""),
    ("struct_point", """struct Point { {T} x; {T} y; };
{T} f(Point p) { return p.x * p.y + p.x - p.y; }
int main() { Point p{3, 4}; return (int)f(p); }
"""),
    ("pass_ref", """void inc({T}& x) { x = x + 1; }
int main() { {T} x = 41; inc(x); return (int)x; }
"""),
    ("pointer_walk", """{T} f({T}* p, int n) { {T} s = 0; for (int i = 0; i < n; ++i) { s += *p; ++p; } return s; }
int main() { {T} a[4] = {10,20,30,40}; return (int)f(a, 4); }
"""),
    ("ternary", """{T} f({T} a, {T} b) { return (a > b) ? a : b; }
int main() { return (int)f(5, 9); }
"""),
    ("do_while", """{T} f({T} n) { {T} s = 0; do { s += n; --n; } while (n > 0); return s; }
int main() { return (int)f(20); }
"""),
    ("nested_loop", """{T} f(int n) { {T} s = 0; for (int i = 0; i < n; ++i) for (int j = 0; j < i; ++j) s += 1; return s; }
int main() { return (int)f(10); }
"""),
    ("return_struct", """struct Pair { {T} lo; {T} hi; };
Pair f({T} a, {T} b) { return (a < b) ? Pair{a,b} : Pair{b,a}; }
int main() { Pair p = f(9, 2); return (int)(p.lo + p.hi); }
"""),
]

# 整型模板（int / long / unsigned）
INT_ONLY = [
    ("modulo", """{I} f({I} a, {I} b) { return a % b + b % a; }
int main() { return (int)f(17, 5); }
"""),
    ("bit_ops", """{I} f({I} a, {I} b) { return (a & b) | (a ^ b) ^ (~b); }
int main() { return (int)f(0xF0, 0x3C); }
"""),
    ("shifts", """{I} f({I} a) { return (a << 3) + (a >> 2); }
int main() { return (int)f(123); }
"""),
    ("popcount", """int f({I} x) { int c = 0; while (x) { c += (int)(x & 1); x >>= 1; } return c; }
int main() { return f(0xABCDEF); }
"""),
    ("collatz", """{I} f({I} n) { {I} s = 0; while (n != 1) { n = (n % 2 == 0) ? n / 2 : n * 3 + 1; ++s; } return s; }
int main() { return (int)f(27); }
"""),
    ("fibonacci", """{I} f({I} n) { {I} a = 0, b = 1; for ({I} i = 0; i < n; ++i) { {I} t = a + b; a = b; b = t; } return a; }
int main() { return (int)f(20); }
"""),
    ("fact_recursion", """{I} fact({I} n) { return n <= 1 ? 1 : n * fact(n - 1); }
int main() { return (int)fact(10); }
"""),
    ("gcd_recursion", """{I} gcd({I} a, {I} b) { return b == 0 ? a : gcd(b, a % b); }
int main() { return (int)gcd(48, 36); }
"""),
    ("enum_switch", """enum Color { Red = 1, Green, Blue };
{I} f(Color c) { {I} v = 0; switch (c) { case Red: v = 10; break; case Green: v = 20; break; default: v = 30; } return v; }
int main() { return (int)f(Blue); }
"""),
    ("bitfield", """struct Flags { unsigned a : 3; unsigned b : 5; unsigned c : 8; };
{I} f(Flags fl) { return (fl.a << 8) + (fl.b << 3) + fl.c; }
int main() { Flags fl{5, 9, 17}; return (int)f(fl); }
"""),
    ("binary_search", """int f(const {I}* a, int n, {I} key) { int lo = 0, hi = n - 1; while (lo <= hi) { int mid = (lo + hi) / 2; if (a[mid] == key) return mid; else if (a[mid] < key) lo = mid + 1; else hi = mid - 1; } return -1; }
int main() { {I} a[8] = {1,3,5,7,9,11,13,15}; return f(a, 8, 11); }
"""),
    ("recursion_array", """{I} sum(const {I}* a, int n) { return n == 0 ? 0 : a[0] + sum(a + 1, n - 1); }
int main() { {I} a[5] = {2,4,6,8,10}; return (int)sum(a, 5); }
"""),
    ("count_bits", """int f({I} x) { int c = 0; for (int i = 0; i < (int)(sizeof(x) * 8); ++i) c += (int)((x >> i) & 1); return c; }
int main() { return f(0x55AA); }
"""),
]

FIXED_CPP = [
    ("stl_vector", """#include <vector>
#include <numeric>
int main() { std::vector<int> v; for (int i = 0; i < 100; ++i) v.push_back(i * i); return (int)std::accumulate(v.begin(), v.end(), 0); }
"""),
    ("stl_string", """#include <string>
int main() { std::string s = "hello world"; int c = 0; for (char ch : s) c += ch; return c; }
"""),
    ("stl_map", """#include <map>
int main() { std::map<int,int> m; for (int i = 0; i < 20; ++i) m[i] = i * 3; int s = 0; for (auto& kv : m) s += kv.second; return s; }
"""),
    ("stl_set", """#include <set>
int main() { std::set<int> s; for (int i = 20; i > 0; --i) s.insert(i % 7); return (int)s.size(); }
"""),
    ("stl_sort", """#include <algorithm>
#include <vector>
int main() { std::vector<int> v = {9,3,8,1,6,2,7,4,5}; std::sort(v.begin(), v.end()); return v[4]; }
"""),
    ("class_virtual", """struct Base { virtual int f(int x) { return x + 1; } };
struct Derived : Base { int f(int x) override { return x * 2; } };
int main() { Base* b = new Derived(); int r = b->f(21); delete b; return r; }
"""),
    ("class_ctor", """class Counter { int v; public: Counter(int x) : v(x) {} Counter& add(int n) { v += n; return *this; } int get() const { return v; } };
int main() { Counter c(0); c.add(1).add(2).add(3); return c.get(); }
"""),
    ("template_func", """template <typename T> T twice(T x) { return x + x; }
int main() { return (int)(twice(21) + twice(2.5)); }
"""),
    ("template_class", """template <typename T> struct Box { T v; T get() const { return v; } };
int main() { Box<int> b{42}; return b.get(); }
"""),
    ("cstring", """#include <cstring>
int main() { char a[32] = "hello"; char b[32]; std::strcpy(b, a); return (int)std::strlen(b) + std::strcmp(a, b); }
"""),
    ("struct_loop_array", """struct Item { int id; double score; };
double f(Item* items, int n) { double s = 0; for (int i = 0; i < n; ++i) if (items[i].score > 0.5) s += items[i].score; return s; }
int main() { Item items[4] = {{1,0.2},{2,0.9},{3,0.7},{4,0.1}}; return (int)(f(items, 4) * 10); }
"""),
    ("enum_switch_loop", """enum Op { Add, Sub, Mul };
int apply(Op o, int a, int b) { switch (o) { case Add: return a + b; case Sub: return a - b; default: return a * b; } }
int main() { int s = 0; for (int i = 0; i < 10; ++i) s += apply((Op)(i % 3), i, 2); return s; }
"""),
    ("class_stl", """#include <vector>
struct W { int w; int weighted() const { return w * 2; } };
int main() { std::vector<W> v; for (int i = 0; i < 30; ++i) v.push_back(W{i}); int s = 0; for (auto& x : v) s += x.weighted(); return s; }
"""),
    ("recursion_array", """int max(const int* a, int n) { return n == 1 ? a[0] : (a[0] > max(a + 1, n - 1) ? a[0] : max(a + 1, n - 1)); }
int main() { int a[6] = {3,9,2,8,1,7}; return max(a, 6); }
"""),
    ("float_sse", """double f(double a, double b) { return (a * b) / (a + b) + (a - b); }
int main() { return (int)(f(3.5, 1.5) * 100); }
"""),
    ("lambda", """int main() { auto g = [](int x) { return x * x + 1; }; int s = 0; for (int i = 0; i < 20; ++i) s += g(i); return s; }
"""),
]

FIXED_C = [
    ("struct_point", """struct Point { int x; int y; };
int f(struct Point p) { return p.x * p.y; }
int main() { struct Point p = {6, 7}; return f(p); }
"""),
    ("fib_recursion", """int fib(int n) { return n < 2 ? n : fib(n-1) + fib(n-2); }
int main() { return fib(15); }
"""),
    ("pointers", """int sum(const int* a, int n) { int s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
int main() { int a[] = {1,2,3,4,5}; return sum(a, 5); }
"""),
    ("enum", """enum E { A, B, C };
int f(enum E e) { return e * 7; }
int main() { return f(C); }
"""),
]


def write(name, code):
    path = os.path.join(OUT_DIR, name)
    with open(path, "w", encoding="utf-8") as f:
        f.write(code)
    print("wrote", name)


count = 0
for slug, code in GENERIC:
    for t in ("int", "long", "double", "unsigned"):
        write(f"g_{slug}_{t}.cpp", code.replace("{T}", t))
        count += 1
for slug, code in INT_ONLY:
    for t in ("int", "long", "unsigned"):
        write(f"i_{slug}_{t}.cpp", code.replace("{I}", t))
        count += 1
for slug, code in FIXED_CPP:
    write(f"f_{slug}.cpp", code)
    count += 1
for slug, code in FIXED_C:
    write(f"c_{slug}.c", code)
    count += 1

print("total", count)
