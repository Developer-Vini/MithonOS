[BITS 16]
[ORG 0x7C00]

%define KERNELSEGMENT 0x1000
%define KERNELOFFSET 0x0000

jmp short BootMain 
nop

OEMIndentifier                  db "MSDOS5 0"
BytesPerSector                  dw 512
SectorsPerCluster               db 1
ReservedSectors                 dw 32
FatCount                        db 2
RootDirectoryEntriesCount       dw 0
TotalSectors16                  dw 0
MediaDescriptor                 db 0f8h
SectorsPerFat16                 dw 0

; 0x18
SectorsPerTrack                 dw 63
NumberOfHeads                   dw 255
HiddenSectors                   dd 0
TotalSectors32                  dd 65536

; FAT32

;0x24
SectorPerFat                    dw 512
MirroringFlags                  dw 0
FatVersion                      dw 0
RootDirectoryCluster            dd 2
FileSystemInfoSector            dw 1
BackupBootSector                dw 6
times 12                        db 0

;Extended Boot Record

BootDrive                       db 80h
NtFlags                         db 0
ExtendedBootSignature           db 29h
VolumeSerialNumber              dd "123456789"
VolumeLabel                     db "Bootloader"
FileSystemType                  db "FAT32   "

;string: db "Hello, World!", 0x00

BootMain: 
        cli 
        xor ax, ax
        mov ds, ax
        mov es, ax
        mov sp, 0x7C00
        mov ss, ax
        sti

        mov [BootDiskNumber], dl

        jmp ReadRootDir 

KernelBIN db "KERNEL  BIN"
; 8 chars + 3 chars
KernelCluster dw 0x00
%include "BootLoader/fat.asm"

times 510 - ($ - $$) db 0x00
dw 0xAA55
