#include <string>
int main() { std::string s = "hello world"; int c = 0; for (char ch : s) c += ch; return c; }
