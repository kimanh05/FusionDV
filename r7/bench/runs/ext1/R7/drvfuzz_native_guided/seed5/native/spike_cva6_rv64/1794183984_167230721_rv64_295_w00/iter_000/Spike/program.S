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
li x13, 0x85e6bfe44957689a
li x14, 0x149f9856ffdb931f
li x15, 0x99949925f9c4d68c
li x16, 0xc59f1aca01777272
li x17, 0x28bc08d4a0c0600f
li x18, 0xc3e653c532d8e172
li x19, 0x84320422a24809a7
li x20, 0x4c51d481607b7476
li x8, 0x38717100b9581a78
fmv.d.x f13, x8
li x8, 0x2c53236e49175f12
fmv.d.x f14, x8
li x8, 0xf3a8a67cd6e4309
fmv.d.x f15, x8
li x8, 0x3e1f72a14902f20c
fmv.d.x f16, x8
li x8, 0x2969606102c3d212
fmv.d.x f17, x8
li x8, 0x91aa897c6df6d64a
fmv.d.x f18, x8
li x8, 0x6869937dab1d1299
fmv.d.x f19, x8
li x8, 0x9172ff72bd1ca898
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6230eb176bc95613
sd x10, 0(x9)
li x10, 0x6b42882034b2f8a1
sd x10, 8(x9)
li x10, 0xaa5157de5d8459c8
sd x10, 16(x9)
li x10, 0xbe2dab2f991d5814
sd x10, 24(x9)
li x10, 0x2fef386a6251f57c
sd x10, 32(x9)
li x10, 0x61ecd3edd7495f7c
sd x10, 40(x9)
li x10, 0x3a8566ff1ec1ec87
sd x10, 48(x9)
li x10, 0xc76364cc8d76f285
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
fround.d f15, f17, rup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x20, x14, x15
c.li x15, 20
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x16
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fsqrt.s f16, f19, rmm
csrrs x15, fflags, x0
li x2, 2415919052
c.lwsp x19, 16(sp)
c.ebreak
li x8, 2415919055
flw f18, 13(x8)
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f13, f18, f17, f20, rmm
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x13
fadd.s f14, f17, f14, dyn
csrrs x19, fflags, x0
fence.i
fsgnjn.s f18, f18, f15
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x19, x17, x18
c.addw x13, x14
fence.i
froundnx.d f19, f15, rne
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f19, 1.0
csrrs x17, fflags, x0
slli x15, x18, 31
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x11, 2415919058
lw x20, 11(x11)
fle.s x14, f17, f14
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
ori x18, x15, 1343
fli.s f19, 8.0
csrrs x20, fflags, x0
fsgnjx.s f17, f20, f17
csrrs x19, fflags, x0
fmaxm.s f14, f20, f17
csrrs x16, fflags, x0
fence.i
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x14
mul x18, x14, x20
divu x19, x18, x14
c.nop
fcvt.d.l f19, x13, dyn
csrrs x14, fflags, x0
addw x13, x15, x13
sraw x16, x14, x17
fmv.x.w x18, f19
csrrs x17, fflags, x0
c.addw x15, x13
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
fmv.x.d x20, f17
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x13, x20, 4
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2415919038
fsd f18, 6(x8)
csrrs x18, fflags, x0
fleq.d x16, f20, f18
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence r, or
c.nop
fmin.d f20, f16, f19
csrrs x15, fflags, x0
remw x18, x13, x17
fdiv.d f20, f19, f19, dyn
csrrs x17, fflags, x0
c.nop
fmul.s f20, f16, f15, rmm
csrrs x19, fflags, x0
fence.i
csrrci x17, dscratch0, 23
remu x19, x15, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x13, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x19, -1251
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fdiv.d f14, f19, f20, dyn
csrrs x19, fflags, x0
li x9, 2415919036
lwu x13, 7(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 0(x10)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 2(x12)
fmsub.s f13, f16, f13, f18, dyn
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x12)
csrrs x20, fflags, x0
rem x13, x17, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f15, f18, f19
csrrs x17, fflags, x0
fli.s f13, 0.875
csrrs x15, fflags, x0
fcvt.s.d f13, f18, rdn
csrrs x16, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 13(x11)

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