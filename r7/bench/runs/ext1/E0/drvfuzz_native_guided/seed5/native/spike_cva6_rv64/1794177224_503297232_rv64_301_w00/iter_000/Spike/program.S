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
li x13, 0x5238272e4f2b7475
li x14, 0x388c67e4ecc7e0f2
li x15, 0xb4cfd5146b742982
li x16, 0xb7898ffce07f6f29
li x17, 0x88273320e4980428
li x18, 0xf0b21fa6bc7ddc04
li x19, 0x8bc75d0921510377
li x20, 0x5b7078c9516c22b2
li x8, 0x46369ea82ee7b8a9
fmv.d.x f13, x8
li x8, 0x3b2902e341159491
fmv.d.x f14, x8
li x8, 0x12a67dc326bfc180
fmv.d.x f15, x8
li x8, 0x4a419849f9540e45
fmv.d.x f16, x8
li x8, 0x5c9b0ab241c567c5
fmv.d.x f17, x8
li x8, 0x6ae4c5e4b2bb4a54
fmv.d.x f18, x8
li x8, 0x22df8e0dea94cb56
fmv.d.x f19, x8
li x8, 0xfa78f4891513a974
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa738f59cff5e2f2e
sd x10, 0(x9)
li x10, 0x936e30275921f7ec
sd x10, 8(x9)
li x10, 0xa49a2f3b4467f68
sd x10, 16(x9)
li x10, 0xf9050e0f5ba562c6
sd x10, 24(x9)
li x10, 0x1969f23676138f4e
sd x10, 32(x9)
li x10, 0x77d1ff0e11676d22
sd x10, 40(x9)
li x10, 0xde62c3f77f867e10
sd x10, 48(x9)
li x10, 0x1601fd2681025a94
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x20, fflags, x0
li x9, 2415919069
lhu x14, 13(x9)
fleq.d x19, f14, f18
csrrs x16, fflags, x0
mulw x17, x16, x16
fence.i
fsgnj.s f18, f17, f15
csrrs x13, fflags, x0
divw x17, x14, x13
fsub.d f19, f18, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 339584255 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2754080369 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f16, 0x1.0p-16
csrrs x20, fflags, x0
fence.i
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x15
fmax.s f18, f19, f14
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x13
c.addi x17, -25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 11538746 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1881658272 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slt x18, x14, x18
fclass.s x17, f20
csrrs x16, fflags, x0
fsqrt.d f17, f13, rne
csrrs x14, fflags, x0
fmv.x.w x14, f18
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x20, x15, x19
c.li x14, 29
fence.i
li x2, 2415919060
c.sdsp x19, 0(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x13, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -13
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x20, x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x14
fnmadd.d f17, f13, f19, f18, dyn
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x14, -1949
fltq.s x17, f17, f15
csrrs x17, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x16, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f18, f20, f14, dyn
csrrs x17, fflags, x0
csrrwi x14, mscratch, 26
fsub.d f20, f20, f20, rne
csrrs x19, fflags, x0
fence.tso
fence.i
fence.i
and x16, x18, x20
srli x16, x19, 53
c.addi x17, -20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
srli x15, x20, 51
fmsub.s f15, f18, f13, f18, dyn
csrrs x17, fflags, x0
fmin.d f14, f17, f20
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fli.s f19, 2.5
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919056
c.ldsp x18, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.xor x15, x15
c.addiw x19, -9
div x14, x16, x13
or x20, x20, x15
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x9)
rem x16, x19, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
sltiu x20, x20, -1585
fmsub.s f20, f18, f14, f18, dyn
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x16, 1950
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x8)
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x16
c.and x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, rdn
csrrs x14, fflags, x0
sltu x13, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919037
c.lwsp x18, 16(sp)
fsgnj.d f13, f13, f17
csrrs x14, fflags, x0
divuw x18, x15, x18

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