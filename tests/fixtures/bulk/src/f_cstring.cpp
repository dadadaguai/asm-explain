#include <cstring>
int main() { char a[32] = "hello"; char b[32]; std::strcpy(b, a); return (int)std::strlen(b) + std::strcmp(a, b); }
