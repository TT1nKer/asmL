# Assembly Language Registers Reference

## Table of Contents
- [x86-64 Registers](#x86-64-registers)
- [ARM64 Registers](#arm64-registers)
- [Common Flags](#common-flags)

---

## x86-64 Registers

### General Purpose Registers (64-bit)
- `RAX` - Accumulator register (return value)
- `RBX` - Base register
- `RCX` - Counter register
- `RDX` - Data register
- `RSI` - Source index register
- `RDI` - Destination index register
- `RSP` - Stack pointer register
- `RBP` - Base pointer register
- `R8` - Additional general purpose register
- `R9` - Additional general purpose register
- `R10` - Additional general purpose register
- `R11` - Additional general purpose register
- `R12` - Additional general purpose register
- `R13` - Additional general purpose register
- `R14` - Additional general purpose register
- `R15` - Additional general purpose register

### 32-bit versions (lower 32 bits)
- `EAX` - 32-bit accumulator register
- `EBX` - 32-bit base register
- `ECX` - 32-bit counter register
- `EDX` - 32-bit data register
- `ESI` - 32-bit source index register
- `EDI` - 32-bit destination index register
- `ESP` - 32-bit stack pointer register
- `EBP` - 32-bit base pointer register

### 16-bit versions (lower 16 bits)
- `AX` - 16-bit accumulator register
- `BX` - 16-bit base register
- `CX` - 16-bit counter register
- `DX` - 16-bit data register
- `SI` - 16-bit source index register
- `DI` - 16-bit destination index register
- `SP` - 16-bit stack pointer register
- `BP` - 16-bit base pointer register

### 8-bit versions (lower 8 bits)
- `AL` - Low byte of AX
- `BL` - Low byte of BX
- `CL` - Low byte of CX
- `DL` - Low byte of DX
- `AH` - High byte of AX
- `BH` - High byte of BX
- `CH` - High byte of CX
- `DH` - High byte of DX

### Special Purpose Registers
- `RIP` - Instruction pointer (program counter)
- `RFLAGS` - Flags register (carry, zero, sign, overflow, etc.)

### Register Hierarchy
```
RAX (64-bit)
├── EAX (32-bit)
    ├── AX (16-bit)
        ├── AH (8-bit high)
        └── AL (8-bit low)
```

---

## ARM64 Registers (for comparison)

### General Purpose Registers
- `X0` through `X30` - General purpose registers
- `XZR` - Zero register (always contains 0)

### Special Purpose Registers
- `SP` - Stack pointer
- `LR` - Link register
- `PC` - Program counter

---

## Common Flags (RFLAGS register bits)

### Status Flags
- `CF` - Carry Flag (bit 0) - Set if arithmetic operation generates carry/borrow
- `PF` - Parity Flag (bit 2) - Set if result has even number of 1 bits
- `AF` - Auxiliary Flag (bit 4) - Set if BCD arithmetic generates carry/borrow
- `ZF` - Zero Flag (bit 6) - Set if result is zero
- `SF` - Sign Flag (bit 7) - Set if result is negative (highest bit is 1)
- `OF` - Overflow Flag (bit 11) - Set if signed arithmetic overflow occurs

### Control Flags
- `TF` - Trap Flag (bit 8) - Enables single-step debugging
- `IF` - Interrupt Flag (bit 9) - Enables/disables hardware interrupts
- `DF` - Direction Flag (bit 10) - Controls string instruction direction

### Flag Usage Examples
- `CF` - Used with `ADC` (add with carry) and `SBB` (subtract with borrow)
- `ZF` - Used with conditional jumps like `JE` (jump if equal)
- `SF` - Used with signed comparisons like `JL` (jump if less)
- `OF` - Used to detect signed arithmetic overflow

---

## Register Usage Conventions

### x86-64 Calling Convention (System V AMD64 ABI)
- `RAX` - Return value
- `RDI` - First argument
- `RSI` - Second argument
- `RDX` - Third argument
- `RCX` - Fourth argument
- `R8` - Fifth argument
- `R9` - Sixth argument
- `RSP` - Stack pointer (must be preserved)
- `RBP` - Base pointer (must be preserved)
- `RBX`, `R12-R15` - Must be preserved by callee
- `R10`, `R11` - Temporary registers (caller-saved)

### Common Register Purposes
- `RAX` - Accumulator, return values, syscall numbers
- `RBX` - Base register, often used for addressing
- `RCX` - Counter register, loop counters
- `RDX` - Data register, often used with RAX for 64-bit operations
- `RSI` - Source index, string operations
- `RDI` - Destination index, string operations
- `RSP` - Stack pointer, always points to top of stack
- `RBP` - Base pointer, frame pointer for function calls

---

*This reference covers the most common x86-64 and ARM64 registers. For specific architectures or advanced features, consult the official processor documentation.*
