void comb_sort(void *items[], size_t nelems, int (*compar)(const void *, const void *)) {
    size_t i, gap = nelems * 10 / 13;
    for (i = 0; gap > 0 && i < nelems; gap = gap * 10 / 13)
        for (i = 0; i + gap < nelems; i++)
            if ((*compar)(items[i], items[gap + i]) > 0) {
                void *tmp = items[i];
                items[i] = items[i + gap];
                items[i + gap] = tmp;
            }
}

typedef struct student { int number; const char *name; } Student;

*items -> rdi
nelems -> rsi
*compar -> rdx

comp_sort:
    push %rbp
    movq %rsp, %rbp

    pushq %rbx   # gap
    pushq %r12   # items
    pushq %r13   # nelems
    pushq %r14   # compar
    pushq %r15   # i

    movq %rdi, %r12
    movq %rsi, %r13
    movq %rdx, %r14

    movq %r13, %rax
    imulq $10, %r13, %rbx
    xorq %rdx, %rdx
    xorq %rdx, %rdx
    divq %rcx
    movq %rax, %rbx

for1_loop:
    movq $0, %r15

for1_cond:
    cmpq $0, %rbx
    jle end
    cmpq %r13, %r15
    jae end

for1_inc:
    imulq $10, %rbx
    idivq $13, %rbx
    jpm for1_cond

for2_loop:
    movq $0, %r15
    movq %r15, %rax
    addq %rbx, %rax
    cmpq %r13, %rax
    jae for1_inc
    movq(%r12, %r15, 8), %rdi
    movq(%r12, %rax, 8), %rsi
    call %r14
    cmp $0, %rax
    jle for1_inc
    movq (%r12, %r15, 8), %rcx


for2_inc:
    inc %r15
    jmp for2_loop

end:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
