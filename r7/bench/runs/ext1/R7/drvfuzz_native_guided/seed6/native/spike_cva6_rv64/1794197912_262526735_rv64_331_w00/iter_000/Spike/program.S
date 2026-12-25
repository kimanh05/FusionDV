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
li x13, 0xb6248e07bd17b3e5
li x14, 0xa0c4571b955c1202
li x15, 0x91dc9fd3995218c0
li x16, 0x92228309cc82c93a
li x17, 0x2037c7820c959519
li x18, 0x82cec77d6ab8a9d1
li x19, 0x3a35b589f3854d7d
li x20, 0x3ef556e596885803
li x8, 0x622ae4ab5e747405
fmv.d.x f13, x8
li x8, 0xab148a671463f973
fmv.d.x f14, x8
li x8, 0x1e0b1ddca5340b65
fmv.d.x f15, x8
li x8, 0xdc76084dcf7c86f4
fmv.d.x f16, x8
li x8, 0x623e5a96c244551c
fmv.d.x f17, x8
li x8, 0x24ac8eebe4d86975
fmv.d.x f18, x8
li x8, 0xe8b59ed9a2f2b1f1
fmv.d.x f19, x8
li x8, 0x5357683bd672b026
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14a4310aef2f34b8
sd x10, 0(x9)
li x10, 0xe576345876e374fe
sd x10, 8(x9)
li x10, 0x2c856a5a7981a61f
sd x10, 16(x9)
li x10, 0x9e0f82878a6f609b
sd x10, 24(x9)
li x10, 0x77244c9fc7072e36
sd x10, 32(x9)
li x10, 0xc2e1b788f3a48b76
sd x10, 40(x9)
li x10, 0x24e62f477a5bf604
sd x10, 48(x9)
li x10, 0xb5067fefde2e24a8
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
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
fsub.d f15, f20, f13, rdn
csrrs x17, fflags, x0
fence.i
lui x15, 950272
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fmsub.d f14, f19, f16, f18, rup
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9087451442495569643 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7205735800865842223 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.s f19, f15, dyn
csrrs x18, fflags, x0
mulhsu x16, x18, x20
li x2, 2415919037
c.lwsp x16, 4(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 1929
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add x13, x19, x18
fltq.d x17, f16, f20
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x20, x14, 29
c.li x15, -28
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x18, x14, x19
fcvt.d.lu f18, x17, dyn
csrrs x18, fflags, x0
fcvt.s.w f20, x18, rmm
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x18, -1322
fmul.d f13, f15, f15, rmm
csrrs x18, fflags, x0
li x2, 2415919050
c.lwsp x20, 0(sp)
srai x15, x16, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rdn
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x18
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 1473
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919067
sd x13, 8(x10)
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x19
fcvt.d.l f17, x20, rtz
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, dyn
csrrs x17, fflags, x0
li x20, 3590744675270578290
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x20
divw x20, x14, x19
csrrsi x20, dscratch0, 15
c.lui x17, 0xffff1
fsgnjn.s f18, f17, f17
csrrs x19, fflags, x0
mul x15, x14, x14
c.or x15, x14
li x17, -9223372036854775791
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x20, mcause, x17
fli.d f20, 0.75
csrrs x17, fflags, x0
fcvt.d.s f17, f16
csrrs x19, fflags, x0
froundnx.s f17, f16, rne
csrrs x19, fflags, x0
fmadd.d f14, f19, f14, f17, rdn
csrrs x17, fflags, x0
divw x17, x15, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x14, x13, x20
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x13
fcvt.lu.s x17, f17, rtz
csrrs x19, fflags, x0
fence.i
fmul.s f14, f18, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x12)
divuw x16, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f14, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f16, f20, f18, f20, rtz
csrrs x17, fflags, x0
fence.i
fmin.s f19, f18, f14
csrrs x17, fflags, x0
fence.tso
li x12, 2415919050
sd x20, 1(x12)
fdiv.s f20, f20, f17, rmm
csrrs x16, fflags, x0
c.addiw x16, -17
fsgnjn.s f19, f19, f19
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x20, -238
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
c.ebreak
divuw x19, x19, x15
fminm.d f13, f13, f19
csrrs x16, fflags, x0
fcvt.lu.s x16, f16, dyn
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