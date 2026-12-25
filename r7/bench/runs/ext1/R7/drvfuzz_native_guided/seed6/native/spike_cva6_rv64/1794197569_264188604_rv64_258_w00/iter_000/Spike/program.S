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
li x13, 0x8114d4301aacf528
li x14, 0x10423ec06591007d
li x15, 0x8f649d6ac2eb3792
li x16, 0x9ef41559ee10b7f4
li x17, 0x629f02655d2906fe
li x18, 0x5d6a349dedf25f8d
li x19, 0x77d35b98ce69c3b3
li x20, 0x4677acc4e405edd7
li x8, 0x6a390dea98a38476
fmv.d.x f13, x8
li x8, 0xe6fceabea5073a97
fmv.d.x f14, x8
li x8, 0x3bdd73cee9d9c6a
fmv.d.x f15, x8
li x8, 0x11e7bb3b2bdce1d0
fmv.d.x f16, x8
li x8, 0x3a455e4c4e733761
fmv.d.x f17, x8
li x8, 0xccf7b25bed66acb8
fmv.d.x f18, x8
li x8, 0x396288a9d23cf797
fmv.d.x f19, x8
li x8, 0xda245e5bdda485a0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x839aa7fbf3d8003c
sd x10, 0(x9)
li x10, 0xeb0ddb82d37e3f9c
sd x10, 8(x9)
li x10, 0x1a3d26958191192c
sd x10, 16(x9)
li x10, 0x947f3a570039d519
sd x10, 24(x9)
li x10, 0x2a8bb7a287bb5640
sd x10, 32(x9)
li x10, 0xf377c8e061d11c24
sd x10, 40(x9)
li x10, 0xe4715aca3e846811
sd x10, 48(x9)
li x10, 0xc29554c8ff04c62a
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
srli x13, x18, 28
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.s.w f17, x16, dyn
csrrs x15, fflags, x0
c.li x20, -24
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 4(x10)
csrrs x15, fflags, x0
slt x19, x14, x14
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x15
mul x17, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvtmod.w.d x19, f15, rtz
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x17, fflags, x0
fcvt.d.l f20, x17, rdn
csrrs x19, fflags, x0
fcvt.lu.s x20, f19, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rtz
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x14
csrrci x19, fcsr, 1
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rne
csrrs x16, fflags, x0
fadd.s f19, f13, f16, rtz
csrrs x16, fflags, x0
fence.i
rem x19, x16, x16
fli.d f18, 0x1.0p-7
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1677032188 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x13, x16
slt x17, x15, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x16
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x17, dpc, 1
addw x16, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
slt x20, x15, x17
fdiv.s f14, f13, f15, rdn
csrrs x14, fflags, x0
flt.s x19, f18, f19
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x14, -27
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x16
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 15(x10)
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraiw x13, x16, 14
csrrsi x20, dscratch1, 22
fsub.s f15, f13, f15, dyn
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x15, x19
c.srli x15, 6
fmin.d f18, f19, f13
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
feq.s x14, f14, f16
csrrs x14, fflags, x0
fmul.s f20, f16, f17, dyn
csrrs x19, fflags, x0
fence.i
fsgnjn.d f14, f19, f19
csrrs x13, fflags, x0
fadd.d f18, f17, f17, rup
csrrs x20, fflags, x0
fltq.s x14, f16, f14
csrrs x18, fflags, x0
fence.i
fcvt.d.wu f19, x19
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 53
divu x14, x17, x14
fmsub.d f17, f18, f20, f18, dyn
csrrs x19, fflags, x0
fminm.s f15, f20, f13
csrrs x20, fflags, x0
li x11, 2415919055
c.sw x14, 0(x11)
fence.i
csrrci x15, mcause, 20
li x10, 2415919047
flw f18, 10(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
flt.s x18, f17, f19
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x14, x15
li x11, 2415919054
fsw f13, 6(x11)
csrrs x16, fflags, x0
c.lui x13, 0xfffeb
csrrwi x19, mtval2, 16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 6(x11)
csrrwi x20, dpc, 28
c.or x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 61
froundnx.d f19, f19, dyn
csrrs x18, fflags, x0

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