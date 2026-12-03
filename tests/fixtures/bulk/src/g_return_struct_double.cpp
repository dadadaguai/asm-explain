struct Pair { double lo; double hi; };
Pair f(double a, double b) { return (a < b) ? Pair{a,b} : Pair{b,a}; }
int main() { Pair p = f(9, 2); return (int)(p.lo + p.hi); }
