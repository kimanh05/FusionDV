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
li x13, 0xd6d3da488ad9f00d
li x14, 0xc40ca5fb703af20b
li x15, 0x5666b24639a0c34c
li x16, 0xf0c4be95c0666a7
li x17, 0x17b2007d75197762
li x18, 0x5427d5d75433bff3
li x19, 0xb8d4d2eecced1185
li x20, 0x11a340766dced103
li x8, 0x934e5d4c4302b2a6
fmv.d.x f13, x8
li x8, 0x9094927441fd6eb6
fmv.d.x f14, x8
li x8, 0xdbc15affa807349f
fmv.d.x f15, x8
li x8, 0x6f5d3bfb894e9fd0
fmv.d.x f16, x8
li x8, 0x10ae2a38a9f2364f
fmv.d.x f17, x8
li x8, 0xed9022f3c7a7f22a
fmv.d.x f18, x8
li x8, 0x6f2ee4faf52403d9
fmv.d.x f19, x8
li x8, 0x5fa6dc3cdc5a53f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d5d4409c4c43d1f
sd x10, 0(x9)
li x10, 0x29899b4d5875656e
sd x10, 8(x9)
li x10, 0xf5c0290b19676b1b
sd x10, 16(x9)
li x10, 0xd139a2482b4b9d3
sd x10, 24(x9)
li x10, 0xfb0d5c8a9dcce6a6
sd x10, 32(x9)
li x10, 0x1a0d342cab3c2f86
sd x10, 40(x9)
li x10, 0x7640288c4a9640f2
sd x10, 48(x9)
li x10, 0xed9441f8226fd50d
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
li x11, 2415919051
lwu x13, 1(x11)
li x2, 2415919053
c.swsp x17, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 16
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x15
fminm.d f13, f16, f18
csrrs x20, fflags, x0
fcvt.s.d f15, f19, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fcvt.d.lu f15, x13, dyn
csrrs x20, fflags, x0
li x2, 2415919048
c.swsp x18, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x20, fflags, x0
li x2, 2415919055
c.swsp x20, 16(sp)
fround.s f19, f16, rup
csrrs x15, fflags, x0
fltq.d x19, f13, f16
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -10
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 13
fminm.s f20, f18, f18
csrrs x15, fflags, x0
fminm.s f13, f13, f15
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x18
fcvt.d.s f13, f18
csrrs x18, fflags, x0
li x15, -3047119712645682467
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x15
fence ior, rw
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fmul.s f17, f14, f19, rup
csrrs x15, fflags, x0
c.lui x19, 0xffff1
fence.i
csrrci x18, mtval2, 30
fmv.x.d x18, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x20
fence.i
c.sub x14, x15
fnmsub.s f15, f18, f16, f18, dyn
csrrs x20, fflags, x0
fcvt.s.w f19, x20, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x19, x20, x13
fcvt.w.d x18, f13, rne
csrrs x19, fflags, x0
li x10, 2415919040
c.lw x15, 4(x10)
fle.s x13, f17, f20
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x20, fflags, x0
fmaxm.s f20, f14, f13
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 10(x8)
csrrs x15, fflags, x0
fadd.d f16, f17, f18, dyn
csrrs x17, fflags, x0
sltiu x13, x20, 988
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919040
sw x19, 1(x8)
li x9, 2415919040
sw x18, 12(x9)
addiw x17, x20, 1183
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f16, x13
csrrs x20, fflags, x0
fmin.d f13, f17, f18
csrrs x15, fflags, x0
fnmadd.s f18, f17, f16, f18, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x13
fmaxm.d f18, f13, f18
csrrs x18, fflags, x0
c.addi x13, -8
feq.s x15, f20, f13
csrrs x16, fflags, x0
sra x19, x15, x19
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rup
csrrs x17, fflags, x0
rem x18, x13, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 24
c.addw x15, x14
c.srli x13, 12
c.sub x13, x13
li x2, 2415919061
c.sdsp x20, 16(sp)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0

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