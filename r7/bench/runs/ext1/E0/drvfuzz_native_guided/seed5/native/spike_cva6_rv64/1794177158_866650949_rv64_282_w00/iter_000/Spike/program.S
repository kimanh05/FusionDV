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
li x13, 0x2c5b7e90b89aa25e
li x14, 0xe3087ff7570e2f5c
li x15, 0x5231dbc22a88a439
li x16, 0x35203aca095efc34
li x17, 0x1da523cc5af67dc6
li x18, 0xbfe12957bea011bf
li x19, 0x4b6f15e8a118edc0
li x20, 0x2045803ecb9c22a7
li x8, 0xbe18a2e7a0cfc6f1
fmv.d.x f13, x8
li x8, 0x5b47fd1a79f8718b
fmv.d.x f14, x8
li x8, 0xe59d42b7bc436c02
fmv.d.x f15, x8
li x8, 0xcf500276c2bd3585
fmv.d.x f16, x8
li x8, 0x7745d59deff92712
fmv.d.x f17, x8
li x8, 0x7dca7ee10780830f
fmv.d.x f18, x8
li x8, 0x4a4d21db2c025d2a
fmv.d.x f19, x8
li x8, 0xc029049f1747963d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeaa9423a0177ea9c
sd x10, 0(x9)
li x10, 0x9f7a6b097be15a3d
sd x10, 8(x9)
li x10, 0xaca475d16aa18def
sd x10, 16(x9)
li x10, 0x5937c1589fa77d43
sd x10, 24(x9)
li x10, 0xf2bc7b65b2dc46e6
sd x10, 32(x9)
li x10, 0xf93dd9e96652dea9
sd x10, 40(x9)
li x10, 0x84dec5aad50c3344
sd x10, 48(x9)
li x10, 0xddfe4ea1ae5b9fb9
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
li x10, 2415919064
flw f15, 4(x10)
csrrs x17, fflags, x0
fleq.d x15, f18, f20
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x11)
fmax.s f15, f15, f15
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x16
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x17, -151
fcvt.d.s f14, f18
csrrs x18, fflags, x0
fcvt.s.l f20, x15, rne
csrrs x15, fflags, x0
fmv.x.d x13, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f15, 65536.0
csrrs x19, fflags, x0
li x8, 2415919052
ld x17, 13(x8)
fmaxm.s f15, f18, f20
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x13
c.addw x15, x13
fcvt.s.wu f20, x16, dyn
csrrs x14, fflags, x0
div x19, x17, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x13
li x8, 2415919032
c.lw x14, 4(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f16, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x13, x16, x13
csrrsi x13, cycle, 28
fle.d x16, f16, f14
csrrs x20, fflags, x0
li x20, -7026657179956209552
csrrs x13, mtval2, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919039
c.lw x14, 16(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f19, f18, rup
csrrs x16, fflags, x0
fence.i
and x18, x18, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -321
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 19
ori x17, x15, 427
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x17
c.lui x19, 0xfffe2
fmv.d.x f14, x13
csrrs x17, fflags, x0
fence.i
fmadd.d f18, f18, f15, f20, rtz
csrrs x13, fflags, x0
c.addw x15, x15
li x2, 2415919059
c.ldsp x13, 0(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x15
and x14, x20, x17
li x12, 2415919063
lh x16, 13(x12)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x14, -2001
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x15, x14
c.li x13, 3
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 26
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x20, 1361
fsgnj.d f15, f14, f15
csrrs x19, fflags, x0
rem x19, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919070
fld f15, 11(x10)
csrrs x19, fflags, x0
li x9, 2415919065
lw x16, 5(x9)
fmv.x.w x17, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f19, f20, f13, f16, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x16, x20, 14
fence.i
fmul.s f17, f14, f15, rne
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
remu x14, x17, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
fence.i
fminm.d f20, f15, f14
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x11)
addiw x19, x14, -210
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x17
c.li x18, 9
fmv.w.x f17, x20
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
add x19, x20, x14
fcvt.wu.d x15, f16, rmm
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 15(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f20, x19, rdn
csrrs x17, fflags, x0
c.andi x13, -3
li x17, -8671242417441568185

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