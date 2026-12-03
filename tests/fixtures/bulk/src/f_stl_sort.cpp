#include <algorithm>
#include <vector>
int main() { std::vector<int> v = {9,3,8,1,6,2,7,4,5}; std::sort(v.begin(), v.end()); return v[4]; }
