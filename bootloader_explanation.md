# Bootloader Tutorial - Detailed Explanation

## What is a Bootloader?

A bootloader is the **first program** that runs when a computer starts up. It's responsible for:
1. **Initializing the system**
2. **Loading the operating system** (or in our case, just displaying a message)
3. **Handing control** to the next program

## How Booting Works

### 1. Power-On Sequence
```
Power On → BIOS → Load Boot Sector → Execute Bootloader
```

### 2. BIOS Boot Process
- BIOS reads the **first sector** (512 bytes) from the boot device
- Loads it into memory at address **0x7C00**
- Jumps to that address and starts executing

### 3. Bootloader Requirements
- **Exactly 512 bytes** (one disk sector)
- **Last 2 bytes** must be **0xAA55** (boot signature)
- Must be **16-bit real mode** code

## Code Breakdown - Line by Line

### Assembly Directives
```assembly
[org 0x7C00]        ; Tell assembler where BIOS loads us
[bits 16]           ; We start in 16-bit real mode
```

**Explanation:**
- `[org 0x7C00]` - Tells the assembler that our code will be loaded at memory address 0x7C00
- `[bits 16]` - We're writing 16-bit code (not 32-bit or 64-bit)

### Segment Initialization
```assembly
start:
    xor ax, ax      ; Clear AX register (AX = 0)
    mov ds, ax      ; Data segment = 0
    mov es, ax      ; Extra segment = 0
    mov ss, ax      ; Stack segment = 0
    mov sp, 0x7C00  ; Stack pointer = where we are loaded
```

**Explanation:**
- **Segments** are memory regions in 16-bit mode
- **DS** = Data Segment (where our data is stored)
- **ES** = Extra Segment (additional data segment)
- **SS** = Stack Segment (where our stack is)
- **SP** = Stack Pointer (points to top of stack)
- Setting all to 0 ensures we know where everything is in memory

### Screen Clearing
```assembly
mov ah, 0x00    ; Function 00h = Set video mode
mov al, 0x03    ; Mode 03h = 80x25 text mode, 16 colors
int 0x10        ; Call BIOS video interrupt
```

**Explanation:**
- **BIOS Interrupt 10h** = Video services
- **Function 00h** = Set video mode
- **Mode 03h** = 80 columns × 25 rows, 16 colors
- `int 0x10` = Call the BIOS interrupt

### Cursor Positioning
```assembly
mov ah, 0x02    ; Function 02h = Set cursor position
mov bh, 0x00    ; Page number = 0
mov dh, 0x00    ; Row = 0
mov dl, 0x00    ; Column = 0
int 0x10        ; Call BIOS video interrupt
```

**Explanation:**
- **Function 02h** = Set cursor position
- **BH** = Page number (0 for normal text mode)
- **DH** = Row (0 = top)
- **DL** = Column (0 = left)
- This puts the cursor at the top-left corner

### Function Call
```assembly
mov si, boot_msg    ; Load address of message into SI
call print_string   ; Call our print function
```

**Explanation:**
- **SI** = Source Index register (often used for string operations)
- **boot_msg** = Label pointing to our message data
- **call** = Jump to function, return address saved on stack

## The Print Function - Detailed Analysis

```assembly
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
```

### Function Prologue
```assembly
push ax         ; Save AX register
push bx         ; Save BX register
```
**Why?** Because we'll modify these registers, but the caller might need them later.

### BIOS Setup
```assembly
mov ah, 0x0E    ; BIOS function 0Eh = Print character
mov bx, 0x0007  ; Page 0, white color (07h)
```
- **Function 0Eh** = Print character in teletype mode
- **BX** = Page number (0) and color (07h = white on black)

### The Loop
```assembly
.loop:
    lodsb           ; Load byte from [SI] into AL, increment SI
    test al, al     ; Test if AL is zero (end of string)
    jz .done        ; If zero, we're done
    int 0x10        ; Print character (AL contains the character)
    jmp .loop       ; Repeat for next character
```

**lodsb** = Load String Byte
- Loads byte from memory address in SI into AL
- Automatically increments SI to point to next byte

**test al, al** = Test if AL is zero
- Sets flags based on AL & AL (same as AL)
- If AL is 0, Zero Flag (ZF) is set

**jz .done** = Jump if Zero
- If ZF is set (AL was 0), jump to .done
- This detects the end of our null-terminated string

### Function Epilogue
```assembly
.done:
    pop bx          ; Restore BX register
    pop ax          ; Restore AX register
    ret             ; Return from function
```
- **pop** = Restore registers we saved earlier
- **ret** = Return to caller (pops return address from stack)

## Data Section

```assembly
boot_msg:   db 'Hello from Bootloader!', 13, 10, 0
```

**Explanation:**
- **db** = Define Bytes (8-bit values)
- **13** = Carriage Return (CR) - moves cursor to start of line
- **10** = Line Feed (LF) - moves cursor down one line
- **0** = Null terminator - marks end of string

## Boot Signature

```assembly
times 510-($-$$) db 0    ; Fill remaining space with zeros
dw 0xAA55                ; Boot signature
```

**Explanation:**
- **$** = Current position in code
- **$$** = Start of code (0)
- **$ - $$** = How many bytes we've used so far
- **510 - ($ - $$)** = How many bytes we need to fill
- **times X db 0** = Fill X bytes with zeros
- **dw 0xAA55** = Write 16-bit value 0xAA55 (boot signature)

## Memory Layout

```
Memory Address 0x7C00:
┌─────────────────┐
│   Our Code      │ ← 0x7C00
│                 │
│                 │
│   Data          │
│                 │
│   Stack         │ ← 0x7C00 (grows downward)
│                 │
│   Zeros         │
│                 │
│   0xAA55        │ ← 0x7DFE (last 2 bytes)
└─────────────────┘
```

## Key Concepts to Remember

### 1. Real Mode
- 16-bit mode with 1MB address space
- Uses segments and offsets
- BIOS interrupts available

### 2. BIOS Interrupts
- **int 0x10** = Video services
- **int 0x13** = Disk services
- **int 0x16** = Keyboard services

### 3. Register Usage
- **AX, BX, CX, DX** = General purpose
- **SI, DI** = String operations
- **SP, BP** = Stack operations
- **CS, DS, ES, SS** = Segment registers

### 4. Stack Operations
- **push** = Save register on stack
- **pop** = Restore register from stack
- **call** = Push return address, then jump
- **ret** = Pop return address, then jump

## Testing the Bootloader

1. **Assemble** the code
2. **Write to disk image** or **USB drive**
3. **Boot from it** in a virtual machine or real hardware

The bootloader will:
1. Clear the screen
2. Print "Hello from Bootloader!"
3. Print "System halted..."
4. Halt the CPU

This is a foundation for more complex bootloaders that could load an operating system!
