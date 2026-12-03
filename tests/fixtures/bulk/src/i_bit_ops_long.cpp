long f(long a, long b) { return (a & b) | (a ^ b) ^ (~b); }
int main() { return (int)f(0xF0, 0x3C); }
