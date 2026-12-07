long gcd(long a, long b) { return b == 0 ? a : gcd(b, a % b); }
int main() { return (int)gcd(48, 36); }
