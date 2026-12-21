.data
    a dd 16
    b dd 8
    c dd 16
    d dd 12
.data?
    t dd ?
.code
main proc

    mov eax, 41
    imul d
    mov ebx, 4
    cdq
    idiv ebx
    inc eax
    mov t, eax

    mov eax, c
    cdq
    idiv b
    mov ecx, eax

    mov eax, a
    imul d
    add eax, a
    sub eax, ecx
    mov ebx, eax

    mov eax, t
    cdq
    idiv ebx

    ret
main endp
end
