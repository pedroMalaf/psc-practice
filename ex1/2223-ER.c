unsigned sizeof_int(){
    unsigned count_bits = 0;
    unsigned int value = 1;

    while (value != 0) {
        value <<= 1;
        count_bits++;
    }

    return count_bits;
}
