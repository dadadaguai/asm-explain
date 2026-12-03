struct Point { int x; int y; };
int f(struct Point p) { return p.x * p.y; }
int main() { struct Point p = {6, 7}; return f(p); }
