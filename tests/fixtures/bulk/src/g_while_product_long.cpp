long f(long n) { long p = 1; long i = 1; while (i <= n) { p *= i; i += 1; } return p; }
int main() { return (int)f(6); }
