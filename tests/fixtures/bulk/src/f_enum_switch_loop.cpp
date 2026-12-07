enum Op { Add, Sub, Mul };
int apply(Op o, int a, int b) { switch (o) { case Add: return a + b; case Sub: return a - b; default: return a * b; } }
int main() { int s = 0; for (int i = 0; i < 10; ++i) s += apply((Op)(i % 3), i, 2); return s; }
