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
li x13, 0xe27a309762dc69e4
li x14, 0x84a5a57233ad06b2
li x15, 0x84800bce72aa8e35
li x16, 0x7ad257a3e74e1ef0
li x17, 0x8b1cb18e6614af10
li x18, 0x55fe46cb12896cbf
li x19, 0xd97188a57acb237b
li x20, 0x3546aa6001519f4c
li x8, 0x528e7062be685686
fmv.d.x f13, x8
li x8, 0xd53ee7fdf1c650cf
fmv.d.x f14, x8
li x8, 0xdea7171283b32269
fmv.d.x f15, x8
li x8, 0xcee2c58a1053ea33
fmv.d.x f16, x8
li x8, 0xa2129bf9f0c0b2a3
fmv.d.x f17, x8
li x8, 0x9f855dbcef0cdf6
fmv.d.x f18, x8
li x8, 0xf641ca71a065e140
fmv.d.x f19, x8
li x8, 0x7f3e448321860d0e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8575dbf34995c165
sd x10, 0(x9)
li x10, 0x6d1269dcb36848ba
sd x10, 8(x9)
li x10, 0xeff23b33b5e57bdc
sd x10, 16(x9)
li x10, 0x75f01db4797e5d49
sd x10, 24(x9)
li x10, 0x67046466b14452a
sd x10, 32(x9)
li x10, 0x380a2fb342bec231
sd x10, 40(x9)
li x10, 0x4cda5bbc16a5b22e
sd x10, 48(x9)
li x10, 0xa041ccd9e195785d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
sub x15, x17, x14
fcvt.l.s x17, f19, rne
csrrs x20, fflags, x0
fmadd.s f17, f18, f13, f20, rmm
csrrs x15, fflags, x0
mulw x14, x20, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x15
fmaxm.d f20, f15, f19
csrrs x14, fflags, x0
fmv.w.x f15, x16
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x15
froundnx.s f16, f15, rtz
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x2, 2415919044
c.lwsp x17, 12(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x16
fcvt.d.lu f16, x20, dyn
csrrs x19, fflags, x0
fence.i
fleq.d x17, f18, f19
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, -19
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x18, x17, x20
fence ir, i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fence.i
fence.i
fcvt.d.wu f19, x13
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x19
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 9(x12)
li x20, 7065609033569606236
csrrw x17, dpc, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
fence.i
divw x14, x17, x19
fround.s f19, f15, rne
csrrs x17, fflags, x0
slliw x13, x14, 22
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
slt x18, x15, x16
c.nop
mulh x13, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2532881443 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sra x17, x16, x19
remw x17, x17, x17
divuw x20, x20, x15
mulw x16, x13, x20
fcvt.s.wu f13, x18, rne
csrrs x13, fflags, x0
ori x17, x13, -449
mul x17, x20, x16
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
subw x15, x15, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x19
csrrci x20, dcsr, 31
fence.i
fcvt.w.s x20, f17, rup
csrrs x19, fflags, x0
c.li x14, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919057
c.swsp x20, 12(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x18, x18
fdiv.s f14, f16, f16, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f16, f14, f14, rtz
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 2(x12)
csrrs x20, fflags, x0
fence.i
fcvt.w.s x13, f19, rne
csrrs x14, fflags, x0
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
fround.d f16, f13, rdn
csrrs x17, fflags, x0
fadd.s f18, f17, f19, rmm
csrrs x14, fflags, x0
fence.i
fmadd.d f16, f14, f14, f13, dyn
csrrs x20, fflags, x0
fence ow, rw
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 54
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x20, x15
c.add x19, x17
c.add x14, x14
c.li x20, 20
li x20, 2
csrrs x15, fflags, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x13, x13, 1014
fcvt.wu.d x15, f14, dyn
csrrs x19, fflags, x0
fleq.d x13, f18, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 10(x12)
li x10, 2415919047
fsd f20, 5(x10)
csrrs x17, fflags, x0
fcvt.d.l f15, x18, rne
csrrs x16, fflags, x0
srliw x19, x14, 11
fcvt.l.d x20, f18, rup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
flt.s x17, f18, f13
csrrs x20, fflags, x0
fsgnjx.d f15, f15, f16
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -17
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x15, x13, 33
fence.i
fcvt.l.d x19, f14, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919037
lh x13, 7(x12)
li x8, 2415919037
sd x18, 15(x8)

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