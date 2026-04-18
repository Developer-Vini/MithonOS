[BITS 16]
[ORG 0x7C00]


BootMain:
    mov ah, 0x00
    mov al, 0x13
    int 0x10

    ;mov si, string
    ;mov bl, 0x0C
    ;call DrawString

    call DrawRect

    jmp $

string: db "Hello, World!", 0x00

%include "Bootloader/print.asm"
%include "Bootloader/draw.asm"


times 510 - ($ - $$) db 0x00
dw 0xAA55