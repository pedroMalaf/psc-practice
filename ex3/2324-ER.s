struct data {
    char label[10]; // 10 bytes (offset 0)
                    // 2 bytes de padding para alinhar o int a 4 bytes
    int value; // 4 bytes (offset 12)
};

struct set {
    int id; // 4 bytes (offset 0)
    size_t len; // 8 bytes (offset 8)
    struct data data[]; // offset (16)
};

**set1 -> rdi
**set2 -> rsi
set_idx -> rdx
data_idx -> rcx
return ->

int data_not_equal(struct set **set1, struct set **set2, size_t set_idx, size_t data_idx)
{
    if (data_idx >= set1[set_idx]‐>len || data_idx >= set2[set_idx]‐>len)
        return 0;
    return set1[set_idx]‐>data[data_idx].value != set2[set_idx]‐>data[data_idx].value;
}

data_not_equal:
    movq (%rdi, %rdx, 8), %r8
    movq (%rsi, %rdx, 8), %r9
    cmp 8(%r8), %rcx
    jae .return_zero
    cmp 8(%r9), %rcx
    jae .return_zero
    shlq $4, %rcx

    movl 28(%r8, %rcx), %r10d
    cmpl 28(%r9, %rcx), %r10d

    jne .return_zero
    mov $1, %eax

.return_zero:
    mov $0, %eax
    ret
