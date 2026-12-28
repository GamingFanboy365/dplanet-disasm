/* Each section sits at VMA 0; tools/build_dlls.py lays them out in the file. */
SECTIONS
{
    .hdr    0 : { *(.hdr) }
    .code   0 : { *(.code) }
    .gotrel 0 : { *(.gotrel) }
    .ro     0 : { *(.ro) }
    .dat    0 : { *(.dat) }
    .zero   0 : { *(.zero) }
    __hdr_size    = SIZEOF(.hdr);
    __rodata_file = SIZEOF(.hdr) + SIZEOF(.code);
    __data_file   = __rodata_file + SIZEOF(.gotrel) + SIZEOF(.ro);
    /* GOT values are relative to the start of .code */
    __got_rodata  = SIZEOF(.code) + SIZEOF(.gotrel);
    __got_data    = __got_rodata + SIZEOF(.ro);
    __got_bss     = __got_data + SIZEOF(.dat);
    _gp           = SIZEOF(.code);
    /DISCARD/ : { *(*) }
}
