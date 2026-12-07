struct Point { unsigned x; unsigned y; };
unsigned f(Point p) { return p.x * p.y + p.x - p.y; }
int main() { Point p{3, 4}; return (int)f(p); }
