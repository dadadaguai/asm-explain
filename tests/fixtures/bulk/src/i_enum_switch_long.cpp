enum Color { Red = 1, Green, Blue };
long f(Color c) { long v = 0; switch (c) { case Red: v = 10; break; case Green: v = 20; break; default: v = 30; } return v; }
int main() { return (int)f(Blue); }
