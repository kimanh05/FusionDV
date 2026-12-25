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
li x13, 0x87ff242130501740
li x14, 0xbf6e2d284e6a12cb
li x15, 0xc10cb7a3e9bffe13
li x16, 0x3e70f85a1ade2874
li x17, 0x77f559db9f622679
li x18, 0x425a0ffb68628877
li x19, 0x18693dd9be0fd1ca
li x20, 0x526fbcdb7d3f12fb
li x8, 0x9376fce16aa155a
fmv.d.x f13, x8
li x8, 0x8b6aff6493d9389e
fmv.d.x f14, x8
li x8, 0x8157c0dfcfa19b6c
fmv.d.x f15, x8
li x8, 0xd18e572f5b599aab
fmv.d.x f16, x8
li x8, 0x70b9f7e92b726228
fmv.d.x f17, x8
li x8, 0x5e9d1264e0772963
fmv.d.x f18, x8
li x8, 0xb822c6b6cef977a4
fmv.d.x f19, x8
li x8, 0x16268442f6ae9f37
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbc24bf5562430f57
sd x10, 0(x9)
li x10, 0x983061387cee03d4
sd x10, 8(x9)
li x10, 0xdd00ae3f83215f6b
sd x10, 16(x9)
li x10, 0x34306def4cc28a88
sd x10, 24(x9)
li x10, 0x88418f57cec36cad
sd x10, 32(x9)
li x10, 0x986fa7b94f94489
sd x10, 40(x9)
li x10, 0x93304bce9c808c6d
sd x10, 48(x9)
li x10, 0x2072224a5e980901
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
fsgnjx.s f19, f18, f15
csrrs x13, fflags, x0
c.subw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919045
c.swsp x13, 0(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 1980
li x10, 2415919072
lbu x13, 9(x10)
fcvt.w.d x18, f18, rmm
csrrs x15, fflags, x0
fence.i
fadd.s f16, f14, f16, rne
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rup
csrrs x15, fflags, x0
fmul.s f19, f17, f18, rdn
csrrs x17, fflags, x0
c.andi x14, 1
remu x14, x18, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x16, x20
fcvt.s.d f19, f20, rtz
csrrs x13, fflags, x0
fle.d x20, f19, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x16
li x9, 2415919050
lbu x19, 6(x9)
remuw x18, x14, x17
fence.i
fence.i
fcvt.d.w f20, x16
csrrs x15, fflags, x0
csrrwi x15, instret, 27
divw x20, x16, x16
srli x20, x14, 2
c.addiw x18, 2
fli.s f18, 0.75
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x13
xori x19, x14, -963
fence.i
fcvt.d.s f16, f16
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 35
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919061
c.sdsp x15, 16(sp)
flt.d x20, f17, f13
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x18, fflags, x0
c.lui x13, 0x1f
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -2012
c.nop
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x13
addiw x15, x16, -204
c.addw x13, x15
fence.i
fence.i
fence.i
li x8, 2415919034
c.lw x13, 4(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x14, 333
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x14
li x9, 2415919047
c.ld x13, 8(x9)
fence.i
fmin.d f18, f18, f18
csrrs x16, fflags, x0
fnmsub.s f16, f19, f14, f15, rmm
csrrs x16, fflags, x0
fence.i
fence.tso
c.li x17, -29
fmv.w.x f18, x14
csrrs x20, fflags, x0
fltq.s x14, f16, f19
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 16(x9)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x17, 53
fence.i
fsgnjx.s f18, f17, f17
csrrs x20, fflags, x0
c.addi x14, -2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f16, x19, rmm
csrrs x13, fflags, x0
li x11, 2415919062
c.ld x14, 8(x11)
li x9, 2415919062
c.sw x13, 12(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 13(x9)
or x20, x18, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x15, -1483
c.xor x15, x14
fnmsub.s f20, f15, f16, f19, rmm
csrrs x20, fflags, x0
fsqrt.s f17, f16, dyn
csrrs x14, fflags, x0
csrrwi x18, fcsr, 26
fmadd.d f14, f17, f14, f13, dyn
csrrs x18, fflags, x0
fmsub.d f15, f20, f17, f17, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x16, instret, 23
csrrwi x13, cycle, 1
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x19
remuw x13, x15, x19
mul x14, x20, x18
divu x17, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x14, f13, rdn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x15
remuw x15, x15, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 13
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 2(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup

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