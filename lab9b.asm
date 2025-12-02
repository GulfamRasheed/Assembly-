.model small
.stack 100h
.data

msg db 'Enter message in UPPERCASE: $'
newline db 0Dh,0Ah,'$'

; Input buffer
msg2 db 80
     db ?
     db 80 dup('$')

; Encoding table (A→F Caesar +5 shift)
encodeTable db 'FGHIJKLMNOPQRSTUVWXYZABCDE'

; Decoding table (reverse of encodeTable)
decodeTable db 'XYZABCDEFGHIJKLMNOPQRSTUVW'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; -------------------------------
    ; Prompt user
    ; -------------------------------
    mov dx, offset msg
    mov ah, 09h
    int 21h

    mov ah, 0Ah
    mov dx, offset msg2
    int 21h

    ; -------------------------------
    ; Encode message
    ; -------------------------------
    mov si, offset msg2 + 2
    mov cl, msg2 + 1

encode_loop:
    cmp cl, 0
    je print_encoded

    mov al, [si]
    cmp al, 'A'
    jb skip_encode
    cmp al, 'Z'
    ja skip_encode

    sub al, 'A'          ; index 0–25
    mov bx, offset encodeTable
    xlat
    mov [si], al

skip_encode:
    inc si
    dec cl
    jmp encode_loop

print_encoded:
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset msg2 + 2
    mov ah, 09h
    int 21h

    ; -------------------------------
    ; Decode message
    ; -------------------------------
    mov si, offset msg2 + 2
    mov cl, msg2 + 1

decode_loop:
    cmp cl, 0
    je print_decoded

    mov al, [si]
    cmp al, 'A'
    jb skip_decode
    cmp al, 'Z'
    ja skip_decode

    sub al, 'A'
    mov bx, offset decodeTable
    xlat
    mov [si], al

skip_decode:
    inc si
    dec cl
    jmp decode_loop

print_decoded:
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset msg2 + 2
    mov ah, 09h
    int 21h

    ; Exit
    mov ah, 4Ch
    int 21h

main endp
end main
