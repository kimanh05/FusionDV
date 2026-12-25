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
li x13, 0xa93c846f621885cf
li x14, 0x4777b4a4552b819e
li x15, 0x9b4075d1699f1aa
li x16, 0xc9491d8047fc33cd
li x17, 0xf17b05554824176e
li x18, 0xb6ffb5460a0ff5d7
li x19, 0xf7195d115f2f3787
li x20, 0xecc83ee0b401818e
li x8, 0xa837cdd170c84998
fmv.d.x f13, x8
li x8, 0x9e23f6e99b732982
fmv.d.x f14, x8
li x8, 0xd9b5b39ca408625a
fmv.d.x f15, x8
li x8, 0x5eb5f94b33c25c0c
fmv.d.x f16, x8
li x8, 0xa4637b493396b51a
fmv.d.x f17, x8
li x8, 0x6677be4912365d41
fmv.d.x f18, x8
li x8, 0xb005a73fde9255b3
fmv.d.x f19, x8
li x8, 0x3480d78f94490347
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x35d8e98c9ddf7e62
sd x10, 0(x9)
li x10, 0x80d4a9d95a691629
sd x10, 8(x9)
li x10, 0x3c4f2db78bf7d9a4
sd x10, 16(x9)
li x10, 0x81b7d3901c18dd66
sd x10, 24(x9)
li x10, 0xa4b66b79fbe449c4
sd x10, 32(x9)
li x10, 0xb56c949e5728f17d
sd x10, 40(x9)
li x10, 0xccf0fa732309ea0b
sd x10, 48(x9)
li x10, 0xa457f33bf3d33650
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x20, x14
fle.s x14, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.d x17, f16, rdn
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x19, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x16, x18, x19
fcvt.d.l f19, x19, dyn
csrrs x20, fflags, x0
csrrwi x15, fcsr, 23
fmul.s f15, f13, f19, dyn
csrrs x14, fflags, x0
subw x13, x14, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x17, fflags, x0
fsgnjx.s f13, f16, f19
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -961
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 7
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x20
fcvt.d.l f16, x14, rne
csrrs x18, fflags, x0
fmadd.s f15, f18, f13, f18, rmm
csrrs x20, fflags, x0
fence.i
li x12, 2415919051
lw x18, 6(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x18
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 4(x11)
csrrs x13, fflags, x0
div x19, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x19
fcvt.lu.d x14, f18, rne
csrrs x20, fflags, x0
csrrci x17, mscratch, 24
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rdn
csrrs x17, fflags, x0
fcvt.d.s f20, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x15, f16
csrrs x16, fflags, x0
fence.i
li x17, 1876854572873275371
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x15, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x20, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x19, x13
addiw x20, x16, 1259
fence.i
li x16, 2374986331770959392
csrrc x16, instret, x16
c.ebreak
li x16, 145
csrrw x15, fcsr, x16
fsgnj.s f16, f20, f20
csrrs x18, fflags, x0
fmadd.s f14, f16, f18, f19, rup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033
c.lw x14, 8(x9)
fli.d f14, 0.875
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x14
fence.i
li x10, 2415919049
fsw f18, 14(x10)
csrrs x16, fflags, x0
csrrsi x13, dscratch1, 20
mulhu x18, x13, x13
ori x13, x15, -488
srli x15, x14, 19
c.or x15, x13
fli.s f16, 0.5
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
remu x18, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x20
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 14(x11)
c.subw x14, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, dyn
csrrs x17, fflags, x0
fence.i
fence.i
fmax.d f17, f19, f16
csrrs x17, fflags, x0
csrrsi x17, dscratch1, 18
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x2, 2415919056
c.ldsp x16, 0(sp)
sll x13, x20, x18
fnmadd.s f15, f19, f13, f19, dyn
csrrs x19, fflags, x0
mulhu x16, x15, x20
froundnx.d f17, f14, dyn
csrrs x15, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence irw, io
fence.i
fmv.x.w x17, f13
csrrs x14, fflags, x0
fmul.d f17, f15, f19, rtz
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
add x13, x19, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919048
fld f13, 7(x9)
csrrs x18, fflags, x0
c.mv x18, x18
remw x17, x17, x16
fcvt.s.d f13, f18, dyn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
fmadd.d f13, f18, f16, f13, dyn
csrrs x17, fflags, x0
fle.d x14, f17, f18
csrrs x17, fflags, x0
fence.i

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