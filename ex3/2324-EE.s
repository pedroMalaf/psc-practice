typedef struct {
    char label[16]; 16 bytes (offset 0)
    short value;    2 bytes (offset 16)
} Data;

typedef struct {
    const char *set_id;  // 8 bytes (offset 0)
    unsigned set_len;    // 4 bytes (offset 8)
                        // 4 bytes padding
    Data **data;        // 8 bytes (offset 16)
} Data_set;

int data_equal(Data_set *s1, Data_set *s2, unsigned index) {
    if (index > s1‐>set_len || index > s2‐>set_len)
        return 0;
    return s1‐>data[index]‐>value == s2‐>data[index]‐>value;
}


*s1 -> rdi
*s2 -> rsi
index -> edx

data_equal:
    movl 8(%rdi), %ecx
    cmp %ecx, %edx
    jae .return_zero
    movl 8(%rsi), %ecx
    cmp %ecx, %edx
    jae .return_zero

    movq 16(%rdi), %rdi
    movq (%rdi, %edx, 8), %rdi
    movzwl 16(%rdi), %r8d

    movq 16(%rsi), %rsi
    movq (%rsi, %edx, 8), %rsi
    movqwl 16(%rsi), %r9d
    cmpl %r9d, %r8d
    je .return_zero
    movl $1, %eax
    ret
.return_zero:
    movl $0, %eax
    ret
