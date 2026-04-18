[BITS    16]
[ORG 0x0000] 

KernelMain:

mov ah, 0x00
mov al, 0x13
int 0x10

    mov ah, 0x0E
    mov al, 'V'
    mov bl, 0x0A
    int 0x10

    jmp $