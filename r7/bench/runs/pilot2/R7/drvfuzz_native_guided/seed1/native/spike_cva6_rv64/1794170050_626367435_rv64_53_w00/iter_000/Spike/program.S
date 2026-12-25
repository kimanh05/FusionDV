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
li x13, 0x7a574ca1b5a7b0e6
li x14, 0x3842fc3330d2610
li x15, 0x50a37b10127c50d8
li x16, 0x4d6dac60114b879c
li x17, 0xe7322f27badd7626
li x18, 0x2d1c2216342e5d38
li x19, 0x60b0244e8fa5f0d6
li x20, 0xaf53730af91abbba
li x8, 0xedb9f06b274cf105
fmv.d.x f13, x8
li x8, 0xa9dabaf31a85eec3
fmv.d.x f14, x8
li x8, 0x26ce627069cb0ac8
fmv.d.x f15, x8
li x8, 0x6cd60d32ce05691a
fmv.d.x f16, x8
li x8, 0x6750352f9619181f
fmv.d.x f17, x8
li x8, 0xeca69396b67fe654
fmv.d.x f18, x8
li x8, 0xf06c1b0365b26c33
fmv.d.x f19, x8
li x8, 0x6b018056ec43ce7b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe8879d872424100b
sd x10, 0(x9)
li x10, 0x262250a31ebfa229
sd x10, 8(x9)
li x10, 0xf32f1b4e64f146f
sd x10, 16(x9)
li x10, 0xe8b6c971aea16c60
sd x10, 24(x9)
li x10, 0xde39b77a16965250
sd x10, 32(x9)
li x10, 0x70326849e4b853d4
sd x10, 40(x9)
li x10, 0x58613aa3ad645e67
sd x10, 48(x9)
li x10, 0xb261b81dee0a7e29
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
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x19
fcvt.s.d f20, f18, rup
csrrs x15, fflags, x0
ori x13, x15, -927
li x8, 2415919032
sd x14, 2(x8)
fminm.d f20, f19, f16
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f19, f18, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x18, dcsr, 14
c.mv x14, x14
fence.i
fsgnjx.d f14, f14, f13
csrrs x15, fflags, x0
fcvt.w.s x15, f16, rtz
csrrs x20, fflags, x0
c.nop
froundnx.d f15, f13, dyn
csrrs x17, fflags, x0
csrrsi x15, dpc, 30
and x17, x13, x17
c.slli x18, 14
fence.i
xor x15, x15, x20
fli.s f18, 0x1.0p-15
csrrs x13, fflags, x0
fli.s f18, 4.0
csrrs x19, fflags, x0
flt.d x15, f16, f17
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fnmsub.d f17, f16, f16, f14, rtz
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x17, fflags, x0
li x10, 2415919070
c.sd x14, 8(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 18
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x13, 29
fence.i
divu x19, x20, x18
mulw x13, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.s x17, f17, dyn
csrrs x20, fflags, x0
fdiv.d f16, f18, f18, rtz
csrrs x13, fflags, x0
c.srai x14, 41
fcvt.lu.d x19, f14, rne
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x20, f16
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
feq.s x14, f20, f13
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x18, x15, x18
or x13, x13, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 16(x8)
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x19, x17, x15
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x14
c.nop
c.addw x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919064
c.ld x15, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x19, x19
fltq.s x15, f17, f20
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 4(x11)
li x10, 2415919064
c.sd x15, 0(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x20, fflags, x0
add x18, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x19, x14, x20
mulhsu x19, x20, x13
fsqrt.s f16, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x13, 60
fence.i
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x11)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x12)
fence.i
remuw x17, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f17, f14, f17
csrrs x18, fflags, x0
fsqrt.d f20, f13, dyn
csrrs x14, fflags, x0
fence.i
li x9, 2415919066
lh x16, 6(x9)
li x15, 12
csrrw x17, fflags, x15
addw x13, x14, x15
fence.i
fadd.s f16, f18, f18, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1944801967 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 329783208 # Pseudo instruction for data-sensitive setup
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