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
li x13, 0x6838ddfd31985922
li x14, 0x99d2bd46cefd0178
li x15, 0xf9ae0df8eccf498f
li x16, 0x799031f26dd714f4
li x17, 0x7000b68f47d511b2
li x18, 0x47c9261ce96b0b78
li x19, 0x9043d2a80e84408f
li x20, 0xb9e1414ac2a59782
li x8, 0x60afa99da4a5cb61
fmv.d.x f13, x8
li x8, 0x2b69d70aef0df80f
fmv.d.x f14, x8
li x8, 0x660e3549af62047c
fmv.d.x f15, x8
li x8, 0xbe7f61dcc8502a01
fmv.d.x f16, x8
li x8, 0x28a90900ee0f40e9
fmv.d.x f17, x8
li x8, 0xd18016e61df20d33
fmv.d.x f18, x8
li x8, 0x162339e44b6dc9d1
fmv.d.x f19, x8
li x8, 0x3f3a3ab11ff73644
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x939580f0b7cf2dfb
sd x10, 0(x9)
li x10, 0xcbf173650d55d8bc
sd x10, 8(x9)
li x10, 0x205b726cb30d0128
sd x10, 16(x9)
li x10, 0xdf12021f59e721de
sd x10, 24(x9)
li x10, 0x2064347803d2d856
sd x10, 32(x9)
li x10, 0x3fc42ede65b49e54
sd x10, 40(x9)
li x10, 0x2277be8e7f7d3b46
sd x10, 48(x9)
li x10, 0xd5d43fbbfa690d1c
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
fmaxm.s f15, f15, f20
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, dyn
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, 17
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x15
li x2, 2415919067
c.lwsp x15, 12(sp)
fclass.d x18, f18
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f13, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919045
c.ld x14, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.wu f20, x13, dyn
csrrs x15, fflags, x0
fcvt.wu.s x19, f18, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
divu x14, x20, x14
li x11, 2415919072
c.ld x13, 8(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x15, fflags, x0
srli x17, x15, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srai x18, x18, 5
fence.i
fmaxm.d f15, f14, f16
csrrs x17, fflags, x0
divuw x18, x19, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x19
div x19, x16, x17
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775793
csrrc x17, mcause, x20
fcvt.s.lu f19, x20, rup
csrrs x19, fflags, x0
c.sub x15, x13
fsub.s f17, f14, f18, rup
csrrs x19, fflags, x0
fence.i
remw x17, x18, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x15, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 8(x8)
csrrs x17, fflags, x0
divuw x19, x13, x15
c.mv x16, x14
fmsub.s f15, f17, f19, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 296848096 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 340291069 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 2(x8)
fli.s f18, 4.0
csrrs x13, fflags, x0
fli.d f13, 0x1.0p-4
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x14
rem x18, x20, x16
li x9, 2415919034
lwu x16, 1(x9)
sub x13, x20, x19
fence.i
c.subw x13, x15
lui x18, 684032
c.subw x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmax.s f13, f16, f16
csrrs x17, fflags, x0
fence.i
li x10, 2415919070
sb x20, 15(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 9
fcvt.d.wu f13, x16
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 8(x9)
li x11, 2415919038
sb x13, 8(x11)
fli.d f18, 0.3125
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x14
srli x19, x20, 6
c.addiw x20, -11
fdiv.d f20, f19, f19, rdn
csrrs x14, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
fence.i
mulh x17, x14, x17
fence.i
fmaxm.s f14, f18, f19
csrrs x13, fflags, x0
c.lui x20, 0x1
fcvt.l.d x16, f15, rtz
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand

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