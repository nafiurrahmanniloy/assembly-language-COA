.model small
.stack 100h
.data  
msg1 db 'input: $'
msg2 db 'Output; $'
.code
main proc
    mov ax,@data
    mov ds,ax     
    
    mov ah,9
    lea dx,msg1
    int 21h 
    
    mov bx,0
    mov cl,4
    
    
input:
    
    mov ah,1
    int 21h 
    
    cmp al,13
    je output
    
    
    cmp al, 41h
    jge letter 
    and al,0fh
    jmp shift
    
letter:
    sub al,37h
    
shift:
     shl bx,cl
     or bl,al 
     jmp input 
     
output:
    mov ah,2
    mov dl,10
    int 21h
    mov dl, 13
    int 21h 
    
    mov ah,9 
    lea dx, msg2
    int 21h
    
    mov cx,4
    
output_0:
    mov ah,2
    mov dl,bh
    shr dl,4
    rol bx,4
    cmp dl, 10
    jge letter_output
    
    add dl,30h; or 48
    int 21h 
    jmp output_1
    
    
letter_output: 
    mov ah,2
    add dl,37h ;or 55  
    int 21h 
    
output_1:
    loop output_0
   
   main endp
end main 

     
