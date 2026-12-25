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
li x13, 0x58f1c1dfbb6bc9e5
li x14, 0x85062c6025fcb7f4
li x15, 0x5f1270cf7b288af5
li x16, 0x7d728a34730bc4f
li x17, 0xba285fd6ad3e615e
li x18, 0x83dcb1ded32a6fda
li x19, 0x1cce76bef9efa656
li x20, 0x569972e8f0718ac4
li x8, 0x6048386ca46be91d
fmv.d.x f13, x8
li x8, 0xccab3311259d1bce
fmv.d.x f14, x8
li x8, 0x16f2d6b4d4287977
fmv.d.x f15, x8
li x8, 0x35a5e92e95f6a00a
fmv.d.x f16, x8
li x8, 0x50f9f14761362bb3
fmv.d.x f17, x8
li x8, 0x14eebc9dcad99c18
fmv.d.x f18, x8
li x8, 0x49f068c484947c54
fmv.d.x f19, x8
li x8, 0xdb71244c66759244
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53b6e81b98bd6e0b
sd x10, 0(x9)
li x10, 0xc29b4f3457bfa270
sd x10, 8(x9)
li x10, 0x62f1f1d31346c4d3
sd x10, 16(x9)
li x10, 0x68932162cd268d12
sd x10, 24(x9)
li x10, 0x70541c8f0f9f2f7f
sd x10, 32(x9)
li x10, 0x89ed173b32b57695
sd x10, 40(x9)
li x10, 0x6af5a68f349be903
sd x10, 48(x9)
li x10, 0x790616bb9322212
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7f800000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0xffffffffff800001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffffff800000
fmv.d.x f19, x8
li x8, 0xdb71244c66759244
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x8fffffa9
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x10
li x14, 0x85062c6025fcb7f4
li x15, 0x0
li x16, 0xffffffffffffffff
li x17, 0x8000000000000000
li x18, 0x10
li x19, 0xffffffffffffffff
li x20, 0x10
fsqrt.s f15, f13, dyn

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