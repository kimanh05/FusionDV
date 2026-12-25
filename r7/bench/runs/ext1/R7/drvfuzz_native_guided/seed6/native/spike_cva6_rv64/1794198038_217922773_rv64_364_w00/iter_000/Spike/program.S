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
li x13, 0x4c232be080a9859e
li x14, 0x5da749a5cb391c26
li x15, 0xf9bb73eeb9234405
li x16, 0x4b726e5788f7d0c5
li x17, 0xa05dfb4bf54b6623
li x18, 0x8817dce240fe0cb2
li x19, 0x27c198cc1eab4b68
li x20, 0x416c02ea9e46c458
li x8, 0xb3df089ba0879728
fmv.d.x f13, x8
li x8, 0xc0ebbdeebd263257
fmv.d.x f14, x8
li x8, 0xdae06ff8cf075064
fmv.d.x f15, x8
li x8, 0x3a9be70cd415cefc
fmv.d.x f16, x8
li x8, 0x63f0e19121ad0350
fmv.d.x f17, x8
li x8, 0x897d4cbe0932d7
fmv.d.x f18, x8
li x8, 0xa78bae7c32d6b004
fmv.d.x f19, x8
li x8, 0x86ab0b13986c9481
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcee68686453f06c5
sd x10, 0(x9)
li x10, 0x8ee36e9ac3fa0b44
sd x10, 8(x9)
li x10, 0x68cd1fbbbd205d1c
sd x10, 16(x9)
li x10, 0xc0aaf26980277441
sd x10, 24(x9)
li x10, 0x3b9fe33c5c2e544d
sd x10, 32(x9)
li x10, 0xb47c80e995452f6a
sd x10, 40(x9)
li x10, 0xfa11f6d5e0787f12
sd x10, 48(x9)
li x10, 0xd97e9bd52a15498f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x19, x18
mulw x18, x20, x13
fmv.d.x f20, x13
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x18
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
xori x18, x13, -232
fsub.d f14, f18, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
li x2, 2415919061
c.sdsp x14, 0(sp)
fsqrt.s f15, f19, rmm
csrrs x14, fflags, x0
fence.i
fclass.d x14, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x17
c.li x13, -14
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 11(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x17, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 12(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltiu x19, x17, -1919
fmin.s f13, f17, f17
csrrs x20, fflags, x0
lui x13, 598016
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919059
sw x19, 14(x11)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x12, 2415919043
c.sw x15, 16(x12)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 16(x12)
slt x16, x18, x15
li x13, 8220498281810929477
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval2, x13
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x14
c.slli x19, 56
fmaxm.s f16, f19, f14
csrrs x18, fflags, x0
c.ebreak
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fleq.s x15, f13, f16
csrrs x14, fflags, x0
flt.s x15, f13, f20
csrrs x19, fflags, x0
c.nop
fmv.d.x f15, x13
csrrs x14, fflags, x0
li x17, 10
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x17
fli.d f17, 0x1.0p-15
csrrs x20, fflags, x0
li x12, 2415919039
fld f16, 11(x12)
csrrs x19, fflags, x0
c.addi16sp sp, 16
remw x20, x20, x13
fence.tso
srliw x13, x20, 10
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x15
fence.i
li x2, 2415919053
c.swsp x14, 12(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, dyn
csrrs x20, fflags, x0
fcvt.s.l f16, x20, rup
csrrs x13, fflags, x0
fleq.s x14, f20, f13
csrrs x19, fflags, x0
c.srli x13, 42
mulhsu x17, x18, x13
c.slli x16, 33
c.ebreak
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x17, 36
fsgnj.s f17, f13, f17
csrrs x15, fflags, x0
fsgnjx.d f16, f14, f19
csrrs x19, fflags, x0
li x2, 2415919052
c.lwsp x13, 8(sp)
fcvt.d.s f16, f20
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x17
fsqrt.d f16, f14, dyn
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x17, f14, f16
csrrs x14, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x8)
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x17, x18
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 6(x9)
csrrs x13, fflags, x0
feq.d x15, f16, f15
csrrs x17, fflags, x0
fence.i
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rdn
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
fnmadd.d f14, f17, f13, f14, rtz
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rmm
csrrs x17, fflags, x0
fence.i
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x13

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