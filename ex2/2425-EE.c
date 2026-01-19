void string_prepend(char *string1, const char *string2){
    int string1_size = 0;
    int string2_size = 0;

    while (string1[string1_size] != '\0'){
        string1_size++;
    }

    while (string2[string2_size] != '\0'){
        string2_size++;
    }

    if (string2_size == 0){
        return;
    }

    for (int i = string1_size; i >= 0; i--){
        string1[string2_size + i] = string1[i];
    }

    for (int i = 0; i < string2_size; i++){
        string1[i] = string2[i];
    }
}
