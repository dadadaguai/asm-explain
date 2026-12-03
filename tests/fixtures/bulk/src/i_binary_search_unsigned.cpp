int f(const unsigned* a, int n, unsigned key) { int lo = 0, hi = n - 1; while (lo <= hi) { int mid = (lo + hi) / 2; if (a[mid] == key) return mid; else if (a[mid] < key) lo = mid + 1; else hi = mid - 1; } return -1; }
int main() { unsigned a[8] = {1,3,5,7,9,11,13,15}; return f(a, 8, 11); }
