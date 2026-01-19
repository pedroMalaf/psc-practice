struct data {
    short flags:6;
    short length:10; // 2 bytes (offset 0)
    short *vals; // 8 bytes (offset 8)
};

struct info {
    double ref; // 8 bytes (offset 0)
    struct data **data; // 8 bytes (offset 8)
    int valid; // 4 bytes (offset 16)
    // 4 bytes padding
};

short *get_val_ptr(struct info items[], size_t item_idx, size_t data_idx, size_t val_idx, short mask)
{
    return items[item_idx].data[data_idx]‐>flags & mask
    ? &items[item_idx].data[data_idx]‐>vals[val_idx]
    : NULL;
}

items -> rdi
item_idx -> rsi
data_idx -> rdx
val_idx -> rcx
mask -> r8w

    .text
    .global get_val

get_val_ptr:
    movq %rsi, %rax
    imulq $24, %rax
    addq %rdi, %rax
    movq 8(%rax), %rax
    movq (%rax, %rdx, 8), %rax
    movzwl (%rax), %r10d
    andl $0x3f, %r10d
    cmp $0, %r10d
    jz .return_null
    movq 8(%rax), %rax
    leaq (%rax, %rcx, 2), %rax
    ret
.return_null:
    movq $0, %rax
    ret
