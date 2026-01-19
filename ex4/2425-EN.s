struct list_node {
struct list_node *next, *prev;
void *data;
};
bool list_insert_rear(struct list_node *node, void *data);
bool list_insert_sorted(struct list_node *list, void *data,

int (*compare)(const void*, const void*))
{
struct list_node *node;
    for (node = list‐>next; node != list && compare(node‐>data, data) < 0; node = node‐>next)
    ;
    return list_insert_rear(node, data);
}

*list -> rdi
*data -> rsi
*comp -> rdx

list_insert_sorted:
    pushq %rbp  # stack pointer
    pushq %rbx  # node
    pushq %r12  # list
    pushq %r13  # data
    pushq %r14  # compare

    movq %rsp, %rbp
    movq %rdi, %r12
    movq %rsi, %r13
    movq %rdx, %r14
for_loop:
    movq 0(%rdi), %rbx

for_cond:
    cmp %r12, %rbx
    je return
    movq 16(%rbx), %rdi
    movq %r13, %rsi
    call %r14
    cmpq $0, %rax
    jhe return
    movq 0(%rbx), %rbx
    jmp for_cond
return:
    movq %rbx, %rdi
    movq %r13, %rsi
    call list_insert_read
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
