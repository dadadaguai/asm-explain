int f(unsigned x) { int c = 0; while (x) { c += (int)(x & 1); x >>= 1; } return c; }
int main() { return f(0xABCDEF); }
