#include <stdio.h>

struct data {
    short flags: 6;
    short length: 10;
    short vals[];
};

struct info {
    double ref;
    struct data **data;
    int valid;
};

short get_val(struct info *items[], size_t item_idx, size_t data_idx, size_t val_idx);

int main(){

    struct data_storage {
        short flags: 6;
        short length: 10;
        short vals[10];
    };

    static struct data_storage my_data_obj = {
        .flags = 0,
        .length = 10,
        .vals = {27}
    };

    static struct data *data_ptr_arr[] = {
        (struct data *)&my_data_obj
    };

    static struct info info_obj = {
        .ref = 3.14,
        .data = data_ptr_arr,
        .valid = 1,
    };

    static struct info *items[] = {
        &info_obj
    };

    short result = get_val(items, 0, 0, 0);

    if (result == 27){
        printf("Sucesso! Valor retornado: %d\n", result);
    } else {
        printf("Erro! Valor retornado: %d\n", result);
    }

    return 0;
}
