KERNEL_CFLAGS = -m32 -ffreestanding -fno-pie -fno-stack-protector -nostdlib -O2 -Wall
KERNEL_IMAGE  = kernel.elf

$(KERNEL_IMAGE): boot.o kernel.o linker.ld
	ld -m elf_i386 -z noexecstack -T linker.ld -o $@ boot.o kernel.o

%.o: %.S
	gcc $(KERNEL_CFLAGS) -c $< -o $@

%.o: %.c
	gcc $(KERNEL_CFLAGS) -c $< -o $@

run: $(KERNEL_IMAGE)
	qemu-system-i386 -kernel $(KERNEL_IMAGE)

clean:
	rm -f *.o $(KERNEL_IMAGE)
