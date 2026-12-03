void inc(long& x) { x = x + 1; }
int main() { long x = 41; inc(x); return (int)x; }
