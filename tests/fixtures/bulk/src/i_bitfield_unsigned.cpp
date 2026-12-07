struct Flags { unsigned a : 3; unsigned b : 5; unsigned c : 8; };
unsigned f(Flags fl) { return (fl.a << 8) + (fl.b << 3) + fl.c; }
int main() { Flags fl{5, 9, 17}; return (int)f(fl); }
