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
li x13, 0xb54dad80ba13c5cd
li x14, 0xe7c99bba9ded2c19
li x15, 0xece3315fd521bbc7
li x16, 0xffffb229b1d1bf28
li x17, 0x934ee02015ed5052
li x18, 0x16cac47a295154f
li x19, 0xbfc4cac60811c327
li x20, 0xfd5e857d545f66ee
li x8, 0x65c373a7cabc21a8
fmv.d.x f13, x8
li x8, 0x6a0335c105b37545
fmv.d.x f14, x8
li x8, 0x4aa75dcb0879f9a4
fmv.d.x f15, x8
li x8, 0xf32d0f3ffeea536d
fmv.d.x f16, x8
li x8, 0x50cb6c8b99840f2e
fmv.d.x f17, x8
li x8, 0x31c4df2f4239ef13
fmv.d.x f18, x8
li x8, 0xef90b178fa6f380b
fmv.d.x f19, x8
li x8, 0x3d54021c712f9181
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcd69c468a9d0e81f
sd x10, 0(x9)
li x10, 0x66b22280904ee0a0
sd x10, 8(x9)
li x10, 0x47931012118dc325
sd x10, 16(x9)
li x10, 0xf5c1f59d14434f7
sd x10, 24(x9)
li x10, 0xa0756ccfd579a6ce
sd x10, 32(x9)
li x10, 0x5d5727811018d09b
sd x10, 40(x9)
li x10, 0x5c419f54dff1b3a
sd x10, 48(x9)
li x10, 0x9961c280c4adf24d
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3506120303 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2360721761 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
fcvt.d.s f18, f18
csrrs x15, fflags, x0
fmaxm.d f14, f16, f20
csrrs x13, fflags, x0
srai x15, x19, 32
fcvt.d.lu f13, x19, rdn
csrrs x14, fflags, x0
li x8, 2415919042
lhu x20, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f18, f20, f15
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 10(x8)
c.add x15, x20
fmax.s f19, f13, f20
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x8)
c.mv x19, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f17, f13, f17
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x14
c.add x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi16sp sp, 16
fclass.s x17, f18
csrrs x19, fflags, x0
fence.i
fdiv.s f16, f15, f18, rne
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x13, x18
fsub.d f20, f19, f15, dyn
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 13(x10)
csrrs x17, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x14
flt.s x18, f16, f13
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2415919059
lh x20, 0(x8)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x17, fflags, x0
addiw x16, x19, -1839
flt.d x18, f20, f20
csrrs x18, fflags, x0
fmax.s f17, f13, f17
csrrs x13, fflags, x0
fcvt.s.w f17, x13, rne
csrrs x13, fflags, x0
sll x17, x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x16, x18
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 14(x9)
fence.i
li x10, 2415919056
c.sw x14, 0(x10)
mulh x16, x16, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x19
fadd.d f18, f19, f17, rtz
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x19
fence.i
c.andi x15, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x15, mscratch, 22
c.add x19, x17
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x14
fcvt.s.w f18, x18, rne
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x19
fcvt.d.wu f19, x14
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x13
fence.i
fli.s f20, -1.0
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x20, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3264966619 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1921158863 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
c.nop
fmul.s f20, f18, f14, rtz
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2415919054
c.sw x14, 12(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x16, x16, x15
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 0(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 3(x11)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 54
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
mulw x20, x19, x19
li x11, 2415919052
fsd f14, 2(x11)
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x15, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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