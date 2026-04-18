rm -f boot.img

nasm -f bin boot.asm -o boot.bin
nasm -f bin kernel.asm -o kernel.bin

dd if=/dev/zero of=boot.img bs=512 count=2880

dd if=boot.bin of=boot.img conv=notrunc

dd if=kernel.bin of=boot.img seek=1 conv=notrunc