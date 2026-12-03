double f(double* p, int n) { double s = 0; for (int i = 0; i < n; ++i) { s += *p; ++p; } return s; }
int main() { double a[4] = {10,20,30,40}; return (int)f(a, 4); }
