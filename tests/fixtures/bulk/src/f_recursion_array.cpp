int max(const int* a, int n) { return n == 1 ? a[0] : (a[0] > max(a + 1, n - 1) ? a[0] : max(a + 1, n - 1)); }
int main() { int a[6] = {3,9,2,8,1,7}; return max(a, 6); }
