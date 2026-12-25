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
li x13, 0x96a07971a057424e
li x14, 0xba9d5729bbf9efb0
li x15, 0x603b8b946718f058
li x16, 0xc7e44dcded3b5557
li x17, 0x49524335ca0d6e0b
li x18, 0xe4e763b1511ed16c
li x19, 0x38cb5b7919fc4537
li x20, 0xd4cb959ac4e7b664
li x8, 0x25948607c6bfac91
fmv.d.x f13, x8
li x8, 0x6d29b7e0a19f5740
fmv.d.x f14, x8
li x8, 0xc17306416aa5bc42
fmv.d.x f15, x8
li x8, 0x2f23f52105ae4d88
fmv.d.x f16, x8
li x8, 0x34fe79903981c444
fmv.d.x f17, x8
li x8, 0x5fca5c0453eaab6d
fmv.d.x f18, x8
li x8, 0x44af0ab80c80489c
fmv.d.x f19, x8
li x8, 0x546c10c3547568e6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfb642a7ec6aada38
sd x10, 0(x9)
li x10, 0x82e68f189b8e2598
sd x10, 8(x9)
li x10, 0x5359f505a75db8
sd x10, 16(x9)
li x10, 0x3c7e7531ad43542b
sd x10, 24(x9)
li x10, 0xd8aa9ff2d3250ca9
sd x10, 32(x9)
li x10, 0x3b2c419c704ab77e
sd x10, 40(x9)
li x10, 0xbde0e2e5321e2ba4
sd x10, 48(x9)
li x10, 0x6ed33e794c229c95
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x19
fmax.s f14, f17, f17
csrrs x17, fflags, x0
fsgnjn.s f16, f13, f19
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x17
fle.d x17, f19, f20
csrrs x13, fflags, x0
c.li x15, 6
c.andi x15, 28
li x16, 4
csrrc x17, fflags, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f19, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x19, x13, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, dyn
csrrs x16, fflags, x0
c.lui x15, 0xc
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x17, -695
fsub.s f18, f20, f16, rne
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x15, x16, x18
c.mv x14, x19
c.andi x14, -29
fence.i
c.srai x14, 1
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x18, f20, f20
csrrs x14, fflags, x0
fleq.d x18, f19, f18
csrrs x17, fflags, x0
fmaxm.d f18, f19, f18
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x18
fmax.s f14, f16, f19
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x13, x13
fence.i
fsgnj.s f16, f13, f13
csrrs x13, fflags, x0
fmin.d f13, f17, f14
csrrs x17, fflags, x0
sraw x17, x15, x18
fround.d f19, f20, dyn
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x14, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x15, x20
fmv.x.w x14, f19
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x13, x20, 42
fcvt.wu.s x19, f19, dyn
csrrs x19, fflags, x0
fcvt.wu.s x20, f14, rdn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x17, -270
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 12
c.ebreak
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x16
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 15(x10)
addw x16, x13, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 47
mulhu x16, x15, x20
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x16
fence.i
c.sub x13, x14
srliw x19, x19, 15
fmv.w.x f18, x18
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x16, x16, 28
mulh x16, x16, x15
fence.i
srai x20, x14, 28
li x2, 2415919042
c.lwsp x13, 12(sp)
c.addw x15, x14
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x15
feq.s x18, f17, f16
csrrs x16, fflags, x0
fence.i
c.or x14, x14
add x18, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x20
c.or x14, x13
fence.i
sraw x15, x17, x14
fcvt.l.d x18, f17, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
fcvt.d.lu f14, x19, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
fcvt.lu.s x19, f14, rmm
csrrs x17, fflags, x0
remu x20, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access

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