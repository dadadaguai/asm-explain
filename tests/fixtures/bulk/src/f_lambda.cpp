int main() { auto g = [](int x) { return x * x + 1; }; int s = 0; for (int i = 0; i < 20; ++i) s += g(i); return s; }
