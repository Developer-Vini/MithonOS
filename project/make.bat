nasm -fbin Bootloader/boot.asm -o miOS.img

qemu-system-i386 -drive format=raw,file="miOs.img"