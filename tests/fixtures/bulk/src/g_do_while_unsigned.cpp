unsigned f(unsigned n) { unsigned s = 0; do { s += n; --n; } while (n > 0); return s; }
int main() { return (int)f(20); }
