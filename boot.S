.set MULTIBOOT_MAGIC_NUMBER, 0x1badb002
.set MULTIBOOT_HEADER_FLAGS, 0

.section .multiboot_header
.align 4
.long MULTIBOOT_MAGIC_NUMBER
.long MULTIBOOT_HEADER_FLAGS
.long -(MULTIBOOT_MAGIC_NUMBER + MULTIBOOT_HEADER_FLAGS)

.section .bss
.align 16
.skip 16384
kernel_stack_top:

.section .text
.global kernel_entry_point
kernel_entry_point:
	mov $kernel_stack_top, %esp
	call kernel_main
	cli
halt_forever:
	hlt
	jmp halt_forever
