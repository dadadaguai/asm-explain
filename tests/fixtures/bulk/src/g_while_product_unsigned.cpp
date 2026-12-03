unsigned f(unsigned n) { unsigned p = 1; unsigned i = 1; while (i <= n) { p *= i; i += 1; } return p; }
int main() { return (int)f(6); }
