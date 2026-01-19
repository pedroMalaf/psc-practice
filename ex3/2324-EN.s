struct values {
    char len; // 1 bytes (offset 0)
                // padding 1 byte
    short base; // 2 bytes (offset 2)
                // padding 4 bytes
    short *offset; // 8 bytes (offset 8)
};
value * 4

int compare_offset(struct values values[][4], int i, int j, int k, struct values
*avalue) {
return k < values[i][j].len &&
values[i][j].offset[k] == avalue‐>offset[k];
}

struct value -> 16 bytes
values row -> 16*4 = 64 bytes

values -> rdi
i -> esi
j -> edx
k -> ecx
avalue -> r8
return -> eax

compare_offset:
    movslq (%esi), %rsi
    movslq (%edx), %rdx
    imull $64, %rsi
    imull $16, %rdx
    addq %rsi, %rdi
    addq %rdx, %rdi
    movsbl (%rdi), %r9d       // .len
    cmpl %r9d, %ecx
    jge .return_zero
    movq 8(%rdi), %r10       // endereço array de shorts
    movzwl (%r10, %rcx, 2), %r11d
    movq 8(%r8), %r8
    movzwl (%r8, %rcx, 2), %r12d
    cmpl %r12d, %r11d
    jne .return_zero
    movl $1, %eax
    ret
.return_zero:
    movl $0, %eax
    ret
