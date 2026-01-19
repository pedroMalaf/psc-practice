#include <stdbool.h>

bool check_power2(unsigned int value) {
    if ( value == 0) return false;

    if ((value & value - 1) == 0 ) return true;
    return false;
}
