.model small
.stack 100h

.data
msgInput  db "Enter a string: $"
msgOutput db 0Dh,0Ah,"Shifted string: $"


inputBufLen  db 50
inputBufAct  db ?
inputBufData db 50 dup (?)

outputBuf     db 50 dup (?)

translateTable db 'D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z','A','B','C'

.code
main proc
    mov ax, @data
    mov ds, ax
    mov es, ax

    mov dx, offset msgInput
    mov ah, 09h
    int 21h

    
    mov dx, offset inputBufLen
    mov ah, 0Ah
    int 21h

    
    mov si, offset inputBufData
    mov di, offset outputBuf
    mov bx, offset translateTable

process:
    mov al, [si]

    cmp al, 0Dh      
    je done

    cmp al, 'A'
    jb copy
    cmp al, 'Z'
    ja copy

    sub al, 'A'
    xlat
    jmp store

copy:
    mov al, [si]

store:
    mov [di], al
    inc si
    inc di
    jmp process

done:
    mov byte ptr [di], '$'

    
    mov dx, offset msgOutput
    mov ah, 09h
    int 21h

    mov dx, offset outputBuf
    mov ah, 09h
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
