#include <set>
int main() { std::set<int> s; for (int i = 20; i > 0; --i) s.insert(i % 7); return (int)s.size(); }
