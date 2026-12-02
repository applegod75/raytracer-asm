.PHONY: all clean

./build/out.img: ./build/bootloader.bin ./build/raytracer.bin
	dd if=/dev/zero of=./build/out.img bs=512 count=2880
	dd if=./build/bootloader.bin of=./build/out.img bs=512 count=1 conv=notrunc
	dd if=./build/raytracer.bin of=./build/out.img bs=512 seek=1 count=2 conv=notrunc

./build/bootloader.bin: ./boot/bootloader.asm ./build/
	nasm -o ./build/bootloader.bin ./boot/bootloader.asm

./build/raytracer.bin: ./raytracer/raytracer.asm ./raytracer/vec3.asm
	nasm -I ./raytracer/ -o ./build/raytracer.bin ./raytracer/raytracer.asm

./build/:
	mkdir -p build

all: ./build/out.img

clean:
	rm -rf build
