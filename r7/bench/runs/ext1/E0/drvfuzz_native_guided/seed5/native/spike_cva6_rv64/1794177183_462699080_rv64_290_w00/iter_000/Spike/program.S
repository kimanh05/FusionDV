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
li x13, 0x96bb06513c5f7584
li x14, 0xe22f7fb5dc276143
li x15, 0x5ab81b23f5218e26
li x16, 0xdd4c78ea6dbb72a4
li x17, 0xf8c7f50c9b618d7f
li x18, 0x13146dc356004977
li x19, 0x409ee14581709e0d
li x20, 0xd3ba00b690cfed4f
li x8, 0x3f36fd2eded8dc1
fmv.d.x f13, x8
li x8, 0x44727c4d5cb6c88a
fmv.d.x f14, x8
li x8, 0x9ad0ddd3f8d5781c
fmv.d.x f15, x8
li x8, 0xc62eb189fe8e5080
fmv.d.x f16, x8
li x8, 0xe18098f883dcee70
fmv.d.x f17, x8
li x8, 0xd1affdcae26cabba
fmv.d.x f18, x8
li x8, 0xf1b84c1bc408df0c
fmv.d.x f19, x8
li x8, 0x39f332c34bea5374
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcac46636b545be38
sd x10, 0(x9)
li x10, 0x41858e99463dee85
sd x10, 8(x9)
li x10, 0x929dc2a5eb92a161
sd x10, 16(x9)
li x10, 0x2532ad3bf4f12b4e
sd x10, 24(x9)
li x10, 0x74170e8d9b940d0
sd x10, 32(x9)
li x10, 0xac888449f69b891e
sd x10, 40(x9)
li x10, 0xc8341d1a9af38d86
sd x10, 48(x9)
li x10, 0xa70ddbbb643c78f0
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, dyn
csrrs x19, fflags, x0
flt.s x13, f18, f18
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x20, x16, x15
rem x20, x17, x18
c.srli x13, 35
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x16, x15
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 11(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x16, x20, x18
feq.d x14, f15, f16
csrrs x13, fflags, x0
fsub.d f17, f19, f17, dyn
csrrs x20, fflags, x0
c.xor x15, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x13
fsgnjn.d f19, f14, f17
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fmaxm.s f16, f14, f16
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x19, x17
fltq.d x19, f20, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
divu x15, x20, x17
li x8, 2415919044
c.sd x14, 8(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 61
fsgnjn.d f15, f15, f15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 0x1.0p-8
csrrs x20, fflags, x0
li x10, 2415919068
c.sd x15, 8(x10)
fcvt.lu.d x16, f14, dyn
csrrs x19, fflags, x0
c.and x15, x13
li x9, 2415919034
ld x18, 6(x9)
fnmsub.d f13, f18, f15, f14, dyn
csrrs x14, fflags, x0
li x12, 2415919070
fsd f17, 2(x12)
csrrs x19, fflags, x0
froundnx.d f16, f19, rne
csrrs x19, fflags, x0
fcvt.wu.s x14, f13, dyn
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 53
fence.i
fadd.s f20, f15, f20, rtz
csrrs x16, fflags, x0
fcvt.d.l f13, x16, rmm
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
fence.i
fence.i
mulh x18, x20, x14
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x18
c.li x14, 21
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, dyn
csrrs x19, fflags, x0
c.addiw x19, 10
li x11, 2415919042
c.lw x13, 8(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x15
fle.s x18, f14, f13
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x16
li x9, 2415919042
sh x20, 12(x9)
li x11, 2415919064
flw f18, 16(x11)
csrrs x17, fflags, x0
fcvtmod.w.d x17, f18, rtz
csrrs x18, fflags, x0
fence.i
fli.d f16, 128.0
csrrs x18, fflags, x0
fltq.s x20, f14, f17
csrrs x19, fflags, x0
li x8, 2415919051
lhu x13, 13(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x15
c.and x14, x15
fadd.s f17, f17, f18, rne
csrrs x16, fflags, x0
mulw x15, x19, x18
csrrwi x20, fflags, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
srl x13, x18, x18
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -1247
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x13, x13, x16
fcvt.wu.s x19, f20, rup
csrrs x14, fflags, x0
c.nop
divw x20, x20, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x13, x19
fleq.s x13, f19, f13
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x18
fcvt.s.l f18, x20, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919061
fld f20, 15(x8)
csrrs x18, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x17, fflags, x0
fsgnjn.d f17, f16, f15
csrrs x20, fflags, x0
fnmsub.d f20, f13, f13, f17, dyn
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