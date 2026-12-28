/* The core executable: ROM 0x1000, loaded to 0x80000400 by the boot code.
   asm/core/undefined_*.ld supplies addresses that are not labels. */
SECTIONS
{
    .core 0x80000400 : SUBALIGN(16)
    {
        *entry.o(.text)
        /* zero-padded ROM offsets in the names keep the files in ROM order */
        *(SORT_BY_NAME(.text))
        *ucode_text.o(.data)
        *core.data.o(.data)
        *core.rodata.o(.rodata)
    }
    .bss (NOLOAD) : SUBALIGN(16) { *core.bss.o(.bss) }
    /DISCARD/ : { *(*) }
}
