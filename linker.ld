/* SPLATSTORM X - Memory Layout (18 LOC) */
/* PS2 EE memory map for minimal footprint */

ENTRY(_start)

MEMORY {
    ram : ORIGIN = 0x00100000, LENGTH = 30M
    vu0 : ORIGIN = 0x11000000, LENGTH = 4K  
    vu1 : ORIGIN = 0x11004000, LENGTH = 16K
}

SECTIONS {
    .text : { *(.text) } > ram
    .data : { *(.data) } > ram  
    .bss  : { *(.bss)  } > ram
    
    .vudata : {
        splatstorm_x_vu0_start = .;
        *(splatstorm_x_vu0)
        splatstorm_x_vu0_end = .;
        splatstorm_x_vu1_start = .;
        *(splatstorm_x_vu1) 
        splatstorm_x_vu1_end = .;
    } > ram
}