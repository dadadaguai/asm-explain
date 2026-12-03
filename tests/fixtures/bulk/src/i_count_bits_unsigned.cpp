int f(unsigned x) { int c = 0; for (int i = 0; i < (int)(sizeof(x) * 8); ++i) c += (int)((x >> i) & 1); return c; }
int main() { return f(0x55AA); }
