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
li x13, 0xd9906c976a290448
li x14, 0x256717cf44450fa6
li x15, 0x8b821a46f49ebf2d
li x16, 0xd44afb6f2579ba98
li x17, 0x6644ecd93036fd45
li x18, 0x2fc2ab484fca273a
li x19, 0xb24255ce930cc837
li x20, 0x889ea90b38f9d63e
li x8, 0x9a9a5ba4b8580f70
fmv.d.x f13, x8
li x8, 0x4435afa9229b3914
fmv.d.x f14, x8
li x8, 0xd4f4814668b8b333
fmv.d.x f15, x8
li x8, 0x5f0946ccd343dd3f
fmv.d.x f16, x8
li x8, 0xe488cab2400e920d
fmv.d.x f17, x8
li x8, 0xa04652778d16672e
fmv.d.x f18, x8
li x8, 0xe76d18921b3c34f9
fmv.d.x f19, x8
li x8, 0xeb128f232facb1c5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8be0ec7f05929a61
sd x10, 0(x9)
li x10, 0xf95dbaf6c079ee3a
sd x10, 8(x9)
li x10, 0xe9634d58420b5fa0
sd x10, 16(x9)
li x10, 0xe293f2c3694f0fcf
sd x10, 24(x9)
li x10, 0x788289d909b919e0
sd x10, 32(x9)
li x10, 0xe7639bf48b732c24
sd x10, 40(x9)
li x10, 0x304208666a81d0b2
sd x10, 48(x9)
li x10, 0x4155a993290ecdf7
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
add x14, x20, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x13
c.nop
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 3(x10)
fadd.d f14, f19, f14, rne
csrrs x15, fflags, x0
fcvt.s.lu f14, x14, rdn
csrrs x15, fflags, x0
li x11, 2415919070
c.ld x13, 16(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x13
csrrs x13, fflags, x0
fcvt.s.w f17, x20, rtz
csrrs x18, fflags, x0
fmaxm.d f19, f14, f15
csrrs x14, fflags, x0
mulhu x20, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x16, fflags, x0
sraiw x18, x18, 13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x13, x17
fli.d f18, 4.0
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrci x14, dscratch1, 23
li x2, 2415919053
c.ldsp x16, 0(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x13, fflags, x0
srlw x17, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x14
fence.i
mulw x18, x15, x20
fle.d x18, f14, f16
csrrs x14, fflags, x0
li x19, -6960532483973989024
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval2, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fsgnjx.s f18, f14, f14
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.l.s x16, f13, rne
csrrs x13, fflags, x0
fence.i
csrrwi x16, dcsr, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f19, f18, f16
csrrs x18, fflags, x0
mulhsu x19, x17, x13
li x2, 2415919054
c.swsp x20, 4(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -1638
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
fminm.d f13, f17, f19
csrrs x19, fflags, x0
fsgnj.d f16, f18, f18
csrrs x20, fflags, x0
li x2, 2415919070
c.ldsp x17, 8(sp)
slt x16, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
divu x17, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f20, f19, f20
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rtz
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
add x15, x20, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 1413
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
fsqrt.d f13, f17, rup
csrrs x19, fflags, x0
divw x14, x19, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x13
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x14, x18
c.lui x16, 0x14
div x18, x15, x19
fmaxm.s f19, f20, f15
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 9
li x12, 2415919046
fld f19, 7(x12)
csrrs x18, fflags, x0
fmv.w.x f14, x20
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1172069855 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4109755489 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x17, f14
csrrs x16, fflags, x0
li x11, 2415919059
lbu x18, 10(x11)
remuw x16, x13, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x20
fence.i
li x11, 2415919039
c.lw x13, 12(x11)
c.mv x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.addw x13, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x13
c.addiw x17, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x15, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147328353 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1713525310 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f20, x20, dyn
csrrs x18, fflags, x0
li x10, 2415919068
sh x19, 14(x10)
li x8, 2415919042
fld f20, 1(x8)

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