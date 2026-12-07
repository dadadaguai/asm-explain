struct Item { int id; double score; };
double f(Item* items, int n) { double s = 0; for (int i = 0; i < n; ++i) if (items[i].score > 0.5) s += items[i].score; return s; }
int main() { Item items[4] = {{1,0.2},{2,0.9},{3,0.7},{4,0.1}}; return (int)(f(items, 4) * 10); }
