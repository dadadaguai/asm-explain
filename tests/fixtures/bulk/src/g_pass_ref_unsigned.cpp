void inc(unsigned& x) { x = x + 1; }
int main() { unsigned x = 41; inc(x); return (int)x; }
