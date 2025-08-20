; Simple Bootloader for x86
; This bootloader will print a message and then halt

; Bootloader must be exactly 512 bytes (1 sector)
; Last 2 bytes must be boot signature: 0xAA55

; BIOS loads bootloader at memory address 0x7C00
; We'll set up our own stack and data segments

[org 0x7C00]        ; Tell assembler where BIOS loads us
[bits 16]           ; We start in 16-bit real mode

; ========================================
; BOOTLOADER START
; ========================================

start:
    ; Initialize segments to 0
    ; This ensures we know where we are in memory
    xor ax, ax      ; Clear AX register (AX = 0)
    mov ds, ax      ; Data segment = 0
    mov es, ax      ; Extra segment = 0
    mov ss, ax      ; Stack segment = 0
    mov sp, 0x7C00  ; Stack pointer = where we are loaded

    ; Clear the screen (BIOS interrupt 10h, function 00h)
    mov ah, 0x00    ; Function 00h = Set video mode
    mov al, 0x03    ; Mode 03h = 80x25 text mode, 16 colors
    int 0x10        ; Call BIOS video interrupt

    ; Set cursor position to top-left (0,0)
    mov ah, 0x02    ; Function 02h = Set cursor position
    mov bh, 0x00    ; Page number = 0
    mov dh, 0x00    ; Row = 0
    mov dl, 0x00    ; Column = 0
    int 0x10        ; Call BIOS video interrupt

    ; Print our boot message
    mov si, boot_msg    ; Load address of message into SI
    call print_string   ; Call our print function

    ; Print a second message
    mov si, boot_msg2
    call print_string

    ; Infinite loop - halt the system
halt_loop:
    hlt             ; Halt the CPU
    jmp halt_loop   ; Jump back to halt (in case of interrupt)

; ========================================
; FUNCTIONS
; ========================================

; Function: print_string
; Input: SI = address of null-terminated string
; Output: Prints string to screen
print_string:
    push ax         ; Save AX register
    push bx         ; Save BX register
    
    mov ah, 0x0E    ; BIOS function 0Eh = Print character
    mov bx, 0x0007  ; Page 0, white color (07h)
    
.loop:
    lodsb           ; Load byte from [SI] into AL, increment SI
    test al, al     ; Test if AL is zero (end of string)
    jz .done        ; If zero, we're done
    int 0x10        ; Print character (AL contains the character)
    jmp .loop       ; Repeat for next character
    
.done:
    pop bx          ; Restore BX register
    pop ax          ; Restore AX register
    ret             ; Return from function

; ========================================
; DATA SECTION
; ========================================

boot_msg:   db 'Hello from Bootloader!', 13, 10, 0
            ; 13 = carriage return, 10 = line feed, 0 = null terminator

boot_msg2:  db 'System halted. Press Ctrl+Alt+Del to restart.', 13, 10, 0

; ========================================
; BOOT SIGNATURE
; ========================================

; Fill remaining space with zeros
times 510-($-$$) db 0

; Boot signature (last 2 bytes must be 0xAA55)
dw 0xAA55
