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
li x13, 0xb5cc90316faf2a93
li x14, 0x691ee8ca88a50974
li x15, 0x10cef2f150c5ff78
li x16, 0x7e6e20ad13c7f1cf
li x17, 0x637d72b55fef6818
li x18, 0x9509c385aff1ea52
li x19, 0x96fcdb5f9366e182
li x20, 0x47697fb76f7017e2
li x8, 0x57580316465f78ba
fmv.d.x f13, x8
li x8, 0x504e094d34a4e0b2
fmv.d.x f14, x8
li x8, 0xb4de25ec4acd03f1
fmv.d.x f15, x8
li x8, 0x3b6589b5f491e80f
fmv.d.x f16, x8
li x8, 0x810555757b0ba47
fmv.d.x f17, x8
li x8, 0x1fa22fcbff02f2b9
fmv.d.x f18, x8
li x8, 0x2749b04a35ce8c49
fmv.d.x f19, x8
li x8, 0xa3868623db4853b3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5c15665f184d76c7
sd x10, 0(x9)
li x10, 0x1da3d6edd0409054
sd x10, 8(x9)
li x10, 0x8656ec1ef67552b1
sd x10, 16(x9)
li x10, 0x65a486f6b64b2383
sd x10, 24(x9)
li x10, 0x2b9d0c20f71a8cb8
sd x10, 32(x9)
li x10, 0xa13703e6a7364d0a
sd x10, 40(x9)
li x10, 0x77bdb3cc60e25a7e
sd x10, 48(x9)
li x10, 0x240ca71217e4480e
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
fclass.d x14, f16
csrrs x13, fflags, x0
fleq.d x20, f19, f17
csrrs x18, fflags, x0
c.lui x17, 0xfffe8
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x20, x15
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 6(x8)
csrrs x19, fflags, x0
c.mv x15, x20
li x10, 2415919061
lwu x16, 2(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
fence.i
li x11, 2415919033
c.ld x14, 8(x11)
fli.s f17, 0.3125
csrrs x15, fflags, x0
feq.s x15, f19, f20
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x15, fflags, x0
fmv.x.d x14, f18
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, fflags, x17
fli.d f17, 16.0
csrrs x13, fflags, x0
addw x20, x19, x15
divu x17, x17, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x19
sub x15, x17, x13
fcvt.s.lu f14, x16, dyn
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x19, -956
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rmm
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x14, 5242564143046550582
csrrs x17, dscratch0, x14
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 12(x9)
fence.i
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x17
subw x17, x15, x19
c.lui x19, 0x7
remuw x14, x17, x16
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x19
fence.i
fmv.x.w x19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x15
fround.s f19, f13, rdn
csrrs x19, fflags, x0
fleq.s x14, f16, f19
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x13, x20, -1449
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x20, x15
xor x13, x13, x18
fsgnj.s f19, f17, f20
csrrs x15, fflags, x0
li x10, 2415919065
lb x18, 0(x10)
fence.i
fence.i
fcvt.d.w f18, x16
csrrs x13, fflags, x0
li x10, 2415919058
c.sw x14, 12(x10)
li x14, 25
csrrw x20, fflags, x14
fsgnjn.d f14, f15, f20
csrrs x20, fflags, x0
fmin.s f14, f14, f20
csrrs x14, fflags, x0
fnmsub.d f15, f13, f15, f19, rdn
csrrs x13, fflags, x0
sllw x16, x20, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x17
divw x16, x18, x14
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 11(x10)
fcvt.d.lu f18, x17, dyn
csrrs x14, fflags, x0
fcvt.s.w f18, x17, dyn
csrrs x18, fflags, x0
fmv.w.x f16, x18
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 29
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, rtz
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x20
feq.s x17, f13, f13
csrrs x19, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 16(x12)
fcvt.s.d f15, f13, rdn
csrrs x19, fflags, x0
fminm.d f14, f20, f19
csrrs x13, fflags, x0
li x12, 2415919064
sh x19, 6(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rup
csrrs x18, fflags, x0
mul x19, x18, x19
fleq.s x16, f20, f16
csrrs x19, fflags, x0
fltq.d x16, f16, f17
csrrs x14, fflags, x0
li x17, 2
csrrs x18, mcause, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x11, 2415919053
flw f20, 8(x11)
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
fle.s x19, f20, f15
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x19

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