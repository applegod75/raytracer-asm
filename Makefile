.PHONY: all clean

./build/out.img: ./build/bootloader.bin
	dd if=/dev/zero of=./build/out.img bs=512 count=2880
	dd if=./build/bootloader.bin of=./build/out.img bs=512 count=1
	# dd if=./build/code.bin of=./build/out.img bs=512 seek=1

./build/bootloader.bin: ./boot/bootloader.asm ./build/
	nasm -o ./build/bootloader.bin ./boot/bootloader.asm

./build/:
	mkdir -p build

all: ./build/out.img

clean:
	rm -rf build
