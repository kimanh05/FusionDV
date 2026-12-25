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
li x13, 0x4e54b84946bc0678
li x14, 0xb842a843b330b052
li x15, 0x46d6ead4ab00f6ac
li x16, 0x5473712730fef37d
li x17, 0xcfdea7a911de9754
li x18, 0x7c9881991d4b7a69
li x19, 0x816d0a7faa975cc
li x20, 0x1b162fc2efb8d7d3
li x8, 0xd9406ee24bc6f5e3
fmv.d.x f13, x8
li x8, 0x3b1210bc40737e24
fmv.d.x f14, x8
li x8, 0x6113a077ae13de26
fmv.d.x f15, x8
li x8, 0xb0daf1d666448baa
fmv.d.x f16, x8
li x8, 0x1f05917bc2967245
fmv.d.x f17, x8
li x8, 0x4d42ee08dbf99cd6
fmv.d.x f18, x8
li x8, 0xabe73c90e9c23306
fmv.d.x f19, x8
li x8, 0x43f1ae1401cc4838
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x48288e5dd2ffcf64
sd x10, 0(x9)
li x10, 0x1f637d2b83435691
sd x10, 8(x9)
li x10, 0xe834465c06ac496
sd x10, 16(x9)
li x10, 0x97e2f05abe9c1f51
sd x10, 24(x9)
li x10, 0x8bef61e67b2dd93e
sd x10, 32(x9)
li x10, 0x5cb555a88b31cea0
sd x10, 40(x9)
li x10, 0x80c5e982e3997861
sd x10, 48(x9)
li x10, 0xfec4f96bf6402e83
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
fcvt.s.l f20, x20, rtz
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 25
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f20, f20, f20, dyn
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x15, x17
fmaxm.s f15, f16, f20
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.i
srli x14, x19, 2
fence.i
csrrwi x19, dcsr, 3
froundnx.d f19, f20, rdn
csrrs x14, fflags, x0
c.lui x14, 0x6
c.lui x17, 0x10
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919039
sh x19, 3(x8)
feq.s x15, f13, f13
csrrs x18, fflags, x0
li x11, 2415919037
lh x19, 0(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x9)
divu x17, x15, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x17
li x9, 2415919040
c.sw x13, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x20, dpc, 11
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
slli x18, x19, 7
div x14, x19, x17
fcvt.l.s x19, f13, rup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 31
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x17
fminm.d f19, f17, f17
csrrs x19, fflags, x0
fcvt.lu.d x16, f16, rup
csrrs x19, fflags, x0
fence.i
li x9, 2415919053
lw x16, 1(x9)
c.nop
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x19
fcvt.wu.s x19, f15, rtz
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f19, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fmv.x.w x17, f19
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x18, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 15(x9)
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x18
rem x19, x20, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x14, x17
fnmadd.d f14, f14, f15, f14, rtz
csrrs x20, fflags, x0
fleq.s x14, f16, f15
csrrs x15, fflags, x0
c.srai x14, 58
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.s f13, f19, dyn
csrrs x19, fflags, x0
li x15, 13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x19, fflags, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
csrrsi x19, mtval, 2
fminm.d f13, f18, f19
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
fle.s x14, f20, f20
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2023359753 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3238614342 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x14, x14
fence.i
c.lui x18, 0x12
fmadd.s f18, f19, f20, f20, dyn
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.w.d x19, f14, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, -14
fclass.d x17, f20
csrrs x15, fflags, x0
fence.i
fsub.d f15, f14, f19, dyn
csrrs x15, fflags, x0
li x10, 2415919056
lbu x15, 11(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x14, f13, rup
csrrs x17, fflags, x0
mulw x13, x20, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x14, x15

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