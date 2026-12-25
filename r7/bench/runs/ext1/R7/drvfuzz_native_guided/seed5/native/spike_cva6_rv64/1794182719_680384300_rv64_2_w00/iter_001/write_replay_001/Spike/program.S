    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0xe452e308a983fadb
li x14, 0xd25f314c95c6fc2e
li x15, 0x38d00bd119838b77
li x16, 0x35f4ed968318b698
li x17, 0x55af54da5b19b392
li x18, 0xbd139d7a454a90ef
li x19, 0xe776428dcd3fc58c
li x20, 0xc392793dd52b2162
li x8, 0xe68bee4a815140f5
fmv.d.x f13, x8
li x8, 0xa0234e2558cd656d
fmv.d.x f14, x8
li x8, 0x6fb9d3aec697f748
fmv.d.x f15, x8
li x8, 0xaf8cf9ea17035da2
fmv.d.x f16, x8
li x8, 0xf3e4700c4c90c3d1
fmv.d.x f17, x8
li x8, 0x1d9e5958ca9b2bf2
fmv.d.x f18, x8
li x8, 0x69df3aa30e779e17
fmv.d.x f19, x8
li x8, 0xf441e7d2e0ac2e09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3524e683ad07ed07
sd x10, 0(x9)
li x10, 0xc9d4d6678034ef90
sd x10, 8(x9)
li x10, 0xca35b046963d685e
sd x10, 16(x9)
li x10, 0xadd6462c5f41e418
sd x10, 24(x9)
li x10, 0x86452932e4252f85
sd x10, 32(x9)
li x10, 0x7b068a1c351f80c3
sd x10, 40(x9)
li x10, 0xebf2d14fea99b94b
sd x10, 48(x9)
li x10, 0xae943d71fcc09a78
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xfff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff67975687
fmv.d.x f15, x8
li x8, 0xb66c6c78696c4bf6
fmv.d.x f16, x8
li x8, 0xffffffff3344f435
fmv.d.x f17, x8
li x8, 0xc3e0000000000000
fmv.d.x f18, x8
li x8, 0xffffffff0b2694da
fmv.d.x f19, x8
li x8, 0x1fe5e92af726d8af
fmv.d.x f20, x8
li x8, 0x1fe5e92af726d8af
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffc4
li x13, 0x11
li x14, 0xffffffffff800000
li x15, 0xaaaaaaaaaaaaaaaa
li x16, 0x11
li x17, 0xffffffffffffffef
li x18, 0x11
li x19, 0xffffffffffffffff
li x20, 0xaaaaaaaaaaaaaaaa
fdiv.d f17, f16, f20, dyn # Post data-sensitive cleanup

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will actually adjust mepc to skip this spot


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096
    

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0