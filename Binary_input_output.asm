.model small 
.stack 100h
.data
msg1 db 'input: $'
msg2 db 'output: $' 
msg3 db 'Total number of 1s: $ ' 
msg4 db 'Total number of 0s: $ '
.code 

main proc 
    
mov ax, @data
mov ds, ax  

mov ah,9
lea dx,msg1
int 21h

mov bx,0
mov cx,16

input:
    mov ah,1
    int 21h   
    cmp al,13
    je output
    
    and al,0fh
    shl bx,1
    or bl,al 
    
    loop input  
    
output:
    mov ah,2
    mov dl,10
    int 21h 
    mov dl,13 
    int 21h 
    
    
    mov ah,9
    lea dx,msg2
    int 21h  
    
    mov cx,16
    
output_1:
    shr bx,1
    jnc zero  
    
    mov dl,31h  
    mov ah,2
    int 21h 
    jmp output_loop  
    
    
zero:
    mov ah,2
    mov dl,30h 
    int 21h 
    
output_loop:
    loop output_1  
    
mov ah,2
mov dl,10
int 21h 
mov dl,13 
int 21h        
  
  
0s_cout: 
    
    mov ah,9
    lea dx,msg3
    int 21h 
    

    
    
    


