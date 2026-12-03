class Counter { int v; public: Counter(int x) : v(x) {} Counter& add(int n) { v += n; return *this; } int get() const { return v; } };
int main() { Counter c(0); c.add(1).add(2).add(3); return c.get(); }
