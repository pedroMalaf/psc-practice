#include <stdbool.h>

bool is_palindrome(const char *str){
    if (!str) return false;

    const char *start = str;
    const char *finish = str;

    while (*finish != '\0'){
        finish++;
    }

    finish--;

    while (start < finish) {
        char c1 = *start;
        char c2 = *finish;

        if (c1 >= 'A' && c1 <= 'Z') c1 += 32;
        if (c2 >='A' && c2 <= 'Z') c2 += 32;

        if (c1 != c2) {
            return false;
        }

        start++;
        finish--;
    }
    return true;
}
