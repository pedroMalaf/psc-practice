struct data {
    short flags:6; //
    short length:10; // 2 bytes (offset 0)
    short vals[]; // 2 bytes (offset 2)
};

struct info {
    double ref; // 8 bytes (offset 0)
    struct data **data; // 8 bytes (offset 8)
    int valid; // 4 bytes (offset 16)
};

items -> rdi
item_idx -> rsi
data_idx -> rdx
val_idx -> rcx

    .text
    .global get_val

get_val:
    movq (%rdi, %rsi, 8), %rax
    movq 8(%rax), %rax
    movq (%rax, %rdx, 8), %rax
    movw 2(%rax, %rcx, 2), %ax
ret
