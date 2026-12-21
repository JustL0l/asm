.data
    numbers dword -3, 12, -5, -6, 7, -9, 4, -2
    i dw 0
    k dword 3
.code
main proc

    lea rbx, numbers
    mov i, 0
    mov eax, 1

for_start:
    cmp i, 8
    jnl for_end
    movzx rsi, i
    mov edx, [rbx+rsi*4]
    cmp edx, 0
    jge inc_i

    mov ecx, eax
    mov eax, edx
    cdq
    idiv k
    mov eax, ecx
    cmp edx, 0
    je mult
    jmp inc_i

mult:
    mov ecx, [rbx+rsi*4]
    imul ecx

inc_i:
    inc i
    jmp for_start

for_end:
    ret
main endp
end
