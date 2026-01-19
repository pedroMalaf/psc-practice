#include <stdio.h>

typedef struct student {
    int number;
    const char *name;
} Student;

void comb_sort(void *items[], size_t nelems, int (*compar)(const void *, const void *));

int *compare_names(const void *a, const void *b);

int main(){
    Student s1 = {49506, "Pedro"};
    Student s2 = {50500, "Humberto"};
    Student s3 = {50514, "Daniel"};

    void *array[] = {&s1, &s2, &s3};

    size_t n_elems = 3;

    comb_sort(array, n_elems, compare_names);

    printf("Lista Ordenada:\n");
        for (size_t i = 0; i < n_elems; i++) {
            // Temos de fazer cast do elemento (void*) de volta para (Student*)
            Student *st = (Student *)array[i];
            printf("%s (%d)\n", st->name, st->number);
        }

        return 0;


    return 0;
}
