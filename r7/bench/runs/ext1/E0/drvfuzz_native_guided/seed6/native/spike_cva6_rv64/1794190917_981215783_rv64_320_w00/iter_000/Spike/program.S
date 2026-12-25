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
li x13, 0x696bcc3c4582a0b0
li x14, 0xc5e9b9e5a6d046ba
li x15, 0xf66f1fd349980992
li x16, 0x957bb4154dc75e2f
li x17, 0xb649713211cdc156
li x18, 0x2ac79f8194bf53f2
li x19, 0xebf1511302625e26
li x20, 0xc853ba306850d40a
li x8, 0x9f4abc88ee982e20
fmv.d.x f13, x8
li x8, 0x55a60ce506eabaa3
fmv.d.x f14, x8
li x8, 0x58dc88a7d91a5d59
fmv.d.x f15, x8
li x8, 0x7fb799a1275b0c13
fmv.d.x f16, x8
li x8, 0xdccf6ca74cf8ae15
fmv.d.x f17, x8
li x8, 0x67addbba77989471
fmv.d.x f18, x8
li x8, 0x354a601ea6ef6f5c
fmv.d.x f19, x8
li x8, 0xf93de1404ccd8b92
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcf88b2c1c6153dff
sd x10, 0(x9)
li x10, 0xe1768601a3ac25c3
sd x10, 8(x9)
li x10, 0xb6ef73517fd6d238
sd x10, 16(x9)
li x10, 0x1e3ad3867a8053e2
sd x10, 24(x9)
li x10, 0x4177c284500a83ed
sd x10, 32(x9)
li x10, 0x98b561cd34d481dd
sd x10, 40(x9)
li x10, 0x56bc13adb1e3d90c
sd x10, 48(x9)
li x10, 0x7378dc01c239ddac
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
rem x19, x16, x16
fence.i
c.nop
fence.i
remu x13, x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f16, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 3(x8)
mul x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fcvt.l.s x16, f20, rdn
csrrs x19, fflags, x0
fsgnj.s f17, f16, f19
csrrs x14, fflags, x0
fence.i
mulhsu x17, x20, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
or x18, x18, x15
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
feq.s x16, f13, f17
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
fleq.d x13, f19, f19
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
add x16, x15, x18
fence iw, iw
fltq.s x19, f17, f19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x20, f13, f18
csrrs x14, fflags, x0
fsqrt.d f15, f17, dyn
csrrs x16, fflags, x0
c.addw x13, x13
c.or x15, x13
fnmadd.d f16, f17, f19, f15, rmm
csrrs x20, fflags, x0
c.li x20, -24
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x17
fcvt.s.w f20, x17, dyn
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x16
addiw x18, x17, 1141
add x14, x18, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
sraw x18, x13, x15
fence.i
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x13, 29
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x14, x13
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x17
fence.i
li x20, -753465616725173468
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x20
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x15, -251
div x15, x18, x16
fround.s f20, f18, rdn
csrrs x13, fflags, x0
csrrwi x13, instret, 17
fminm.s f17, f20, f14
csrrs x15, fflags, x0
xor x16, x19, x16
c.xor x14, x15
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f16, f18, f20
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 30
fcvt.s.l f20, x18, rtz
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 0
fli.s f16, 0.3125
csrrs x20, fflags, x0
fleq.s x19, f18, f19
csrrs x13, fflags, x0
flt.s x20, f17, f19
csrrs x19, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f20, f20, f20, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x18, x13, 1334
fltq.d x14, f19, f19
csrrs x14, fflags, x0
li x10, 2415919047
c.sw x14, 0(x10)
fence.i
csrrwi x18, fcsr, 8
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 5(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f16, f16, f19, f20, rmm
csrrs x17, fflags, x0
srliw x16, x19, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919037
lbu x15, 8(x11)
c.subw x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f18, f19, f15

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