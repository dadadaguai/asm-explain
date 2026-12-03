unsigned f(int n) { unsigned s = 0; for (int i = 0; i < n; ++i) for (int j = 0; j < i; ++j) s += 1; return s; }
int main() { return (int)f(10); }
