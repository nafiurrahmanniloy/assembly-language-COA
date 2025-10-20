.model small
.stack 100h
.data
  num1 db "Enter number form 1-4: $"
.code

Newline PROC
    mov ah,2
    mov dl,13     
    int 21h
    mov dl,10     
    int 21h
    ret
Newline ENDP



main proc   
    mov ax,@data
    mov ds,ax 
    
    mov ah,9
    lea dx, num1
    int 21h
    
    mov ah,1 
    int 21h
    
    
    cmp al,'1'
    je case_o
    cmp al,'3'
    je case_o
    
    cmp al,'2'
    je case_e
    cmp al , '4'
    je case_e
    
    jmp exit
      
     
   
    case_o: 
        call Newline
        mov ah,2  
        mov dl,'o'
        int 21h
        jmp exit   
        
    case_e:
        call Newline
        mov ah,2
        mov dl, 'e'
        int 21h
        jmp exit 
        
   exit:
        mov ah, 4ch 
        int 21h 
    
    
     main endp 
end main    
