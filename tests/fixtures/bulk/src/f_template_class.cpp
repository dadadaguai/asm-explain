template <typename T> struct Box { T v; T get() const { return v; } };
int main() { Box<int> b{42}; return b.get(); }
