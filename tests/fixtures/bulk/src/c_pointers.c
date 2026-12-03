int sum(const int* a, int n) { int s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
int main() { int a[] = {1,2,3,4,5}; return sum(a, 5); }
