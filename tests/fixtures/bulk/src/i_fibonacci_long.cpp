long f(long n) { long a = 0, b = 1; for (long i = 0; i < n; ++i) { long t = a + b; a = b; b = t; } return a; }
int main() { return (int)f(20); }
