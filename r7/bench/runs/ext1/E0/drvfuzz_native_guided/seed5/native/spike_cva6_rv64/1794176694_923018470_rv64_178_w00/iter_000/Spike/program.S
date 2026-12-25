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
li x13, 0x86b3350e923f3f08
li x14, 0x3728faef46a94946
li x15, 0xa34276727323a97a
li x16, 0x8049a537c9d721e1
li x17, 0xdc06728e65fe10f
li x18, 0xfefc9c1ab6eb3d02
li x19, 0x80af83c408255c9a
li x20, 0x67ec80f756106f29
li x8, 0x53162f8dc1ac6962
fmv.d.x f13, x8
li x8, 0xa9e2500bd4c4f1a
fmv.d.x f14, x8
li x8, 0xa46e5573bd854813
fmv.d.x f15, x8
li x8, 0x89e644c752fe1cf4
fmv.d.x f16, x8
li x8, 0x575ee719d9d958e8
fmv.d.x f17, x8
li x8, 0x29900cd3c95585af
fmv.d.x f18, x8
li x8, 0x43693eed20c9d455
fmv.d.x f19, x8
li x8, 0xd06c8a8be466118a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf0a46fa1569187be
sd x10, 0(x9)
li x10, 0xe8ecc9ca9047d6b5
sd x10, 8(x9)
li x10, 0x10305f12bcf1ae74
sd x10, 16(x9)
li x10, 0xb6dc73ae4c405dbe
sd x10, 24(x9)
li x10, 0x3ebde5731abf267b
sd x10, 32(x9)
li x10, 0x7378bf6357260081
sd x10, 40(x9)
li x10, 0x664d0fdb9b357548
sd x10, 48(x9)
li x10, 0xfd60abb9c51823f8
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
fcvt.d.lu f17, x18, rmm
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x16, fflags, x0
csrrwi x17, mtval2, 17
fence.i
fmax.d f19, f19, f18
csrrs x20, fflags, x0
c.lui x16, 0xfffe6
sraiw x20, x19, 16
li x17, 4039707184249572768
csrrc x19, mtval, x17
c.sub x13, x14
add x14, x16, x19
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
and x13, x20, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x15, fflags, x0
rem x14, x19, x18
fli.d f20, 256.0
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x13, x18, x17
fence.i
mul x14, x16, x19
remuw x16, x13, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919039
lh x14, 9(x12)
fmv.w.x f20, x19
csrrs x20, fflags, x0
li x8, 2415919044
sw x13, 1(x8)
srl x17, x15, x17
li x11, 2415919071
fsw f19, 0(x11)
csrrs x16, fflags, x0
fsub.d f20, f16, f14, rtz
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x17
fltq.d x15, f19, f17
csrrs x19, fflags, x0
rem x15, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x20, x15, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 0(x10)
c.addi16sp sp, 16
mulh x15, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 5
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x18
c.li x14, -27
li x8, 2415919055
lb x18, 1(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmv.d.x f16, x14
csrrs x16, fflags, x0
li x12, 2415919042
lbu x14, 7(x12)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.s.wu f18, x20, rup
csrrs x13, fflags, x0
c.mv x14, x17
fmv.d.x f14, x19
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x19, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x17, x13, x17
fmaxm.d f14, f15, f15
csrrs x14, fflags, x0
fltq.d x20, f17, f17
csrrs x18, fflags, x0
fence.i
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
c.and x13, x15
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 11(x8)
csrrs x20, fflags, x0
fence.i
li x2, 2415919036
c.swsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919065
c.sdsp x19, 16(sp)
addw x17, x16, x14
divw x20, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f18, f14, rdn
csrrs x14, fflags, x0
divu x19, x13, x14
fli.s f20, 0x1.0p-16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x13, fflags, x0
mulw x15, x15, x18
div x19, x13, x17
addiw x20, x19, -1988
fmaxm.s f15, f16, f20
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x11)
froundnx.d f14, f13, rup
csrrs x14, fflags, x0
li x8, 2415919039
c.ld x14, 16(x8)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x19
fcvt.d.w f13, x20
csrrs x20, fflags, x0
csrrwi x16, mtval2, 22
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rdn
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -1
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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