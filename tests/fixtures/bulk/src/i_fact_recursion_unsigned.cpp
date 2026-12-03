unsigned fact(unsigned n) { return n <= 1 ? 1 : n * fact(n - 1); }
int main() { return (int)fact(10); }
