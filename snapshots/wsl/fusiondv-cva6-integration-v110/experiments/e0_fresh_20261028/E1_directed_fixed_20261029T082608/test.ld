
OUTPUT_ARCH(riscv)
ENTRY(_start)

MEMORY {
    RAM (rwx) : ORIGIN = 0x80000000, LENGTH = 16M
}

SECTIONS {
    . = ORIGIN(RAM);

    .text : {
        KEEP(*(.text.init))
        *(.text .text.*)
    } > RAM

    .rodata : {
        *(.rodata .rodata.*)
    } > RAM

    . = ALIGN(8);

    .data : {
        *(.data .data.*)
    } > RAM

    .bss (NOLOAD) : {
        *(.bss .bss.*)
        *(COMMON)
    } > RAM

    . = 0x80004000;

    .tohost : {
        KEEP(*(.tohost))
    } > RAM
}

ASSERT(ADDR(.tohost) == 0x80004000, "Invalid tohost address")
