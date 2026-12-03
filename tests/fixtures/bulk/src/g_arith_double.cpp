double f(double a, double b) { double c = a + b; double d = a * b; return c - d / (a + 1); }
int main() { double x = 11; double y = 4; return (int)f(x, y); }
