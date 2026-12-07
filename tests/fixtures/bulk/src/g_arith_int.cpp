int f(int a, int b) { int c = a + b; int d = a * b; return c - d / (a + 1); }
int main() { int x = 11; int y = 4; return (int)f(x, y); }
