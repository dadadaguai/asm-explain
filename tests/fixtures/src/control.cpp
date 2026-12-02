int classify(int n) {
    if (n > 0) {
        return 1;
    } else if (n < 0) {
        return -1;
    }
    return 0;
}

int main() {
    int sum = 0;
    for (int i = 0; i < 10; ++i) {
        if (i % 2 == 0) {
            sum += i;
        }
    }
    return classify(sum);
}
