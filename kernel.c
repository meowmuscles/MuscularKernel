#define SCREEN_WIDTH_IN_CELLS  80
#define SCREEN_HEIGHT_IN_CELLS 25
#define SCREEN_CELL_COUNT      (SCREEN_WIDTH_IN_CELLS * SCREEN_HEIGHT_IN_CELLS)
#define VGA_TEXT_BUFFER_ADDRESS 0xb8000
#define VGA_ATTRIBUTE_GREY_ON_BLACK 0x0700

static volatile unsigned short *vga_text_buffer =
	(volatile unsigned short *)VGA_TEXT_BUFFER_ADDRESS;
static int cursor_position_in_cells;

static void print_character(char character)
{
	if (character == '\n')
		cursor_position_in_cells +=
			SCREEN_WIDTH_IN_CELLS -
			cursor_position_in_cells % SCREEN_WIDTH_IN_CELLS;
	else
		vga_text_buffer[cursor_position_in_cells++] =
			VGA_ATTRIBUTE_GREY_ON_BLACK | (unsigned char)character;

	if (cursor_position_in_cells >= SCREEN_CELL_COUNT)
		cursor_position_in_cells = 0;
}

static void print_string(const char *string)
{
	while (*string)
		print_character(*string++);
}

void kernel_main(void)
{
	int cell_index;

	for (cell_index = 0; cell_index < SCREEN_CELL_COUNT; cell_index++)
		vga_text_buffer[cell_index] = VGA_ATTRIBUTE_GREY_ON_BLACK | ' ';

	print_string("hi\n");

	for (;;)
		__asm__ volatile("hlt");
}
