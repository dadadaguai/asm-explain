#include <vector>
struct W { int w; int weighted() const { return w * 2; } };
int main() { std::vector<W> v; for (int i = 0; i < 30; ++i) v.push_back(W{i}); int s = 0; for (auto& x : v) s += x.weighted(); return s; }
