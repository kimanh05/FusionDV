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
li x13, 0x16898a0f5bc6971e
li x14, 0x7f0daa85f11eee90
li x15, 0xd64037df42c86355
li x16, 0x1215ff396171b49c
li x17, 0x34c2ba50ddc9381e
li x18, 0x8d75ce80d85f2113
li x19, 0x6b97337b6091271d
li x20, 0x2a502b830c762ef4
li x8, 0x86a0d4b5a46927de
fmv.d.x f13, x8
li x8, 0x2bec6ca9a61dcdca
fmv.d.x f14, x8
li x8, 0x130bf6fbd31f423
fmv.d.x f15, x8
li x8, 0xd53e8d364418e3a7
fmv.d.x f16, x8
li x8, 0x11925c540f663f74
fmv.d.x f17, x8
li x8, 0x3f51aca423e1920a
fmv.d.x f18, x8
li x8, 0xa69f034eff1a96bd
fmv.d.x f19, x8
li x8, 0x22083ea5f109322
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd22d02842d41126e
sd x10, 0(x9)
li x10, 0x60cbc29a92199437
sd x10, 8(x9)
li x10, 0xc9653f72fce2d5b7
sd x10, 16(x9)
li x10, 0x85fc5738de68c49e
sd x10, 24(x9)
li x10, 0xeb744a6f7b3866ad
sd x10, 32(x9)
li x10, 0x9a674c2c5dd4121c
sd x10, 40(x9)
li x10, 0x8660fce15a4fa057
sd x10, 48(x9)
li x10, 0x2a83305d1e644cfe
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 40
mulhsu x20, x15, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x12, 2415919044
ld x20, 8(x12)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x16, f18, rup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x17
c.lui x14, 0xfffff
fli.d f14, 0.625
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 4
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x20, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x16, fflags, x0
fmaxm.s f15, f19, f17
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 14(x9)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x10)
csrrs x18, fflags, x0
c.srli x14, 51
fence.i
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x19
fclass.s x17, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919058
c.ld x15, 0(x12)
fcvt.s.w f14, x20, dyn
csrrs x13, fflags, x0
addiw x16, x18, 348
li x11, 2415919035
lw x18, 1(x11)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 9(x9)
csrrs x14, fflags, x0
fleq.s x18, f18, f20
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f18, min
csrrs x19, fflags, x0
mulhsu x13, x20, x20
fround.d f13, f18, dyn
csrrs x13, fflags, x0
sll x17, x14, x18
mulhu x16, x16, x17
csrrwi x13, fflags, 12
c.sub x15, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x18
xori x14, x20, -384
fence.i
fence.i
divuw x16, x19, x14
fcvt.lu.s x20, f13, rtz
csrrs x17, fflags, x0
fmadd.s f20, f19, f17, f15, dyn
csrrs x20, fflags, x0
fence ior, o
li x9, 2415919070
c.sd x14, 16(x9)
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 8322572535636752180
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x15, dpc, x14
fli.d f18, 0.625
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775781
csrrc x17, mcause, x19
c.addi x15, -11
li x9, 2415919041
fsd f14, 5(x9)
csrrs x19, fflags, x0
fleq.d x18, f19, f18
csrrs x17, fflags, x0
fmadd.s f19, f20, f16, f20, rdn
csrrs x18, fflags, x0
li x2, 2415919033
c.sdsp x14, 16(sp)
li x9, 2415919059
fsd f20, 16(x9)
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 27
csrrs x18, fflags, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 40
fence ir, orw
mulh x20, x14, x20
fli.s f19, 128.0
csrrs x20, fflags, x0
fence.i
c.lui x18, 0xffff2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x17
fcvt.d.lu f18, x17, rup
csrrs x16, fflags, x0
fence.i
fmaxm.d f17, f13, f14
csrrs x18, fflags, x0
fnmadd.s f13, f15, f15, f14, rtz
csrrs x13, fflags, x0
fsqrt.d f18, f13, dyn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 25
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x15, fflags, x0
c.lui x14, 0xffff5
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x15, -463
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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