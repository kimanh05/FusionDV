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
li x13, 0xff80fa65acf000e6
li x14, 0xca2c7501c0f34640
li x15, 0xaaa8bd93e672f616
li x16, 0x572037b287568f40
li x17, 0xd602f7b2633301a4
li x18, 0x9773a2c57a000b9b
li x19, 0x3f6db44a12018209
li x20, 0xbd7d48165a174b65
li x8, 0x491fc305d66130a
fmv.d.x f13, x8
li x8, 0xd16a09755cb6fe2b
fmv.d.x f14, x8
li x8, 0xab198440fb1b3797
fmv.d.x f15, x8
li x8, 0x36232423e29519a7
fmv.d.x f16, x8
li x8, 0xcd1168f45b445ed0
fmv.d.x f17, x8
li x8, 0x6f3b12fc49d030e5
fmv.d.x f18, x8
li x8, 0xb8d2cb511b7bc319
fmv.d.x f19, x8
li x8, 0x5df2a66420e00dd2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b88626a7996b008
sd x10, 0(x9)
li x10, 0x27f0798f31041c29
sd x10, 8(x9)
li x10, 0x7254ecfaf4f95de4
sd x10, 16(x9)
li x10, 0x672e87337aea9a4b
sd x10, 24(x9)
li x10, 0x72ff50ef89fc895
sd x10, 32(x9)
li x10, 0x2d66c96e44d4d1ee
sd x10, 40(x9)
li x10, 0x1099034697934ed9
sd x10, 48(x9)
li x10, 0xdec9ded15e018109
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
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 32
fsgnjn.s f18, f16, f17
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x19, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x15, 18
fmadd.s f19, f13, f13, f19, dyn
csrrs x15, fflags, x0
li x11, 2415919064
sb x20, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 13(x12)
csrrs x17, fflags, x0
remu x14, x18, x13
fence.i
fence.i
fmsub.d f13, f19, f16, f14, rup
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 12(x9)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 5(x12)
csrrs x14, fflags, x0
fcvt.d.w f18, x18
csrrs x15, fflags, x0
fsgnjn.d f17, f14, f16
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 8(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x15
froundnx.d f13, f17, rdn
csrrs x20, fflags, x0
csrrci x13, dcsr, 30
li x12, 2415919054
c.lw x14, 16(x12)
li x10, 2415919053
c.sw x14, 12(x10)
c.xor x13, x13
slt x15, x14, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x16
sraw x13, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f13, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 28
fsgnj.s f15, f20, f13
csrrs x19, fflags, x0
csrrsi x13, dpc, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x18, x19, x16
c.subw x15, x15
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919045
fld f20, 4(x9)
csrrs x18, fflags, x0
divuw x14, x16, x17
fsqrt.s f16, f13, rdn
csrrs x13, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fence.i
fmax.s f19, f18, f16
csrrs x20, fflags, x0
c.lui x17, 0x1b
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x13
li x12, 2415919041
c.sd x14, 0(x12)
csrrci x15, dcsr, 22
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
fcvt.d.wu f20, x14
csrrs x17, fflags, x0
fsgnjn.s f20, f15, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -10
fadd.s f18, f19, f16, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x15, x15, x17
fmaxm.d f20, f15, f20
csrrs x16, fflags, x0
fleq.d x13, f15, f16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x14, x17, x15
fsub.s f18, f14, f14, dyn
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 1(x9)
fence.i
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 12(x8)
csrrs x18, fflags, x0
ori x13, x13, 1653
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x16
fcvt.lu.s x15, f17, rup
csrrs x14, fflags, x0
li x12, 2415919036
c.lw x15, 0(x12)
fli.d f19, 0.375
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x20, 21
csrrwi x16, mtval2, 27
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x13
fadd.d f17, f13, f17, rne
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x18
fsub.s f19, f16, f15, dyn
csrrs x20, fflags, x0
fsgnjn.s f20, f14, f14
csrrs x14, fflags, x0
fcvt.wu.d x20, f19, rdn
csrrs x17, fflags, x0
fence.i
fleq.s x13, f14, f19
csrrs x13, fflags, x0
fence.i
srli x20, x16, 42
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x19, x13
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x9, 2415919050
c.sd x14, 8(x9)
fcvt.l.s x14, f16, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x17, 12
li x15, -9223372036854775808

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