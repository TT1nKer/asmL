#!/bin/bash

# Bootloader Build Script
# This script assembles the bootloader and creates a bootable disk image

echo "=== Bootloader Build Script ==="

# Check if NASM is installed
if ! command -v nasm &> /dev/null; then
    echo "Error: NASM (Netwide Assembler) is not installed."
    echo "Please install NASM first:"
    echo "  macOS: brew install nasm"
    echo "  Ubuntu/Debian: sudo apt-get install nasm"
    echo "  CentOS/RHEL: sudo yum install nasm"
    exit 1
fi

echo "✓ NASM found"

# Assemble the bootloader
echo "Assembling bootloader.asm..."
nasm -f bin bootloader.asm -o bootloader.bin

if [ $? -eq 0 ]; then
    echo "✓ Bootloader assembled successfully"
else
    echo "✗ Assembly failed"
    exit 1
fi

# Check the size of the bootloader
size=$(stat -f%z bootloader.bin 2>/dev/null || stat -c%s bootloader.bin 2>/dev/null)
echo "Bootloader size: $size bytes"

if [ $size -ne 512 ]; then
    echo "⚠ Warning: Bootloader is not exactly 512 bytes (should be 512)"
    echo "This might cause issues with some boot methods"
fi

# Create a disk image (1.44MB floppy disk size)
echo "Creating disk image..."
dd if=/dev/zero of=bootloader.img bs=1024 count=1440 2>/dev/null

# Write bootloader to the beginning of the image
dd if=bootloader.bin of=bootloader.img conv=notrunc 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✓ Disk image created: bootloader.img"
else
    echo "✗ Failed to create disk image"
    exit 1
fi

# Show file information
echo ""
echo "=== File Information ==="
ls -la bootloader.*

echo ""
echo "=== Next Steps ==="
echo "1. Test in QEMU (recommended):"
echo "   qemu-system-x86_64 -fda bootloader.img"
echo ""
echo "2. Test in VirtualBox:"
echo "   - Create new VM"
echo "   - Add bootloader.img as floppy disk"
echo "   - Boot from floppy"
echo ""
echo "3. Test on real hardware (BE CAREFUL!):"
echo "   - Write to USB drive: sudo dd if=bootloader.img of=/dev/sdX bs=4M"
echo "   - Replace /dev/sdX with your USB device"
echo "   - Boot from USB"
echo ""
echo "⚠ WARNING: Be very careful when writing to real hardware!"
echo "   Make sure you're writing to the correct device!"

# Optional: Check if QEMU is available
if command -v qemu-system-x86_64 &> /dev/null; then
    echo ""
    echo "QEMU is available. Would you like to test the bootloader now? (y/n)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        echo "Starting QEMU..."
        qemu-system-x86_64 -fda bootloader.img
    fi
else
    echo ""
    echo "QEMU not found. Install it to test the bootloader:"
    echo "  macOS: brew install qemu"
    echo "  Ubuntu/Debian: sudo apt-get install qemu-system-x86"
    echo "  CentOS/RHEL: sudo yum install qemu-system-x86"
fi
