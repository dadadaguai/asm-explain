enum Color { Red = 1, Green, Blue };
unsigned f(Color c) { unsigned v = 0; switch (c) { case Red: v = 10; break; case Green: v = 20; break; default: v = 30; } return v; }
int main() { return (int)f(Blue); }
