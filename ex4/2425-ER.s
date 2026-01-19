void get_word(char **begin, char **end);

size_t find_word_bigger(char *string, char **word)
{
    char *begin = string, *end;
    size_t bigger = 0;
    while (true) {
        get_word(&begin, &end);
        if (begin == end)
            break;
        if (end ‐ begin > bigger) {
            bigger = end ‐ begin;
            *word = begin;
        }
        begin = end;
    }
    return bigger;
}

*string -> rdi
**word -> rsi

find_word_bigger:
    push %rbx
    push %r12

    subq $16, %rsp
    movq %rdi, 0(%rsp)

    movq %rsi, %r12     // r12 -> **word
    movq $0, %rbx       // rbx -> bigger = 0

.loop:
    leaq 8(%srp), %rdi


.return:
    movq %rbx, %rax
    ret
