int make_mask(int position, int size) {
    int ones_mask = ( 1 << size ) - 1;

    int value = ones_mask << position;

    return ~value;
}
