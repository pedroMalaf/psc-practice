#include <stdio.h>

char *get_basename(const char *pathname, size_t *basename_size){
    const char *path = pathname;
    size_t size = 0;

    while (*path != '\0'){
        path++;
    }

    while (*path != '/'){
        if(*path == '.'){
            size = 0;
        }
        size++;
        path--;
    }
    *basename_size = size - 1 ;
    return (char *)path + 1;
}
