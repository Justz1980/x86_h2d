;._________________.___________________.
;x86_h2d.asm
;____  ___ ______   ________                                           
;\   \/  //  __  \ /  _____/                                        
; \     / >      </   __  \                                             
; /     \/   --   \  |__\  \                                            
;/___/\  \______  /\_____  / [.]/                                            
;      \_/      \/       \/  {}-{}    
;hex to decimal converter
;x86 nasm 16-bit BIOS
;by justz
;._________________.___________________.
; Purpose:
; Convert a 2-digit hexadecimal value (00–FF)
; entered by the user into its decimal equivalent.
; AX holds the result (0–255).
; Uses stack-based decimal printing via ÷10.
;._________________.___________________.
; Core flow:
; 1) prompt user for 2 hex digits
; 2) convert ASCII -> value (0–15)
; 3) combine (high*16 + low)
; 4) divide by 10 repeatedly, push remainders
; 5) pop/print digits '0'–'9'
;._________________.___________________.
; To Compile:
; Input: nasm -f bin h2d.asm -o h2d.com
;._________________.___________________.

;data segment**************************

;set entry point for dos
org 100h

;jump over data to main function
jmp h2d_main

;define prompt
h2d_prompt db 'input 2 hex digits (00-ff)>',0

;outputs char in al
h2d_ochar:
 mov ah,14d
 int 10h
 ret

;outputs zero-terminated string at si
h2d_ostring:
 lodsb
 cmp al,0
 je end_h2d_ostring
 mov ah,14
 int 10h
 jmp h2d_ostring
end_h2d_ostring:
 ret

;code segment************************
 
;main function
h2d_main:

;output prompt
 mov si,h2d_prompt
 call h2d_ostring

;input phase

;input 1st char
 xor ax,ax
 int 16h
;output 1st char
 mov ah,14
 int 10h
 mov bl,al     ;store first char
;input 2nd cha
 xor ax,ax
 int 16h
;output 2nd char 
 mov ah,14
 int 10h
 mov bh,al     ;store second char

;newline
 mov ah,14
 mov al,10
 int 10h
 mov al,13
 int 10h

;convert ascii chars -> hex value
; convert bl first char (high nibble)
 mov al,bl
 cmp al,'9'
 jle digit0_9_high
 sub al,87d      ;a–f => 10–15
 jmp done_high
digit0_9_high:
 sub al,48      ;0–9 => 0–9
done_high:
 mov bl,al      ; bl = high nibble value

; convert bh second char (low nibble)
 mov al,bh
 cmp al,'9'
 jle digit0_9_low
 sub al,87d
 jmp done_low
digit0_9_low:
 sub al,48
done_low:
 mov bh,al      ; bh = low nibble

; combine into full value
 mov al,bl
 mov cl,16
 mul cl         ; al = high nibble * 16
 add al,bh      ; add low nibble
 mov ah,0       ; AX = full byte value

;convert to decimal string
 mov bx,10      ; divisor
 mov cx,0       ; digit count
 mov dx,0
 cmp ax,0
 jne conv_loop
 push dx         ; handle zero input separately
 add cx,1
 jmp print_dec

conv_loop:
 xor dx,dx
 div bx          ; ÷10, remainder in dx
 push dx
 inc cx
 cmp ax,0
 jne conv_loop

;print digits
print_dec:
 pop dx
 add dl,'0'
 mov al,dl
 call h2d_ochar
 loop print_dec

; newline
 mov ah,14
 mov al,10
 int 10h
 mov al,13
 int 10h

;return to dos
 ret
;_________________.________________eof.