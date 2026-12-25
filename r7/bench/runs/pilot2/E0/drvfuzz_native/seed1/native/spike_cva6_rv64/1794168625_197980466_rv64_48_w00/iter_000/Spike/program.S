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
li x13, 0x474fcf3986756e8c
li x14, 0x19a3069661a395f6
li x15, 0x920a43b5e781ed39
li x16, 0xaa5f016290e063b5
li x17, 0x722db61ad4532519
li x18, 0x207c6271a3a69a02
li x19, 0xf7f862bcbb23f2d7
li x20, 0x4ad555384148aea
li x8, 0xee8e369f16ac7340
fmv.d.x f13, x8
li x8, 0x76c5a9f744a24acd
fmv.d.x f14, x8
li x8, 0x5c7a3e9823d97437
fmv.d.x f15, x8
li x8, 0xf5df8130f1c8b42d
fmv.d.x f16, x8
li x8, 0x29c598f56d16eee4
fmv.d.x f17, x8
li x8, 0x990608bac5cb990e
fmv.d.x f18, x8
li x8, 0xc289c3674f81e2cd
fmv.d.x f19, x8
li x8, 0xcb43a92717095577
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x298f2451b76eb018
sd x10, 0(x9)
li x10, 0x7adc5e6a60e8a72b
sd x10, 8(x9)
li x10, 0xdffbc33c8c76e5bd
sd x10, 16(x9)
li x10, 0xf48f00ab859171a0
sd x10, 24(x9)
li x10, 0xbbb764a7bd939c1a
sd x10, 32(x9)
li x10, 0x1010634919119e05
sd x10, 40(x9)
li x10, 0x79e2d009eb4955b1
sd x10, 48(x9)
li x10, 0xbe8777ebc455f4f3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.slli x20, 34
c.lui x18, 0x1e
li x10, 2415919048
lwu x16, 12(x10)
fltq.d x18, f13, f16
csrrs x14, fflags, x0
li x12, 2415919062
fld f15, 10(x12)
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 30
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x16, fflags, x0
li x2, 2415919053
c.sdsp x20, 0(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x18
c.or x15, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence iw, w
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x20
li x9, 2415919040
c.sd x14, 16(x9)
fcvt.s.lu f14, x19, rtz
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x14
fmv.w.x f14, x13
csrrs x19, fflags, x0
fsgnjx.d f18, f17, f19
csrrs x18, fflags, x0
c.lui x17, 0xfffea
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x19, x18, x14
mulw x17, x18, x19
c.and x14, x13
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 15(x8)
fcvt.lu.d x17, f13, rtz
csrrs x18, fflags, x0
fround.s f19, f20, rne
csrrs x20, fflags, x0
ori x18, x17, 997
c.srai x15, 42
fdiv.s f17, f13, f14, dyn
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x16
fdiv.d f18, f16, f20, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x18, x14
froundnx.s f19, f13, rup
csrrs x16, fflags, x0
fence.i
fleq.d x13, f16, f16
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1380589598 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3034311599 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmv.w.x f19, x13
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919067
sh x19, 15(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x14
c.add x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x13, x15, x15
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
fence.i
li x12, 2415919032
c.lw x15, 16(x12)
li x8, 2415919072
fsd f17, 2(x8)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3248758269574929001 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
flt.s x19, f15, f18
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x14
fmv.x.w x18, f20
csrrs x14, fflags, x0
fmv.d.x f16, x14
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x13, x17, 15
fmax.d f20, f13, f20
csrrs x15, fflags, x0
c.mv x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x14
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x19
fcvt.w.d x14, f19, rup
csrrs x17, fflags, x0
flt.d x17, f16, f17
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f17, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919045
c.swsp x17, 8(sp)
fround.s f18, f14, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
fsub.s f13, f15, f19, rtz
csrrs x15, fflags, x0
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 11(x12)
fcvt.s.wu f20, x14, dyn
csrrs x18, fflags, x0
li x9, 2415919051
flw f17, 15(x9)
csrrs x19, fflags, x0
divw x19, x20, x18
li x8, 2415919048
sb x17, 0(x8)
mulhsu x20, x14, x13
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x20, 1918
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x19
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 14(x10)
csrrs x20, fflags, x0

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