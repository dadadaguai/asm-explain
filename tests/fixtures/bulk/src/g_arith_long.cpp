long f(long a, long b) { long c = a + b; long d = a * b; return c - d / (a + 1); }
int main() { long x = 11; long y = 4; return (int)f(x, y); }
