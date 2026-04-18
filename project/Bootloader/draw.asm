[BITS 16]

DrawRect:
        mov     ah, 0x0C      ; Função: desenhar pixel
        mov     al, 0x0F      ; Cor branca
        mov     bh, 0         ; Página de vídeo
        
        mov     cx, 0         ; X = 0
        mov     dx, 0         ; Y = 0

DrawLoop:
        cmp     dx, 200       ; Se Y >= 200 → fim
        jae     EndDraw

        cmp     cx, 320       ; Se X >= 320 → próxima linha
        jae     NextLine

        int     0x10          ; Desenha pixel

        inc     cx            ; X++
        jmp     DrawLoop

NextLine:
        mov cx, 0         ; Reset X
        inc dx            ; Y++
        jmp DrawLoop

EndDraw:
        ret