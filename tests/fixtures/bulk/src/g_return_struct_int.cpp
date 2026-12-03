struct Pair { int lo; int hi; };
Pair f(int a, int b) { return (a < b) ? Pair{a,b} : Pair{b,a}; }
int main() { Pair p = f(9, 2); return (int)(p.lo + p.hi); }
