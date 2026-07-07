![Screenshot](h2d.jpg)

```assembly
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

```
