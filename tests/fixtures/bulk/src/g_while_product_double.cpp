double f(double n) { double p = 1; double i = 1; while (i <= n) { p *= i; i += 1; } return p; }
int main() { return (int)f(6); }
