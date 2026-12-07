unsigned f(unsigned n) { unsigned s = 0; for (unsigned i = 0; i < n; ++i) s += i; return s; }
int main() { return (int)f(50); }
