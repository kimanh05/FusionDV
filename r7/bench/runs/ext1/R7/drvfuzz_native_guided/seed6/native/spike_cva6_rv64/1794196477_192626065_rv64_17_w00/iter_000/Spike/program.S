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
li x13, 0x70b5e28ba7d2585e
li x14, 0x4913f707b0d76c74
li x15, 0x9559ec50c5ba30d5
li x16, 0xc31c3b2c6f1ac19e
li x17, 0x3251ea138907b18e
li x18, 0x33da66a7bea16f73
li x19, 0xdb37b28109e490bd
li x20, 0x3823eebd3c090996
li x8, 0x76f0288d64c21bd1
fmv.d.x f13, x8
li x8, 0x331010c7047a3bc8
fmv.d.x f14, x8
li x8, 0x8da66e8dc26e8f4e
fmv.d.x f15, x8
li x8, 0x9024673f5e750534
fmv.d.x f16, x8
li x8, 0xebd5ae83dff3eaee
fmv.d.x f17, x8
li x8, 0xa81ed4debae03a4a
fmv.d.x f18, x8
li x8, 0xd2c0726248dee527
fmv.d.x f19, x8
li x8, 0x13cb7de2fd7224ff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfa53d673d01eca2e
sd x10, 0(x9)
li x10, 0xbad82d977e46cfc6
sd x10, 8(x9)
li x10, 0x41e960d97c183d6e
sd x10, 16(x9)
li x10, 0x269a65ce5c70a0c4
sd x10, 24(x9)
li x10, 0x319c02a3a3a04adb
sd x10, 32(x9)
li x10, 0xa520deab057cad30
sd x10, 40(x9)
li x10, 0x98a30218d07f0179
sd x10, 48(x9)
li x10, 0x8ef1817245d5d0e9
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
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x16, x20
fcvt.s.d f19, f14, rne
csrrs x19, fflags, x0
mulw x20, x17, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rmm
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x17, -1920642509253293350
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch0, x17
li x2, 2415919071
c.sdsp x19, 8(sp)
remw x13, x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x15, x14
fence.i
fsgnjx.s f14, f13, f15
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f20, x19, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 3(x9)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x16, -1107
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f13, f13, f15
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
fsgnj.d f17, f17, f14
csrrs x15, fflags, x0
divuw x15, x18, x17
fmul.d f18, f13, f18, rmm
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x14, x20, -840
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x20, x13, -1168
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x16, x20, 54
fence.i
fcvt.s.d f20, f15, rdn
csrrs x14, fflags, x0
divuw x14, x19, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 3
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 14
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x18, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 400192771 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1876155207 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
li x9, 2415919049
c.sw x13, 4(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
froundnx.d f18, f18, rtz
csrrs x18, fflags, x0
srliw x19, x20, 4
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x16
andi x19, x19, 1699
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f15, f16, f20
csrrs x16, fflags, x0
fadd.s f13, f18, f13, dyn
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, dyn
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 7(x10)
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x14, fflags, x0
li x8, 2415919056
lb x16, 4(x8)
li x2, 2415919043
c.swsp x19, 16(sp)
fmadd.d f15, f18, f18, f15, rup
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rup
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x10)
c.mv x20, x16
c.nop
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 4(x10)
fcvt.l.d x13, f16, rtz
csrrs x15, fflags, x0
divw x16, x18, x13
fcvtmod.w.d x19, f20, rtz
csrrs x20, fflags, x0
sltiu x18, x16, -583
fcvt.lu.d x15, f19, rdn
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rne
csrrs x17, fflags, x0
li x14, 6823362394308124914
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch0, x14
li x9, 2415919033
lh x19, 1(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x9, 2415919037
lwu x19, 14(x9)
mulh x16, x16, x19
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 9(x9)
csrrs x14, fflags, x0
fence.i
fltq.s x17, f17, f14
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 56
li x10, 2415919055
fld f15, 1(x10)
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1090693204
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x18, dcsr, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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