struct Base { virtual int f(int x) { return x + 1; } };
struct Derived : Base { int f(int x) override { return x * 2; } };
int main() { Base* b = new Derived(); int r = b->f(21); delete b; return r; }
