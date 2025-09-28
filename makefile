CC = x86_64-w64-mingw32-gcc
CC_FLAGS = -nostdlib -Wl,--subsystem,10 -fshort-wchar -mno-red-zone -fno-stack-protector -I/usr/include/efi -I/usr/include/efi/x86_64

IN = src/bootloader.c
OUT = build/Emu/EFI/BOOT/bootx64.efi

QEMU = qemu-system-x86_64
OVMF = /usr/share/ovmf/OVMF.fd

bake:
	${CC} ${CC_FLAGS} -o ${OUT} ${IN}
${QEMU}:
	${QEMU} -bios ${OVMF} -drive file=fat:rw:./build/Emu,format=raw

all: bake ${QEMU}