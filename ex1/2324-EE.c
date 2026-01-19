#include <stdio.h>

int find(int array[],  size_t array_size, int value, int **place) {
    size_t i;
    for( i = 0; i < array_size; i++ ){
        if( array[i] >= value){
            *place = &array[i];
            return (array[i] == value);
        }
    }

    *place = &array[array_size];
    return 0;
}
