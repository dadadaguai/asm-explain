#include <vector>
#include <numeric>
int main() { std::vector<int> v; for (int i = 0; i < 100; ++i) v.push_back(i * i); return (int)std::accumulate(v.begin(), v.end(), 0); }
