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
li x13, 0xe01dee95d7239948
li x14, 0x87fd73b8321578c0
li x15, 0xc4d91ee0aad772ef
li x16, 0xf186c2d808a3f92c
li x17, 0xfeb34a411dad867c
li x18, 0x49c4b27e1762bbc
li x19, 0xf23c0e2433ea4519
li x20, 0x59b61ce57e5ecb35
li x8, 0x8819fe58cb606801
fmv.d.x f13, x8
li x8, 0x638c638303aad9e9
fmv.d.x f14, x8
li x8, 0x2de897515ac05ea8
fmv.d.x f15, x8
li x8, 0x3133a1e80e3773cf
fmv.d.x f16, x8
li x8, 0xc03bca3215690552
fmv.d.x f17, x8
li x8, 0x422f2e43f1ff908
fmv.d.x f18, x8
li x8, 0xbb209d05ae4c485e
fmv.d.x f19, x8
li x8, 0x2fbaa094cfabe327
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3fa88488aceb496
sd x10, 0(x9)
li x10, 0xd36aa51d834ac1b6
sd x10, 8(x9)
li x10, 0x76d22c2ee8a0c432
sd x10, 16(x9)
li x10, 0x4adb40c64f7f1dc5
sd x10, 24(x9)
li x10, 0x438e23ef1e828fe0
sd x10, 32(x9)
li x10, 0x75b8e1ce68e126bb
sd x10, 40(x9)
li x10, 0xfdbbac2b23b76aba
sd x10, 48(x9)
li x10, 0x2ca6367dab8ae560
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
mulhu x13, x20, x16
fsgnjx.d f16, f19, f19
csrrs x18, fflags, x0
li x14, 1606184992186338155
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x14
c.srai x13, 8
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 53
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
li x2, 2415919061
c.sdsp x20, 16(sp)
c.xor x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
sllw x15, x14, x15
c.addw x14, x15
fmul.s f15, f17, f15, rmm
csrrs x17, fflags, x0
fminm.s f15, f15, f17
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f17, 3.0
csrrs x17, fflags, x0
li x2, 2415919072
c.ldsp x14, 8(sp)
li x2, 2415919059
c.swsp x18, 4(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rmm
csrrs x18, fflags, x0
fcvt.wu.d x16, f15, dyn
csrrs x19, fflags, x0
c.ebreak
flt.s x18, f19, f15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x15, x13
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 10(x9)
c.mv x20, x13
fmadd.d f16, f15, f18, f18, rtz
csrrs x18, fflags, x0
li x12, 2415919068
sh x13, 13(x12)
remu x13, x15, x14
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x14
divw x17, x16, x16
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x17
addw x19, x20, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x14, x16, 12
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 3(x9)
fence.i
fsqrt.d f13, f16, dyn
csrrs x19, fflags, x0
fence.i
srai x19, x13, 22
li x15, 1090698588
csrrs x14, dcsr, x15
fsgnjn.s f18, f19, f13
csrrs x15, fflags, x0
fsub.d f19, f18, f18, dyn
csrrs x18, fflags, x0
fltq.s x19, f20, f15
csrrs x15, fflags, x0
li x9, 2415919051
c.sd x13, 0(x9)
fmaxm.d f13, f15, f14
csrrs x18, fflags, x0
fcvt.d.l f20, x17, rup
csrrs x13, fflags, x0
li x2, 2415919063
c.lwsp x20, 16(sp)
fround.s f16, f20, dyn
csrrs x15, fflags, x0
fence.i
fmadd.s f15, f19, f16, f19, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 1(x9)
csrrs x16, fflags, x0
mul x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f20, f20, f14
csrrs x20, fflags, x0
sraiw x19, x17, 26
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 8(x10)
li x9, 2415919054
flw f14, 7(x9)
csrrs x15, fflags, x0
li x2, 2415919043
c.sdsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x13, 27
fence.i
fnmsub.d f16, f14, f13, f16, rup
csrrs x15, fflags, x0
csrrci x20, dpc, 27
fmsub.d f18, f16, f15, f16, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x13
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x20, x14
csrrwi x20, dpc, 19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x19
add x14, x15, x15
fcvt.s.lu f19, x17, dyn
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919045
lh x20, 15(x9)
fcvt.d.s f13, f18
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x14, x19, x20
mul x19, x20, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x16, 1902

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