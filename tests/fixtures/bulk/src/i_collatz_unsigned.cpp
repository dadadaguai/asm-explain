unsigned f(unsigned n) { unsigned s = 0; while (n != 1) { n = (n % 2 == 0) ? n / 2 : n * 3 + 1; ++s; } return s; }
int main() { return (int)f(27); }
