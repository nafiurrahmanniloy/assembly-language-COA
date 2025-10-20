.model small
.stack 100h
.data
   prompt db 'Enter a character: $'
   thank  db 'Thank you.$'
.code
main proc

mov ax,@data
mov ds,ax

mov ah,9
lea dx,prompt 
int 21h

mov ah,1
int 21h 
mov bl,al


mov cx,50  

mov ah,2
mov dl,10
int 21h 
mov dl,13
int 21h 


print_char:
    mov ah,2
    mov dl,bl
    int 21h 

    loop print_char 
    int 21h 


mov ah,2
mov dl,10
int 21h 
mov dl,13
int 21h 

mov ah,9
lea dx, thank 
int 21h     