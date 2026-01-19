struct data {
    short flags:6;
    short length:10; // 2 bytes (offset 0)
                // 6 bytes padding
    int *vals; // 8 bytes (offset 8)
};

struct info {
    double ref; // 8 bytes (offset 0)
    int valid; // 4 bytes (offset 8)
                // 4 padding
    struct data data[]; // 8 bytes (offset 16)
 };

*items -> rdi
item_idx -> rsi
data_idx -> rdx
val_idx -> rcx

int get_val(struct info *items[], size_t item_idx, size_t data_idx, size_t val_idx)
{
return items[item_idx]‐>data[data_idx].vals[val_idx];
}

get_val:
    movq (%rdi, %rsi, 8), %rax
    imul $16, %rdx
    addq $16, %rax
    addq %rdx, %rax
    movq 8(%rax), %rax
    movq (%rax, %rcx, 4), %eax
    ret
