void set_bits(unsigned long *value, int position, int size){
    unsigned long mask_of_ones = (1UL << size) - 1;

    unsigned long final_mask = mask_of_ones << position;

    *value = *value | final_mask;
}
