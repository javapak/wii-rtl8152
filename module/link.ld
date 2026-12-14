/* Same footprint as IOS58's ETH module: code at 0x13aa0000 (< 0x3000 bytes),
 * zero-initialised memory at 0x13aa3000 (< 0xd5c0 bytes). No .data allowed:
 * the code segment is loaded read-only. */
OUTPUT_FORMAT("elf32-bigarm")
OUTPUT_ARCH(arm)
ENTRY(_start)

SECTIONS
{
    . = 0x13aa0000;
    .text : {
        KEEP(*(.init))
        *(.text .text.*)
        *(.glue_7 .glue_7t .vfp11_veneer .v4_bx)
        *(.rodata .rodata.*)
        . = ALIGN(4);
    }
    .data : { *(.data .data.*) }

    . = 0x13aa3000;
    .bss (NOLOAD) : ALIGN(32) {
        __bss_start = .;
        *(.bss .bss.*)
        *(COMMON)
        . = ALIGN(32);
        __bss_end = .;
    }

    /DISCARD/ : { *(.ARM.exidx*) *(.ARM.attributes) *(.comment) }
}

ASSERT(SIZEOF(.data) == 0, "module must not have initialised writable data")
ASSERT(SIZEOF(.text) <= 0x3000, "code does not fit before 0x13aa3000")
ASSERT(__bss_end <= 0x13ab05c0, "bss exceeds the original module's memory")
