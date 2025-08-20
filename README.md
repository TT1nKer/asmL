# Assembly Language Learning Project

A comprehensive collection of assembly language learning materials, including a working bootloader, detailed explanations, and practice exercises.

## 📁 Project Structure

```
asm/
├── assembly_registers.md      # Complete register reference
├── assembly_instructions.md   # Complete instruction reference
├── bootloader.asm            # Working x86 bootloader
├── bootloader_explanation.md # Detailed bootloader tutorial
├── bootloader_practice.md    # Practice exercises and challenges
├── build_bootloader.sh       # Build script for the bootloader
└── README.md                 # This file
```

## 🎯 What You'll Learn

### 1. Assembly Language Fundamentals
- **Registers**: All x86-64 registers and their purposes
- **Instructions**: Complete list of assembly instructions
- **Memory addressing**: How to work with memory
- **Control flow**: Loops, conditionals, and functions

### 2. Bootloader Development
- **Real mode programming**: 16-bit assembly for bootloaders
- **BIOS interrupts**: How to use BIOS services
- **Memory layout**: Understanding the boot process
- **Hardware interaction**: Low-level system programming

### 3. System Programming Concepts
- **Boot process**: How computers start up
- **Memory management**: Segments, addresses, and pointers
- **I/O operations**: Screen output, keyboard input
- **Interrupt handling**: How interrupts work

## 🚀 Getting Started

### Prerequisites
```bash
# Install NASM (Netwide Assembler)
# macOS
brew install nasm

# Ubuntu/Debian
sudo apt-get install nasm

# CentOS/RHEL
sudo yum install nasm

# Install QEMU (for testing)
# macOS
brew install qemu

# Ubuntu/Debian
sudo apt-get install qemu-system-x86

# CentOS/RHEL
sudo yum install qemu-system-x86
```

### Building and Testing the Bootloader
```bash
# Make the build script executable
chmod +x build_bootloader.sh

# Build the bootloader
./build_bootloader.sh

# Test in QEMU
qemu-system-x86_64 -fda bootloader.img
```

## 📚 Learning Materials

### 1. Assembly Registers Reference (`assembly_registers.md`)
Complete reference of all x86-64 registers:
- General purpose registers (RAX, RBX, RCX, RDX, etc.)
- Segment registers (DS, ES, SS, CS)
- Special purpose registers (RIP, RFLAGS)
- Register usage conventions
- Flag register details

### 2. Assembly Instructions Reference (`assembly_instructions.md`)
Comprehensive list of assembly instructions:
- Data movement (MOV, LEA, PUSH, POP)
- Arithmetic (ADD, SUB, MUL, DIV)
- Logical (AND, OR, XOR, NOT)
- Control flow (JMP, CALL, RET, conditional jumps)
- String operations (MOVSB, STOSB, LODSB)
- System instructions (INT, SYSCALL)
- And many more...

### 3. Bootloader Tutorial (`bootloader_explanation.md`)
Detailed explanation of the bootloader:
- How booting works
- Memory layout and addressing
- BIOS interrupts explained
- Step-by-step code analysis
- Real mode vs protected mode

### 4. Practice Exercises (`bootloader_practice.md`)
Hands-on exercises to reinforce learning:
- Memory layout questions
- BIOS interrupt practice
- String operation challenges
- Bootloader modification exercises
- Debugging scenarios

## 🔧 The Bootloader

### Features
- **Simple and educational**: Easy to understand and modify
- **Well-commented**: Every instruction explained
- **Working example**: Actually boots and runs
- **Standard compliant**: Follows x86 bootloader standards

### What it does
1. Initializes system segments
2. Clears the screen
3. Prints "Hello from Bootloader!"
4. Prints "System halted..."
5. Halts the CPU

### Code Structure
```assembly
[org 0x7C00]        ; BIOS loads us here
[bits 16]           ; 16-bit real mode

start:
    ; Initialize segments
    ; Clear screen
    ; Print messages
    ; Halt system
```

## 🎓 Learning Path

### Beginner Level
1. Read `assembly_registers.md` - Understand registers
2. Read `assembly_instructions.md` - Learn basic instructions
3. Build and test the bootloader
4. Try the practice exercises

### Intermediate Level
1. Modify the bootloader to add features
2. Add keyboard input functionality
3. Create a simple menu system
4. Experiment with different BIOS interrupts

### Advanced Level
1. Create a two-stage bootloader
2. Add disk reading capabilities
3. Implement a simple file system
4. Create a minimal operating system

## 🛠️ Development Tools

### Required Tools
- **NASM**: Netwide Assembler for x86
- **QEMU**: Virtual machine for testing
- **Git**: Version control

### Optional Tools
- **GDB**: Debugger for assembly code
- **Hex editor**: For examining binary files
- **VirtualBox/VMware**: Alternative testing environment

## 📖 Key Concepts Covered

### Assembly Language
- Register usage and conventions
- Memory addressing modes
- Instruction syntax and semantics
- Control flow and functions
- Stack operations

### System Programming
- Boot process and BIOS
- Real mode programming
- Interrupt handling
- Memory management
- Hardware interaction

### Bootloader Development
- Boot sector requirements
- BIOS interrupt usage
- Memory layout understanding
- Error handling
- Testing and debugging

## 🤝 Contributing

Feel free to contribute to this learning project:
- Add more examples
- Improve explanations
- Create additional exercises
- Fix any errors you find

## 📄 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

- IBM PC BIOS specification
- Ralf Brown's Interrupt List
- OSDev Wiki community
- x86 assembly community

## 🔗 Useful Resources

- [OSDev Wiki](https://wiki.osdev.org/)
- [Ralf Brown's Interrupt List](http://www.ctyme.com/rbrown.htm)
- [NASM Documentation](https://www.nasm.us/doc/)
- [x86 Assembly Guide](https://www.cs.virginia.edu/~evans/cs216/guides/x86.html)

---

**Happy Learning! 🎉**

Start with the registers and instructions references, then move on to the bootloader tutorial. Don't forget to practice with the exercises!
