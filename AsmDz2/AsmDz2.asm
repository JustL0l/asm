.data
    a dd 25
    b dd 25
.code
main proc

    mov eax, a
    cmp eax, b
    je equal_case
    jg greater_case

less_case:
    mov eax, a
    sub eax, b
    cdq
    idiv b
    ret

equal_case:
    mov eax, -271
    ret

greater_case:
    mov eax, b
    cdq
    idiv a
    inc eax
    ret

main endp
end
