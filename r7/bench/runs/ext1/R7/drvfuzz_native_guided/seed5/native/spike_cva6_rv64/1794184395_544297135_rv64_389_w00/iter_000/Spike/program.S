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
li x13, 0x3eaa6994b5e33411
li x14, 0x8c17415e8e759b74
li x15, 0xfba3aa94d6001458
li x16, 0x1be1bab1fe84ba16
li x17, 0x875a7e0c364f2a
li x18, 0xa6f0d3b48d02ef02
li x19, 0x7df826d74beeb88d
li x20, 0x1230667d493c7901
li x8, 0xc4214af2f5834114
fmv.d.x f13, x8
li x8, 0xc1bd4ee008afa3b4
fmv.d.x f14, x8
li x8, 0x8325ee5e852e3379
fmv.d.x f15, x8
li x8, 0xcb1681e23c4fd33f
fmv.d.x f16, x8
li x8, 0x57d65bf80f8b1d9c
fmv.d.x f17, x8
li x8, 0x3ee85169675b4ce1
fmv.d.x f18, x8
li x8, 0x99d307f0f03eed52
fmv.d.x f19, x8
li x8, 0x345acbd65b8b5beb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x19cee0d79b49cd68
sd x10, 0(x9)
li x10, 0x87a8deb905ff35e7
sd x10, 8(x9)
li x10, 0xcae4544da5e0a68
sd x10, 16(x9)
li x10, 0xe482f2f3a040205c
sd x10, 24(x9)
li x10, 0x1f017eadc5042f7a
sd x10, 32(x9)
li x10, 0xd9712130f0726f80
sd x10, 40(x9)
li x10, 0x8b76dd8dc6aec26c
sd x10, 48(x9)
li x10, 0x2d9df3bcb36ed12
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x15
remu x18, x13, x14
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 2(x10)
froundnx.d f16, f15, dyn
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rmm
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x10)
fcvt.d.s f19, f20
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
feq.s x19, f18, f19
csrrs x18, fflags, x0
divu x13, x15, x18
subw x15, x17, x15
fcvtmod.w.d x16, f17, rtz
csrrs x15, fflags, x0
fcvt.s.wu f15, x20, rup
csrrs x20, fflags, x0
li x8, 2415919057
flw f17, 4(x8)
csrrs x14, fflags, x0
c.or x15, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x15, x15
fcvt.d.w f17, x16
csrrs x14, fflags, x0
fsgnjx.s f16, f17, f13
csrrs x20, fflags, x0
srli x17, x14, 2
li x19, -6351044018879770963
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, instret, x19
lui x13, 405504
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
fmv.x.w x14, f17
csrrs x14, fflags, x0
fence.i
fence.i
fmax.d f14, f18, f18
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x13, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x15, f16, f14
csrrs x13, fflags, x0
fcvt.s.d f17, f16, rmm
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x19, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
feq.d x19, f14, f19
csrrs x20, fflags, x0
fsub.d f19, f13, f13, rmm
csrrs x19, fflags, x0
fleq.d x20, f13, f19
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x18
li x12, 2415919039
c.ld x15, 0(x12)
fence.tso
srai x13, x16, 34
c.lui x14, 0xd
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x20, -254
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 53
srai x15, x19, 30
fence w, w
fmin.d f19, f19, f18
csrrs x19, fflags, x0
fsqrt.s f18, f16, rtz
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x13
fsgnj.d f18, f13, f13
csrrs x16, fflags, x0
fleq.s x17, f20, f18
csrrs x15, fflags, x0
li x19, 1091092176
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, dcsr, x19
srli x18, x20, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 30
fnmsub.d f17, f19, f15, f17, rdn
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 13(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x18
fence.i
mulw x15, x17, x14
li x12, 2415919041
c.sd x15, 16(x12)
mulhsu x17, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.mv x14, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 4(x10)
fence.i
fsgnjn.s f18, f15, f15
csrrs x16, fflags, x0
fcvt.s.wu f17, x17, rup
csrrs x18, fflags, x0
li x10, 2415919053
sd x17, 14(x10)
fcvt.wu.d x19, f15, rmm
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
srli x13, x18, 0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, dyn
csrrs x20, fflags, x0
li x18, -5430068102047066960
li x18, 2147483647 # SDModel boundary_value: integer boundary operand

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