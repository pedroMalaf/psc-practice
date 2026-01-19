unsigned int ceil_log2(unsigned int value) {
    if (value == 1) return 0;

    unsigned int count = 0;
    unsigned int mul_value = 1;
    while (mul_value < value) {
        mul_value = mul_value << 1;
        count++;
    }
    return count;
}
