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
li x13, 0x4db72b901d71bae6
li x14, 0xf592095f76c1fac4
li x15, 0x831ebe0b3203172c
li x16, 0x3d9159f277bad59c
li x17, 0xeba1f2471389e263
li x18, 0xbbd94fca4b7d50dc
li x19, 0xeebe06dfa4aaa4d9
li x20, 0x26339660fd4f0910
li x8, 0x28372f97f79353b2
fmv.d.x f13, x8
li x8, 0xfa1f0297b846049b
fmv.d.x f14, x8
li x8, 0x9ee95c7a312b7f3e
fmv.d.x f15, x8
li x8, 0x49ecf17f1580be
fmv.d.x f16, x8
li x8, 0xfdd64305e636b6d0
fmv.d.x f17, x8
li x8, 0x81cdb2ae580c8848
fmv.d.x f18, x8
li x8, 0x6d78a8c3973bf49d
fmv.d.x f19, x8
li x8, 0x3ba128559bc4e779
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c33875f9fad9f1e
sd x10, 0(x9)
li x10, 0xef62bc2ab8cdb440
sd x10, 8(x9)
li x10, 0xb668f25f8a369214
sd x10, 16(x9)
li x10, 0x6e3a6c029be7bea4
sd x10, 24(x9)
li x10, 0xf13f35a4a34852be
sd x10, 32(x9)
li x10, 0xf468a0872a63d16
sd x10, 40(x9)
li x10, 0xc6574379ac46c393
sd x10, 48(x9)
li x10, 0x92bd1f3e1d09570e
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
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulw x15, x13, x20
remuw x20, x14, x14
mulhsu x20, x20, x14
fsgnjn.s f20, f20, f13
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, dyn
csrrs x17, fflags, x0
fmax.s f15, f20, f15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f16, f17, f18, f14, dyn
csrrs x16, fflags, x0
divu x15, x17, x14
remuw x13, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.wu f13, x14, rtz
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x13, f15, f15
csrrs x14, fflags, x0
fcvt.d.s f17, f20
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f20, f20, dyn
csrrs x16, fflags, x0
fence.i
fmaxm.d f14, f15, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 16(x10)
csrrs x20, fflags, x0
fnmsub.d f15, f14, f13, f13, rtz
csrrs x13, fflags, x0
fence.i
li x17, -4913686163178627957
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch0, x17
slti x17, x18, -1815
addiw x14, x13, 606
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 14(x8)
fadd.d f19, f16, f20, dyn
csrrs x14, fflags, x0
li x10, 2415919053
lw x20, 4(x10)
fsgnj.s f16, f14, f19
csrrs x17, fflags, x0
li x8, 2415919035
lh x16, 6(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
srai x18, x17, 7
fcvt.d.lu f17, x18, rtz
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x15, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x19
c.ebreak
fcvt.d.wu f17, x13
csrrs x17, fflags, x0
add x19, x13, x19
fmaxm.d f15, f18, f14
csrrs x14, fflags, x0
c.addw x14, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fmv.x.w x17, f14
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 18
fli.d f17, 1.75
csrrs x19, fflags, x0
c.sub x14, x14
li x2, 2415919057
c.lwsp x14, 4(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 15(x8)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x16, mscratch, 31
fence.i
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x18
c.sub x14, x14
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x15, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x17, x18, 21
li x14, 6360714871137501856
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x14
fmsub.d f19, f19, f15, f20, dyn
csrrs x14, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
mulh x18, x15, x18
fence.i
divuw x18, x17, x14
li x10, 2415919033
lbu x19, 1(x10)
c.mv x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x16, x15
c.lui x14, 0xfffeb
fcvt.lu.d x15, f19, rup
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 5(x10)
fmul.d f19, f17, f14, dyn
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
c.ebreak
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x20, x14
remw x19, x20, x13
li x2, 2415919038
c.sdsp x15, 0(sp)
li x16, 76
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, fcsr, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, dyn # Post data-sensitive cleanup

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