.data
    a dd 25
    b dd 25
.code
main proc

begin_if:
    mov eax, a
    cmp eax, b
    je do_if
    jg end_if

    mov eax, a
    sub eax, b
    cdq
    idiv b
    ret

do_if:
    mov eax, -271
    ret

end_if:
    mov eax, b
    cdq
    idiv a
    inc eax
    ret

main endp
end