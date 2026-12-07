struct Pair { unsigned lo; unsigned hi; };
Pair f(unsigned a, unsigned b) { return (a < b) ? Pair{a,b} : Pair{b,a}; }
int main() { Pair p = f(9, 2); return (int)(p.lo + p.hi); }
