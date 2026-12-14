ENTRY(kernel_entry_point)

SECTIONS {
	. = 1M;
	.text : {
		*(.multiboot_header)
		*(.text)
	}
	.rodata : { *(.rodata*) }
	.data   : { *(.data) }
	.bss    : { *(COMMON) *(.bss) }
}
