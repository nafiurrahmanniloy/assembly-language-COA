.model small
.stack 100h
.data

.code
main proc

mov cx,256
mov al,0

loop_output:
    mov ah,2
    mov dl,al
    int 21h 
    
    inc al 
    
loop loop_output

