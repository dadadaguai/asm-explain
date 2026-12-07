struct Pair { long lo; long hi; };
Pair f(long a, long b) { return (a < b) ? Pair{a,b} : Pair{b,a}; }
int main() { Pair p = f(9, 2); return (int)(p.lo + p.hi); }
