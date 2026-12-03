struct Point { long x; long y; };
long f(Point p) { return p.x * p.y + p.x - p.y; }
int main() { Point p{3, 4}; return (int)f(p); }
