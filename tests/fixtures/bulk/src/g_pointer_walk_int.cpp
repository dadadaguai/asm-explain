int f(int* p, int n) { int s = 0; for (int i = 0; i < n; ++i) { s += *p; ++p; } return s; }
int main() { int a[4] = {10,20,30,40}; return (int)f(a, 4); }
