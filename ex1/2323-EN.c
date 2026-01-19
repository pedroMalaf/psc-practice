unsigned next_power_of_2(unsigned value){
    if (value == 0) return 1;

    unsigned pow = 1;

    while (pow < value){
        pow <<= 1;
    }
    return pow;
}
