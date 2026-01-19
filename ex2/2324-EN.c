char to_lower_case(char c){
    if (c >= 'A' && c <= 'Z') {
        c += ('a' - 'A');
    }
    return c;
}

int strcasecmp(const char *str1, const char *str2){
    while (1){
        char c1 = *str1;
        char c2 = *str2;

        c1 = to_lower_case(c1);

        c2 = to_lower_case(c2);

        if ( c1 != c2 ){
            return c1 - c2;
        }

        if (c1 == '\0'){
            return 0;
        }
        str1++;
        str2++;
    }
}
