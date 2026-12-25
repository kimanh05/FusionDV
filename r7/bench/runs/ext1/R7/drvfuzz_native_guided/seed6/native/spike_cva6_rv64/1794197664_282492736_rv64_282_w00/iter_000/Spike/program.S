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
li x13, 0xb1e40862c8c642d5
li x14, 0x7809612f496b0132
li x15, 0x1022543f72bbf7d6
li x16, 0x3816c07d70f05c66
li x17, 0x6680bd42cafbb8b5
li x18, 0xf80e89f001dd24e0
li x19, 0x9d82e5b925afc652
li x20, 0x6dc19b543772201e
li x8, 0xa1699f8b365321b2
fmv.d.x f13, x8
li x8, 0xee320e0f7a092705
fmv.d.x f14, x8
li x8, 0x6fb19b8cc5ac8ddd
fmv.d.x f15, x8
li x8, 0xea1cc4de0414884
fmv.d.x f16, x8
li x8, 0xd0618537c9021786
fmv.d.x f17, x8
li x8, 0x4447ae33ec5019cb
fmv.d.x f18, x8
li x8, 0xe96b151f1d282ede
fmv.d.x f19, x8
li x8, 0x340022045857611b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf13411063a505a53
sd x10, 0(x9)
li x10, 0x6f5feef4f40f7339
sd x10, 8(x9)
li x10, 0xc2463249cf1cf4f2
sd x10, 16(x9)
li x10, 0xf0e6b19f493e7927
sd x10, 24(x9)
li x10, 0x6df3205ba819f2ff
sd x10, 32(x9)
li x10, 0xbe57efd7477fea5a
sd x10, 40(x9)
li x10, 0x71e4843d483dbe6a
sd x10, 48(x9)
li x10, 0x9f0f49cefc85db98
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
c.subw x15, x14
divuw x18, x16, x13
li x8, 2415919046
ld x17, 3(x8)
subw x15, x15, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, rmm
csrrs x13, fflags, x0
fence.i
c.srli x14, 54
sraiw x18, x14, 13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fnmadd.d f18, f19, f20, f18, dyn
csrrs x13, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x8)
fsgnjx.s f18, f16, f18
csrrs x17, fflags, x0
fmax.d f19, f17, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x19, 23
c.xor x13, x15
fmul.s f16, f19, f19, dyn
csrrs x19, fflags, x0
fsqrt.d f13, f15, dyn
csrrs x20, fflags, x0
fence.tso
fround.d f17, f14, rup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 1604
li x12, 2415919045
c.sd x14, 8(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f13, f18, f14, f14, dyn
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1771822874 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x15, 17
fminm.d f15, f19, f14
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
li x2, 2415919072
c.lwsp x13, 4(sp)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x17, x15, x15
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x13
fence.i
fence.i
fcvt.d.lu f20, x20, dyn
csrrs x19, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 6(x12)
fminm.d f20, f17, f20
csrrs x17, fflags, x0
fence.i
feq.d x15, f19, f14
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
divw x15, x16, x14
li x19, 5538502064056194914
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f20, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919039
lb x20, 15(x8)
fmaxm.d f18, f18, f18
csrrs x14, fflags, x0
fence.tso
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rdn
csrrs x19, fflags, x0
fsgnjn.s f18, f19, f15
csrrs x14, fflags, x0
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fround.d f19, f17, rdn
csrrs x16, fflags, x0
fcvt.wu.s x20, f18, dyn
csrrs x19, fflags, x0
c.nop
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x19, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x13
fleq.d x16, f15, f19
csrrs x19, fflags, x0
fence.i
fmaxm.s f20, f16, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919034
lw x20, 11(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4610675381348199071 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4157866165857397921 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x15
fmv.x.d x19, f17
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
fle.s x13, f17, f17
csrrs x17, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x14, -1053
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x19
fmaxm.s f16, f16, f19
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x19, x16
fence.tso
fmax.d f19, f16, f19
csrrs x15, fflags, x0
c.xor x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x17, -1842
mulhsu x14, x20, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x17, x19, -1288
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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