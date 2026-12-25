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
li x13, 0x8d5160df9b4a9469
li x14, 0xed1c93b7519c8481
li x15, 0x27eb3eb9d51614f2
li x16, 0xe48573857c916222
li x17, 0x8d79a13dfbdda458
li x18, 0x2d2399843cc888b
li x19, 0x812e920efd8a9e81
li x20, 0x2079f2bb55bbb8d2
li x8, 0x9480adc6dd500a34
fmv.d.x f13, x8
li x8, 0x55f83d8f65790b3b
fmv.d.x f14, x8
li x8, 0x574993e7553b5443
fmv.d.x f15, x8
li x8, 0x1a7cb94691ffb4e8
fmv.d.x f16, x8
li x8, 0x2398a624f749d4db
fmv.d.x f17, x8
li x8, 0xcdab8a196dd89c91
fmv.d.x f18, x8
li x8, 0x65dfeed1190e90d4
fmv.d.x f19, x8
li x8, 0x203161de89a0397b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93ac0fefb6e97505
sd x10, 0(x9)
li x10, 0xd0d74dcb46729dce
sd x10, 8(x9)
li x10, 0xd165853003fc7ff3
sd x10, 16(x9)
li x10, 0x70b142e273291d9a
sd x10, 24(x9)
li x10, 0x47705cb2f201b1d
sd x10, 32(x9)
li x10, 0x807b81858b82d27e
sd x10, 40(x9)
li x10, 0xe007e319892294cf
sd x10, 48(x9)
li x10, 0xbf0e023a67957edb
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
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 113218144 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3865218370 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x13, x14, x19
c.ebreak
subw x19, x17, x16
fence.tso
fminm.s f18, f16, f16
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x14, fflags, x0
fcvt.s.d f14, f19, rmm
csrrs x18, fflags, x0
fcvt.lu.s x13, f18, rdn
csrrs x17, fflags, x0
fltq.d x18, f17, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x14, x17, x14
rem x20, x18, x19
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 9(x9)
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
fence.i
c.addw x15, x13
sraiw x13, x14, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6000812874838204727 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -974675105338731959 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x15
feq.d x18, f17, f16
csrrs x13, fflags, x0
fence.i
mulw x15, x17, x18
fence.i
li x19, 278436049709704470
csrrs x18, cycle, x19
fcvt.l.d x17, f14, rup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 6(x9)
csrrs x18, fflags, x0
fmaxm.d f19, f16, f14
csrrs x15, fflags, x0
remw x14, x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fdiv.s f15, f17, f15, rtz
csrrs x18, fflags, x0
divw x20, x20, x19
fsgnjx.d f15, f20, f13
csrrs x15, fflags, x0
sllw x20, x17, x14
c.li x14, -5
fence.i
fcvt.d.lu f18, x13, rne
csrrs x14, fflags, x0
c.sub x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, dyn
csrrs x20, fflags, x0
fsgnjn.d f18, f17, f14
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x13, -287
fsgnjn.d f16, f14, f17
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x14
fle.s x14, f19, f16
csrrs x20, fflags, x0
fcvt.s.d f15, f19, rdn
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x10)
csrrs x14, fflags, x0
fcvt.s.d f17, f14, rne
csrrs x14, fflags, x0
c.srai x15, 40
feq.d x19, f15, f13
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 5
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 13
mulh x15, x19, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x16, x17
fminm.s f15, f19, f16
csrrs x17, fflags, x0
fclass.s x13, f17
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 3(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x15
c.srli x13, 46
li x2, 2415919056
c.ldsp x16, 8(sp)
fsgnjx.s f16, f17, f17
csrrs x14, fflags, x0
mulhsu x17, x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 12
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1558
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, dyn
csrrs x13, fflags, x0
mulw x18, x17, x17
li x11, 2415919055
lb x13, 16(x11)
c.li x13, 2
remw x17, x17, x18
fmin.s f18, f13, f13
csrrs x14, fflags, x0
fle.d x16, f18, f16
csrrs x17, fflags, x0
fmaxm.s f17, f18, f15
csrrs x13, fflags, x0
fence.i
fence.i
fcvt.s.d f18, f18, dyn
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