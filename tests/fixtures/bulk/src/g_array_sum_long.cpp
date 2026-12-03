long f(const long* a, int n) { long s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
int main() { long a[5] = {1,2,3,4,5}; return (int)f(a, 5); }
