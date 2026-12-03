long f(long n) { long s = 0; do { s += n; --n; } while (n > 0); return s; }
int main() { return (int)f(20); }
