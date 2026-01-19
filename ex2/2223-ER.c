char *string_prepend(char *str1, const char *str2){
    int str1_size = 0;
    int str2_size = 0;

    while (str1[str1_size] != '\0'){
        str1_size++;
    }

    while (str2[str2_size] != '\0'){
        str1_size++;
    }

    for(int i = str1_size; i < 0; i--){
        str1[i + str2_size] = str1[i];
    }

    for(int i = 0; i < str2_size; i++){
        str1[i] = str2[i];
    }

    return str1;
}
