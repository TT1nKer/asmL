# Assembly Language Instructions Reference

## Table of Contents
- [Data Movement Instructions](#data-movement-instructions)
- [Arithmetic Instructions](#arithmetic-instructions)
- [Logical Instructions](#logical-instructions)
- [Shift Instructions](#shift-instructions)
- [Control Flow Instructions](#control-flow-instructions)
- [String Instructions](#string-instructions)
- [System Instructions](#system-instructions)
- [Floating Point Instructions](#floating-point-instructions)
- [SIMD Instructions](#simd-instructions)
- [Bit Manipulation Instructions](#bit-manipulation-instructions)
- [Advanced Instructions](#advanced-instructions)
- [Basic Syntax](#basic-syntax)
- [Examples](#examples)

---

## Data Movement Instructions

- `MOV` - Move data between registers/memory
- `LEA` - Load effective address
- `PUSH` - Push value onto stack
- `POP` - Pop value from stack
- `XCHG` - Exchange values
- `MOVSX` - Move with sign extension
- `MOVZX` - Move with zero extension
- `MOVSB` - Move string byte
- `MOVSW` - Move string word
- `MOVSD` - Move string doubleword
- `MOVSQ` - Move string quadword

## Arithmetic Instructions

- `ADD` - Addition
- `SUB` - Subtraction
- `MUL` - Multiplication (unsigned)
- `IMUL` - Multiplication (signed)
- `DIV` - Division (unsigned)
- `IDIV` - Division (signed)
- `INC` - Increment by 1
- `DEC` - Decrement by 1
- `NEG` - Negate (two's complement)
- `ADC` - Add with carry
- `SBB` - Subtract with borrow
- `CMP` - Compare two operands

## Logical Instructions

- `AND` - Bitwise AND
- `OR` - Bitwise OR
- `XOR` - Bitwise XOR
- `NOT` - Bitwise NOT
- `TEST` - Test bits (like AND but doesn't store result)

## Shift Instructions

- `SHL` - Shift left
- `SHR` - Shift right (logical)
- `SAR` - Shift right (arithmetic)
- `ROL` - Rotate left
- `ROR` - Rotate right
- `RCL` - Rotate left through carry
- `RCR` - Rotate right through carry
- `SHLD` - Shift left double
- `SHRD` - Shift right double

## Control Flow Instructions

- `JMP` - Unconditional jump
- `JE/JZ` - Jump if equal/zero
- `JNE/JNZ` - Jump if not equal/not zero
- `JG/JNLE` - Jump if greater (signed)
- `JL/JNGE` - Jump if less (signed)
- `JGE/JNL` - Jump if greater or equal (signed)
- `JLE/JNG` - Jump if less or equal (signed)
- `JA/JNBE` - Jump if above (unsigned)
- `JB/JNAE` - Jump if below (unsigned)
- `JAE/JNB` - Jump if above or equal (unsigned)
- `JBE/JNA` - Jump if below or equal (unsigned)
- `CALL` - Call subroutine
- `RET` - Return from subroutine
- `LOOP` - Loop with counter
- `LOOPE/LOOPZ` - Loop while equal/zero
- `LOOPNE/LOOPNZ` - Loop while not equal/not zero

## String Instructions

- `MOVSB` - Move string byte
- `MOVSW` - Move string word
- `MOVSD` - Move string doubleword
- `MOVSQ` - Move string quadword
- `STOSB` - Store string byte
- `STOSW` - Store string word
- `STOSD` - Store string doubleword
- `STOSQ` - Store string quadword
- `LODSB` - Load string byte
- `LODSW` - Load string word
- `LODSD` - Load string doubleword
- `LODSQ` - Load string quadword
- `CMPSB` - Compare string byte
- `CMPSW` - Compare string word
- `CMPSD` - Compare string doubleword
- `CMPSQ` - Compare string quadword
- `SCASB` - Scan string byte
- `SCASW` - Scan string word
- `SCASD` - Scan string doubleword
- `SCASQ` - Scan string quadword

## System Instructions

- `INT` - Software interrupt
- `SYSCALL` - System call (64-bit)
- `SYSENTER` - Fast system call entry
- `SYSEXIT` - Fast system call exit
- `NOP` - No operation
- `HLT` - Halt processor
- `CLI` - Clear interrupt flag
- `STI` - Set interrupt flag
- `CLD` - Clear direction flag
- `STD` - Set direction flag
- `CLC` - Clear carry flag
- `STC` - Set carry flag
- `CMC` - Complement carry flag

## Floating Point Instructions (x87/SSE)

- `FADD` - Floating point add
- `FSUB` - Floating point subtract
- `FMUL` - Floating point multiply
- `FDIV` - Floating point divide
- `FLD` - Load floating point
- `FST` - Store floating point
- `FSTP` - Store floating point and pop
- `FILD` - Load integer to floating point
- `FIST` - Store floating point to integer
- `FISTP` - Store floating point to integer and pop
- `FCOM` - Compare floating point
- `FCOMP` - Compare floating point and pop
- `FCHS` - Change sign
- `FABS` - Absolute value
- `FSQRT` - Square root
- `FSIN` - Sine
- `FCOS` - Cosine
- `FTAN` - Tangent
- `FATAN` - Arctangent
- `FLOG` - Natural logarithm
- `FEXP` - Exponential

## SIMD Instructions (SSE/AVX)

- `MOVAPS` - Move aligned packed single precision
- `MOVUPS` - Move unaligned packed single precision
- `ADDPS` - Add packed single precision
- `SUBPS` - Subtract packed single precision
- `MULPS` - Multiply packed single precision
- `DIVPS` - Divide packed single precision
- `MAXPS` - Maximum packed single precision
- `MINPS` - Minimum packed single precision
- `SQRTPS` - Square root packed single precision
- `RSQRTPS` - Reciprocal square root packed single precision
- `RCPPS` - Reciprocal packed single precision

## Bit Manipulation Instructions

- `BT` - Bit test
- `BTC` - Bit test and complement
- `BTR` - Bit test and reset
- `BTS` - Bit test and set
- `BSF` - Bit scan forward
- `BSR` - Bit scan reverse
- `POPCNT` - Population count
- `LZCNT` - Leading zero count
- `TZCNT` - Trailing zero count

## Advanced Instructions

- `LEA` - Load effective address
- `NOP` - No operation
- `PAUSE` - Pause for hyper-threading
- `CPUID` - CPU identification
- `RDTSC` - Read time stamp counter
- `RDTSCP` - Read time stamp counter and processor ID
- `LFENCE` - Load fence
- `SFENCE` - Store fence
- `MFENCE` - Memory fence

---

## Basic Syntax

### x86-64 Assembly Syntax
```assembly
; Comment starts with semicolon
section .data          ; Data section
    variable db 10      ; Define byte with value 10
    message db 'Hello', 0  ; Define string

section .text          ; Code section
    global _start      ; Entry point

_start:                ; Label
    mov rax, 1         ; Instruction destination, source
    mov rbx, rax       ; Register to register
    add rax, 5         ; Add immediate value
    sub rbx, [variable] ; Subtract from memory
```

### Common Addressing Modes
- `mov rax, 5` - Immediate addressing
- `mov rax, rbx` - Register addressing
- `mov rax, [rbx]` - Indirect addressing
- `mov rax, [rbx + 8]` - Base + displacement
- `mov rax, [rbx + rcx]` - Base + index
- `mov rax, [rbx + rcx * 2]` - Base + scaled index
- `mov rax, [rbx + rcx * 2 + 8]` - Base + scaled index + displacement

### Instruction Format
```assembly
instruction destination, source
```

### Data Types
- `db` - Define byte (8 bits)
- `dw` - Define word (16 bits)
- `dd` - Define doubleword (32 bits)
- `dq` - Define quadword (64 bits)
- `dt` - Define ten bytes (80 bits)

---

## Examples

### Hello World Program
```assembly
section .data
    message db 'Hello, World!', 0xa  ; String with newline
    len equ $ - message              ; Calculate length

section .text
    global _start

_start:
    ; Write to stdout
    mov rax, 1          ; syscall number for write
    mov rdi, 1          ; file descriptor (stdout)
    mov rsi, message    ; pointer to message
    mov rdx, len        ; length of message
    syscall             ; make system call
    
    ; Exit program
    mov rax, 60         ; syscall number for exit
    mov rdi, 0          ; exit code 0
    syscall             ; make system call
```

### Simple Addition
```assembly
section .text
    global _start

_start:
    mov rax, 10         ; Load 10 into rax
    mov rbx, 20         ; Load 20 into rbx
    add rax, rbx        ; Add rbx to rax (result in rax)
    
    ; Exit with result as exit code
    mov rdi, rax        ; Move result to rdi (exit code)
    mov rax, 60         ; syscall number for exit
    syscall
```

### Loop Example
```assembly
section .text
    global _start

_start:
    mov rcx, 5          ; Counter = 5

loop_start:
    ; Do something here
    dec rcx             ; Decrement counter
    jnz loop_start      ; Jump if not zero
    
    ; Exit
    mov rax, 60
    mov rdi, 0
    syscall
```

### Function Call Example
```assembly
section .text
    global _start

_start:
    mov rdi, 10         ; First argument
    call add_five       ; Call function
    ; RAX now contains 15
    
    mov rdi, rax        ; Exit with result
    mov rax, 60
    syscall

add_five:
    mov rax, rdi        ; Get argument
    add rax, 5          ; Add 5
    ret                 ; Return
```

### Conditional Example
```assembly
section .text
    global _start

_start:
    mov rax, 15         ; Load value
    cmp rax, 10         ; Compare with 10
    jg greater_than_10  ; Jump if greater
    
    mov rbx, 0          ; Less than or equal
    jmp end
    
greater_than_10:
    mov rbx, 1          ; Greater than
    
end:
    mov rdi, rbx        ; Exit with result
    mov rax, 60
    syscall
```

---

## Tips for Learning Assembly Instructions

1. **Start Simple** - Begin with basic data movement (`MOV`) and arithmetic (`ADD`, `SUB`)
2. **Understand Addressing** - Learn the different ways to access memory and registers
3. **Practice Control Flow** - Master conditional jumps and loops
4. **Use a Debugger** - Step through code to see how instructions affect registers
5. **Read Compiler Output** - Study assembly generated by C/C++ compilers
6. **Learn Calling Conventions** - Understand how functions pass parameters and return values
7. **Focus on One Architecture** - Master x86-64 before learning others

---

*This reference covers the most common x86-64 assembly instructions. For specific architectures or advanced features, consult the official processor documentation.*
