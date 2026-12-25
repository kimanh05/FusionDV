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
li x13, 0xadcc88ad299e7a5
li x14, 0xebfcf64b71417aa6
li x15, 0x1706e49d0fc108ad
li x16, 0x5a855374040e9c44
li x17, 0x8745e206c7fed21f
li x18, 0xf9bdfb6419c323f4
li x19, 0x77b793e77ea332ee
li x20, 0x96bfbcdd6d6fc76
li x8, 0x48217f9124ae9fab
fmv.d.x f13, x8
li x8, 0xe2d2ce98ff6f7ac2
fmv.d.x f14, x8
li x8, 0x9e976dcdcafe08a
fmv.d.x f15, x8
li x8, 0x1c0d6550f6c9cf0f
fmv.d.x f16, x8
li x8, 0x6189427ac3f9d868
fmv.d.x f17, x8
li x8, 0x6f34ee296251a0e5
fmv.d.x f18, x8
li x8, 0xbd0b5379a9879ddf
fmv.d.x f19, x8
li x8, 0xef2f5d733cb2c6c1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5bed2f980fb836
sd x10, 0(x9)
li x10, 0x543049f369fc97cf
sd x10, 8(x9)
li x10, 0xe88dd44431bc72bc
sd x10, 16(x9)
li x10, 0x177cd76f73375d05
sd x10, 24(x9)
li x10, 0x85c0a6be6d3c55bb
sd x10, 32(x9)
li x10, 0xa34ab3b8a38c4077
sd x10, 40(x9)
li x10, 0xfc69ea63f1afbcf7
sd x10, 48(x9)
li x10, 0x1e64f105ce0cd95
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
mul x17, x13, x13
li x10, 2415919070
lw x14, 0(x10)
fmv.x.d x16, f19
csrrs x19, fflags, x0
addi x19, x20, -2010
flt.s x17, f14, f19
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f19, f14, f15
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919065
fld f17, 6(x8)
csrrs x15, fflags, x0
c.addi16sp sp, 16
fmv.w.x f15, x13
csrrs x17, fflags, x0
fence.i
fcvt.l.s x14, f17, dyn
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 7(x11)
csrrs x20, fflags, x0
fadd.s f16, f16, f16, dyn
csrrs x19, fflags, x0
fcvt.wu.s x16, f13, dyn
csrrs x20, fflags, x0
fmaxm.s f18, f17, f19
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
li x11, 2415919043
sd x17, 9(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x18, x16, x19
fence.i
fence.i
csrrsi x20, mtval2, 18
fmadd.d f15, f20, f13, f20, dyn
csrrs x20, fflags, x0
sltiu x16, x13, 1593
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033
sw x15, 7(x8)
fcvt.wu.s x13, f15, rmm
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
ori x14, x16, 1560
li x11, 2415919057
lwu x17, 14(x11)
c.li x13, -19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
remw x19, x18, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x15
remuw x18, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, frm, x13
srliw x20, x13, 2
li x17, 103
csrrw x20, fcsr, x17
li x8, 2415919052
flw f14, 5(x8)
csrrs x15, fflags, x0
fminm.d f16, f13, f19
csrrs x16, fflags, x0
remw x16, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x13, x13
slt x13, x20, x17
c.lui x15, 0x1e
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x19, x20, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x16, x20
and x16, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x13, x14
fmaxm.s f13, f19, f18
csrrs x19, fflags, x0
fltq.s x16, f17, f18
csrrs x13, fflags, x0
mul x18, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919072
ld x16, 14(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 30007410035983413 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f19, f20, f14
csrrs x14, fflags, x0
fltq.s x17, f13, f15
csrrs x16, fflags, x0
froundnx.s f20, f16, dyn
csrrs x18, fflags, x0
divuw x13, x14, x16
c.or x14, x14
li x11, 2415919057
lb x17, 12(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
and x17, x14, x13
fle.d x17, f17, f20
csrrs x15, fflags, x0
fence.i
fence w, iw
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 16(x9)
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x14
c.nop
fence.i
fence.i
fnmsub.s f19, f15, f15, f14, rdn
csrrs x14, fflags, x0
c.addw x14, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f16, f13, rne
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7274677686188861039 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2125533901860588655 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f15, dyn # Post data-sensitive cleanup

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