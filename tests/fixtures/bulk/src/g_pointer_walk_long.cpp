long f(long* p, int n) { long s = 0; for (int i = 0; i < n; ++i) { s += *p; ++p; } return s; }
int main() { long a[4] = {10,20,30,40}; return (int)f(a, 4); }
