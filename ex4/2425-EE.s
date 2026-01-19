struct list_node {
    void *data;         // 8 bytes (offset 0)
    struct list_node *next; // 8 bytes (offset 8)
};
struct list_node *list_search(struct list_node *sentinel, int (*predicate)(const void *, const void **), const void *context)
{
    for (struct list_node *node = sentinel‐>next; node != sentinel; node = node‐>next)
        if (predicate(node‐>data, &context))
            return node;
    return NULL;
}

*sentinel -> rdi
*predicate -> rsi
*context -> rdx
list_node:
    pushq %rbp      # stack
    movq %rsp, %rbp

    pushq %rbx      # *node
    pushq %r12      # *sentinel
    pushq %r13      # *predicate
    pushq %r14      # *context

    subq $8, %rsp
    movq %rdi, %r12
    movq %rsi, %r13
    movq %rdx, %r14

    movq %r14, 0(%rsp)

for_loop:
    movq 8(%r12), %rbx

for_cond:
    cmpq %r12, %rbx
    je return
    movq 0(%rbx), %rdi
    leaq 0(%rsp), %rsi

    call %r13
    cmp $0, %rax
    je for_inc
    movq %rbx, %rax
    jmp pop_section
for_inc
    movq 8(%rbx), %rbx
    jmp for_cond
return:
    movq $0, %rax
pop_section:
    addq $8, %rsp
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
