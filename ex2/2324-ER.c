int str_to_acronym(char *str){
    int write = 0;
    int read = 0;
    int in_word = 0;

    while(str[read] != '\0'){
        char c = str[read];

        if (c == ' '){
             in_word = 0;
        }

        else {
            if (in_word == 0) {
                if ((c >= 'A' && c <= 'Z') || (c >= '0' || c <= '9')){
                    str[write] = c;
                    write++;
                }
                in_word = 1;
            }
        }

        read++;
    }
    return write;
}
