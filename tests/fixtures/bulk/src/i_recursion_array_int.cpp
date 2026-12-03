int sum(const int* a, int n) { return n == 0 ? 0 : a[0] + sum(a + 1, n - 1); }
int main() { int a[5] = {2,4,6,8,10}; return (int)sum(a, 5); }
