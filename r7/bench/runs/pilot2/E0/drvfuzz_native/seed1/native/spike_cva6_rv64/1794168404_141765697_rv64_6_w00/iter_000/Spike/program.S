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
li x13, 0xf092ea4c80247cff
li x14, 0x54b4133bd442c41
li x15, 0x74e4a81a0fea1c54
li x16, 0xe2fcf26793faba3f
li x17, 0x8af6ba55124d597a
li x18, 0x3e28071a8bc8e5e2
li x19, 0x218b166d9f3488c
li x20, 0x10b03c4599256a39
li x8, 0x97555f08d2b1977c
fmv.d.x f13, x8
li x8, 0xfe3564027fbf2d13
fmv.d.x f14, x8
li x8, 0xd034e92ef0e0e190
fmv.d.x f15, x8
li x8, 0x2b29838a220a9ddd
fmv.d.x f16, x8
li x8, 0x59839197fe82fb7e
fmv.d.x f17, x8
li x8, 0x74b95720f3eaf7d6
fmv.d.x f18, x8
li x8, 0x1411499fa9bb31e0
fmv.d.x f19, x8
li x8, 0xfed04f87b82a791a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5dd97a326965712f
sd x10, 0(x9)
li x10, 0xbcdcba2dca6f3b58
sd x10, 8(x9)
li x10, 0x7e579ab80c30beb2
sd x10, 16(x9)
li x10, 0x9f9036397bf406dd
sd x10, 24(x9)
li x10, 0x9e3cab67e836c92a
sd x10, 32(x9)
li x10, 0x34574ac654bbf434
sd x10, 40(x9)
li x10, 0x3e66ed74e81d6c76
sd x10, 48(x9)
li x10, 0xbc401ff8a59b83b6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x16, 0xfffe7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fli.d f17, 0.3125
csrrs x20, fflags, x0
fadd.d f17, f20, f19, dyn
csrrs x20, fflags, x0
fcvt.d.s f17, f18
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rtz
csrrs x17, fflags, x0
li x10, 2415919059
c.ld x14, 16(x10)
mulh x15, x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mul x17, x19, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x12)
li x10, 2415919059
fsw f20, 4(x10)
csrrs x20, fflags, x0
remuw x13, x16, x19
remu x17, x14, x13
mulh x14, x19, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, 694
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0x10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 3(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x14
sllw x19, x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 51
mulw x16, x16, x14
sraw x19, x18, x18
fcvt.l.s x14, f17, rne
csrrs x15, fflags, x0
fence.i
fence.i
addiw x18, x17, 1432
c.and x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x15, x14
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 11(x12)
csrrs x18, fflags, x0
remw x18, x17, x16
c.addi x15, 28
fmv.x.w x17, f14
csrrs x13, fflags, x0
fmax.d f15, f16, f20
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x15, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rtz
csrrs x13, fflags, x0
mulw x14, x13, x15
li x10, 2415919056
sw x20, 4(x10)
li x11, 2415919041
sd x15, 1(x11)
froundnx.s f19, f19, rup
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 15(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 7
c.srai x13, 3
feq.s x19, f20, f14
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f19, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x13, f13, f15
csrrs x19, fflags, x0
fminm.d f16, f17, f15
csrrs x20, fflags, x0
fence.i
fle.d x18, f20, f20
csrrs x15, fflags, x0
sraiw x20, x17, 11
fmin.d f14, f16, f18
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x15, x15, x19
xori x13, x13, 812
fence.i
csrrci x13, dscratch1, 5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x19, x20, 20
fli.d f14, 0x1.0p-4
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x20, x16
fence.i
fcvt.s.w f20, x16, rdn
csrrs x20, fflags, x0
fsgnj.s f13, f16, f16
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x15, fflags, x0
divw x13, x15, x13
fsgnj.d f19, f16, f16
csrrs x15, fflags, x0
c.add x13, x16
fcvt.d.wu f16, x16
csrrs x13, fflags, x0
slti x13, x19, 923
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1996381795 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3055522271 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.andi x13, -24
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x20
fcvt.s.d f20, f15, rtz
csrrs x20, fflags, x0
csrrci x18, fflags, 1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x19, f18, f20
csrrs x13, fflags, x0
slti x13, x19, -429
fence.i
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x9)
fsqrt.s f13, f14, rtz
csrrs x16, fflags, x0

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