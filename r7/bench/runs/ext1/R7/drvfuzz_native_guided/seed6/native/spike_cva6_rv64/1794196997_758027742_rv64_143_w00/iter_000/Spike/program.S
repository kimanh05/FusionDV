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
li x13, 0xd13c53c850d77461
li x14, 0x2f93be35d99955e2
li x15, 0x1f588de8b3c4b77f
li x16, 0x4fc44ff8cef202ef
li x17, 0x232e4b6564dc2b26
li x18, 0x17d6b7bac925cadd
li x19, 0xf1f8367eb8759237
li x20, 0xdb4836e18ce6efdf
li x8, 0xc3894b333bef30a9
fmv.d.x f13, x8
li x8, 0x115b8c0e17fed623
fmv.d.x f14, x8
li x8, 0xbb4fe455580909fd
fmv.d.x f15, x8
li x8, 0x472275e144e72005
fmv.d.x f16, x8
li x8, 0x290d332159639e8e
fmv.d.x f17, x8
li x8, 0x780ba902e7715b15
fmv.d.x f18, x8
li x8, 0xe6effd5837a34ee6
fmv.d.x f19, x8
li x8, 0x8dcdab05bf05bb3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbcffac5d1d75a35d
sd x10, 0(x9)
li x10, 0x9c68a4a8358508d5
sd x10, 8(x9)
li x10, 0xcd8b963c5f13336c
sd x10, 16(x9)
li x10, 0xbd7f0efb5c226f47
sd x10, 24(x9)
li x10, 0xfa854f30eed066de
sd x10, 32(x9)
li x10, 0x1374d0134f5537c1
sd x10, 40(x9)
li x10, 0x6b61fc3adb8f41d9
sd x10, 48(x9)
li x10, 0xe42745bf6c180c3e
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
sub x15, x15, x15
fcvt.d.lu f13, x20, dyn
csrrs x18, fflags, x0
xori x17, x14, 910
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x17
srl x17, x20, x19
mulh x16, x16, x16
fmin.d f17, f18, f18
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -871
mulhsu x18, x20, x19
fcvt.d.s f15, f20
csrrs x19, fflags, x0
fence.i
c.li x15, 20
fence.i
fcvt.d.w f13, x14
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x13, x19
sub x16, x17, x14
fnmadd.s f18, f16, f16, f14, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f13, x13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x16, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x19, x15, x20
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x15, x19, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x19, f18, f14
csrrs x16, fflags, x0
fminm.s f18, f14, f14
csrrs x16, fflags, x0
fmsub.s f19, f18, f16, f14, dyn
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f13, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x17, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x14, x15
li x12, 2415919055
c.sd x14, 8(x12)
fmin.d f13, f15, f17
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.d x16, f17, rup
csrrs x13, fflags, x0
fence irw, io
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x14, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1146376836 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1659484079 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919052
c.sdsp x14, 16(sp)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
fadd.d f16, f20, f18, rdn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x14, x14, x16
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x20, fflags, x0
li x10, 2415919066
lw x13, 0(x10)
rem x17, x16, x14
c.lui x18, 0xfffeb
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x13, cycle, 19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x14, -259
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x16
flt.s x15, f17, f16
csrrs x16, fflags, x0
mulh x14, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
or x20, x16, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x15
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 15(x12)
csrrs x15, fflags, x0
fence.i
li x2, 2415919048
c.sdsp x14, 16(sp)
fleq.d x16, f13, f14
csrrs x19, fflags, x0
mulw x16, x18, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919041
fsw f17, 2(x10)
csrrs x15, fflags, x0
li x11, 2415919038
flw f18, 12(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x18, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f16, f15, f19
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x13, 45
fleq.s x19, f20, f16
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x13
li x12, 2415919058
c.sw x15, 8(x12)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 16(x8)
csrrci x19, dcsr, 31
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
fence.i
remuw x17, x19, x17
fltq.d x14, f13, f14
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x18, -606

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