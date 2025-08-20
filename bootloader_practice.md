# Bootloader Practice Exercises

## Exercise 1: Understanding Memory Layout

### Question 1
What happens if you change `[org 0x7C00]` to `[org 0x0000]`?

**Answer:** The assembler will calculate addresses assuming the code starts at 0x0000, but BIOS actually loads it at 0x7C00. This means all memory references will be wrong by 0x7C00 bytes.

### Question 2
Why do we set all segment registers to 0?

**Answer:** In real mode, segments are 64KB chunks of memory. By setting all segments to 0, we ensure that:
- Data segment (DS) points to the same area as our code
- Stack segment (SS) is predictable
- We can access our data without complex segment calculations

## Exercise 2: BIOS Interrupts

### Question 3
What does this code do?
```assembly
mov ah, 0x01
mov cx, 0x2000
int 0x10
```

**Answer:** This sets the cursor shape. Function 01h sets cursor type, and CX=0x2000 means "invisible cursor" (start line = 32, end line = 0).

### Question 4
How would you read a key from the keyboard?

**Answer:**
```assembly
mov ah, 0x00    ; Function 00h = Read character
int 0x16        ; Keyboard interrupt
; AL = ASCII character, AH = scan code
```

## Exercise 3: String Operations

### Question 5
What's the difference between `lodsb` and `mov al, [si]` followed by `inc si`?

**Answer:** They do the same thing, but `lodsb` is:
- More efficient (single instruction)
- Atomic operation
- Clearer intent (string operation)

### Question 6
Why do we use `test al, al` instead of `cmp al, 0`?

**Answer:** Both work, but `test al, al` is:
- Slightly more efficient (no immediate value needed)
- Sets the same flags (ZF, SF, PF)
- Common idiom for testing if register is zero

## Exercise 4: Stack Operations

### Question 7
What's wrong with this function?
```assembly
my_function:
    push ax
    mov ax, 5
    ret
```

**Answer:** It doesn't restore AX before returning. The caller expects AX to be preserved, but it will contain 5 instead of the original value.

### Question 8
What does this code do?
```assembly
pushf
pop ax
```

**Answer:** It copies the flags register (FLAGS) into AX. `pushf` pushes all flags onto the stack, then `pop ax` loads them into AX.

## Exercise 5: Modify the Bootloader

### Challenge 1: Add Colors
Modify the bootloader to print text in different colors.

**Hint:** Change the color value in BX when calling int 0x10:
- 0x0001 = Blue
- 0x0002 = Green  
- 0x0004 = Red
- 0x0007 = White (current)
- 0x000E = Yellow

### Challenge 2: Add Keyboard Input
Modify the bootloader to wait for a key press before halting.

**Solution:**
```assembly
; Add this before the halt_loop:
mov ah, 0x00    ; Read character
int 0x16        ; Wait for key
```

### Challenge 3: Simple Calculator
Create a bootloader that:
1. Prints "Enter first number: "
2. Reads a single digit (0-9)
3. Prints "Enter second number: "
4. Reads another digit
5. Adds them and displays the result

**Hint:** You'll need to:
- Convert ASCII digits to numbers (subtract '0' = 0x30)
- Convert numbers back to ASCII for display
- Use the keyboard interrupt (0x16) to read input

## Exercise 6: Debugging

### Question 9
Your bootloader prints garbage characters. What could be wrong?

**Possible causes:**
1. Wrong segment setup (DS not pointing to data)
2. Wrong org directive
3. Data not null-terminated
4. Wrong BIOS function number

### Question 10
Your bootloader doesn't boot at all. What to check?

**Checklist:**
1. Is it exactly 512 bytes?
2. Does it end with 0xAA55?
3. Is it written to the first sector of the boot device?
4. Are there any syntax errors in assembly?

## Exercise 7: Advanced Concepts

### Question 11
What's the difference between real mode and protected mode?

**Answer:** Real mode:
- 16-bit, 1MB address space
- Direct memory access
- BIOS interrupts available
- No memory protection

Protected mode:
- 32-bit, 4GB address space
- Memory protection
- No BIOS interrupts
- Virtual memory

### Question 12
How would you switch from real mode to protected mode?

**Answer:** (This is complex!)
1. Disable interrupts
2. Load GDT (Global Descriptor Table)
3. Set PE bit in CR0
4. Far jump to flush pipeline
5. Update segment registers

## Practice Projects

### Project 1: Menu Bootloader
Create a bootloader that shows a menu:
```
1. Print hello
2. Show system info
3. Halt system
Enter choice: _
```

### Project 2: Simple OS Loader
Create a bootloader that:
1. Loads a second stage from disk
2. Jumps to the second stage
3. Second stage prints "OS Loaded!"

### Project 3: Memory Explorer
Create a bootloader that:
1. Reads memory at different addresses
2. Displays the values in hex
3. Allows user to navigate with arrow keys

## Testing Tips

1. **Use QEMU first** - Safe and fast for testing
2. **Check size** - Must be exactly 512 bytes
3. **Use debugger** - QEMU has built-in debugger
4. **Test incrementally** - Add features one by one
5. **Backup your work** - Bootloader development can be tricky!

## Common Mistakes

1. **Forgetting the boot signature** (0xAA55)
2. **Wrong org directive** (should be 0x7C00)
3. **Not preserving registers** in functions
4. **Forgetting null terminators** in strings
5. **Wrong BIOS function numbers**
6. **Not handling errors** (disk read failures, etc.)

Remember: Bootloader development is about understanding the hardware at a very low level. Take your time and test everything carefully!
