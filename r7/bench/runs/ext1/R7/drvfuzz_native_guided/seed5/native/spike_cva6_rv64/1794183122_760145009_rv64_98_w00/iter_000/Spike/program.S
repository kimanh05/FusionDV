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
li x13, 0x1b5811a9b5bdad3c
li x14, 0xaaff03295cc037c8
li x15, 0xc773498b1723262
li x16, 0x585ed473f7a32013
li x17, 0x293aa8c56f3837d
li x18, 0xf5b8d7586802d271
li x19, 0xb7326e937754f698
li x20, 0xa0390029e67724a2
li x8, 0x26a3dc61bb71b764
fmv.d.x f13, x8
li x8, 0xcd844d040dbb8a40
fmv.d.x f14, x8
li x8, 0x58b3e1a467a87037
fmv.d.x f15, x8
li x8, 0x6ba337818408b8ee
fmv.d.x f16, x8
li x8, 0x2d7ac3066e10d077
fmv.d.x f17, x8
li x8, 0xbc4e3f0916574fa1
fmv.d.x f18, x8
li x8, 0x3249bb8417132937
fmv.d.x f19, x8
li x8, 0xf5bf3383b730de6e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe4044e84ad733dc9
sd x10, 0(x9)
li x10, 0x56cc4d3f3d0a7deb
sd x10, 8(x9)
li x10, 0x3de909af76fb676
sd x10, 16(x9)
li x10, 0x121d30d5d1a1f54c
sd x10, 24(x9)
li x10, 0x4bc23b3cd4129b61
sd x10, 32(x9)
li x10, 0xff97f3106376089f
sd x10, 40(x9)
li x10, 0xf1a188149bd7c45a
sd x10, 48(x9)
li x10, 0xae882752ece42129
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
li x13, 0 # SDModel boundary_value: integer boundary operand
and x20, x13, x17
div x13, x15, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 50
csrrci x17, cycle, 25
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
csrrci x15, fcsr, 28
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x13, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x14
li x16, -23064817193674590
csrrs x16, instret, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x14
fnmadd.d f15, f13, f20, f15, rtz
csrrs x20, fflags, x0
fround.d f15, f20, dyn
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x15, x20
divu x14, x17, x14
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 14(x11)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1963831663 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 539991738 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x15, -5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulhsu x16, x13, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x19, x17, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f13, f14, f19
csrrs x17, fflags, x0
sltiu x13, x19, -825
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 636305918 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x9, 2415919072
c.sw x15, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919047
c.sdsp x20, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 26
fminm.s f17, f17, f19
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
fence.i
fmax.s f16, f14, f18
csrrs x15, fflags, x0
mulh x15, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x13, x13, 2
fsqrt.s f19, f17, rdn
csrrs x13, fflags, x0
li x8, 2415919052
c.ld x14, 16(x8)
fcvt.d.l f13, x16, dyn
csrrs x18, fflags, x0
c.xor x15, x15
fadd.s f16, f14, f18, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 22
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3310233493042658582 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4318815013508842502 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rup
csrrs x14, fflags, x0
fnmsub.d f18, f19, f19, f20, dyn
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fence.i
fnmsub.d f13, f17, f18, f18, rup
csrrs x13, fflags, x0
mulw x13, x14, x20
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 4(x8)
divw x16, x15, x20
li x11, 2415919047
sd x18, 1(x11)
fcvt.lu.s x17, f15, rne
csrrs x15, fflags, x0
fadd.s f16, f13, f13, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f18, f16, f18, rtz
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x18, 28
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x15, -1152
fence.i
feq.s x15, f19, f18
csrrs x18, fflags, x0
csrrsi x17, frm, 30
fcvt.l.d x19, f16, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0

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