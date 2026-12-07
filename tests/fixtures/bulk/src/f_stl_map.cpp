#include <map>
int main() { std::map<int,int> m; for (int i = 0; i < 20; ++i) m[i] = i * 3; int s = 0; for (auto& kv : m) s += kv.second; return s; }
