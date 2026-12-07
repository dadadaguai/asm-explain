unsigned f(unsigned* p, int n) { unsigned s = 0; for (int i = 0; i < n; ++i) { s += *p; ++p; } return s; }
int main() { unsigned a[4] = {10,20,30,40}; return (int)f(a, 4); }
