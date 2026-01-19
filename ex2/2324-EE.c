char *get_basename(char *path) {

    char *p = path;

    while (*p != '\0'){
        p++;
    }

    while (*p != '/'){
        p--;
    }

    return p + 1;
}
