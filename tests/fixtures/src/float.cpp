double scale(double x) {
    return x * 1.5 + 0.5;
}

int main() {
    double a = 2.5;
    return static_cast<int>(scale(a));
}
