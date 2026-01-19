#include <limits.h>
#include <stdbool.h>

unsigned int round_power2(unsigned int value, bool *overflow) {
    *overflow = false;
    if( (value & value - 1 ) == 0 )  return value;

    unsigned int new_val = 1;

    while (new_val < value) {
        new_val <<= 1;
        if (new_val > UINT_MAX) {
            *overflow = true;
        }
    }
    return new_val;
}
