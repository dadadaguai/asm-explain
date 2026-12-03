int f(int n) { int p = 1; int i = 1; while (i <= n) { p *= i; i += 1; } return p; }
int main() { return (int)f(6); }
