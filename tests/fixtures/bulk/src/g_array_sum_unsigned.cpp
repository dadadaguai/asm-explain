unsigned f(const unsigned* a, int n) { unsigned s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
int main() { unsigned a[5] = {1,2,3,4,5}; return (int)f(a, 5); }
