unsigned f(unsigned a, unsigned b) { unsigned c = a + b; unsigned d = a * b; return c - d / (a + 1); }
int main() { unsigned x = 11; unsigned y = 4; return (int)f(x, y); }
