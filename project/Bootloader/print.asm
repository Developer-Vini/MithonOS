[BITS   16]

DrawString: 
        mov ah, 0x0E
        mov al, [si]

        PrintLoop:
                int 0x10
                inc si
                mov al, [si]

                cmp al, 0x00
                jne PrintLoop

        ret