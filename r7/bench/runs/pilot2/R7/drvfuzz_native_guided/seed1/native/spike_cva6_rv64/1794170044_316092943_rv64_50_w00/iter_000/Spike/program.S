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
li x13, 0xcb946fb59aa11504
li x14, 0x8e489abd93229a5f
li x15, 0xb7739708cf77049a
li x16, 0x299ad1778e0a00e5
li x17, 0x2f487164f9f63e12
li x18, 0xb9170ba0a9f91063
li x19, 0x97768e419011efc5
li x20, 0xf68c3c86553e2594
li x8, 0xbc548667714b6c59
fmv.d.x f13, x8
li x8, 0x122ca89c69115cca
fmv.d.x f14, x8
li x8, 0x2a7f7c3e95252754
fmv.d.x f15, x8
li x8, 0x167729fa8e2adbfb
fmv.d.x f16, x8
li x8, 0xcc62ac6b1539eaee
fmv.d.x f17, x8
li x8, 0x8a6f136384d8d83c
fmv.d.x f18, x8
li x8, 0x36e9be37acd9ff0e
fmv.d.x f19, x8
li x8, 0x56354028f6e7141f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6dbac51472fcdc5a
sd x10, 0(x9)
li x10, 0xab6f1feccc95b96f
sd x10, 8(x9)
li x10, 0xcb72b6842cdc1121
sd x10, 16(x9)
li x10, 0x2dc4f91db7a92917
sd x10, 24(x9)
li x10, 0x42ba49a6237fea9
sd x10, 32(x9)
li x10, 0x3c9cd3d6377469e9
sd x10, 40(x9)
li x10, 0xaa6169c9f88ef2de
sd x10, 48(x9)
li x10, 0x231aff62bc22da1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
xori x14, x13, 275
fence.i
fsgnjn.s f16, f15, f15
csrrs x13, fflags, x0
fence.i
fcvt.w.s x19, f16, rne
csrrs x20, fflags, x0
c.xor x15, x15
fmax.d f16, f19, f17
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x11)
fround.d f18, f17, rtz
csrrs x15, fflags, x0
fcvt.s.lu f16, x15, dyn
csrrs x18, fflags, x0
fence.i
fcvt.l.d x15, f17, rne
csrrs x17, fflags, x0
divuw x14, x14, x14
fcvt.d.wu f14, x15
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x12)
csrrs x18, fflags, x0
fence.i
fence.i
c.addiw x17, -18
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x14
c.andi x15, -9
li x9, 2415919032
c.ld x13, 8(x9)
li x18, 2
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, frm, x18
froundnx.d f19, f19, dyn
csrrs x19, fflags, x0
li x10, 2415919054
ld x19, 1(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 5
mulhsu x14, x16, x13
c.addi x19, 12
li x20, -6247942930570803714
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919045
lhu x16, 5(x9)
fcvt.lu.s x14, f19, rup
csrrs x13, fflags, x0
fmaxm.s f16, f18, f17
csrrs x16, fflags, x0
fadd.s f15, f14, f14, rdn
csrrs x19, fflags, x0
fsgnj.s f13, f13, f18
csrrs x16, fflags, x0
fminm.s f17, f16, f17
csrrs x14, fflags, x0
c.mv x17, x14
fleq.s x17, f13, f20
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
fcvt.lu.s x16, f17, rne
csrrs x17, fflags, x0
fcvt.d.w f18, x13
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x15, x19
c.slli x13, 46
fmv.x.w x18, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x13
srl x16, x17, x17
flt.d x19, f20, f16
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rup
csrrs x13, fflags, x0
li x2, 2415919054
c.swsp x16, 16(sp)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
c.li x14, 25
fence.i
li x9, 2415919068
lbu x17, 10(x9)
li x10, 2415919054
lwu x19, 10(x10)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
c.subw x13, x15
fsub.d f13, f20, f17, rne
csrrs x20, fflags, x0
li x9, 2415919061
sb x15, 3(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x20, -754
fcvt.s.w f13, x15, rmm
csrrs x20, fflags, x0
c.slli x17, 10
fence.i
fnmadd.s f13, f15, f20, f13, dyn
csrrs x17, fflags, x0
fle.s x19, f18, f18
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x14
fmin.s f14, f13, f13
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 15(x9)
mulhsu x15, x17, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x20
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 2(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
fminm.s f17, f19, f16
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
slti x18, x16, 1243
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f19, 8.0
csrrs x16, fflags, x0
fadd.s f15, f20, f13, dyn
csrrs x20, fflags, x0
mulw x13, x18, x16
c.nop
divu x16, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x15, f19, f16
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand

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