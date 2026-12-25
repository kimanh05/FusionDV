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
li x13, 0xfd5c384713b5c6d5
li x14, 0x74de554e7507917a
li x15, 0x1e47011b75db4f07
li x16, 0x56c2d2de8a4dfcb
li x17, 0x5de14434b299f3d3
li x18, 0x2ba4f8516a41ad24
li x19, 0x93b30bec31175724
li x20, 0x97feab22a054e4f9
li x8, 0xe3bbebd4c2a524e9
fmv.d.x f13, x8
li x8, 0x2be771e6b0b3a28
fmv.d.x f14, x8
li x8, 0xc1142df70ba8dd8e
fmv.d.x f15, x8
li x8, 0xe11bbb9ee30311b7
fmv.d.x f16, x8
li x8, 0xb452537848c89a01
fmv.d.x f17, x8
li x8, 0x5a902025349bf2f9
fmv.d.x f18, x8
li x8, 0x3b432e15ced23f0c
fmv.d.x f19, x8
li x8, 0x66a6ed53e2d544a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x984f93a29857c865
sd x10, 0(x9)
li x10, 0x95858da1e244c30a
sd x10, 8(x9)
li x10, 0x79ba9b6289ce3fad
sd x10, 16(x9)
li x10, 0x4a1172366769ba87
sd x10, 24(x9)
li x10, 0x294167671a89cc50
sd x10, 32(x9)
li x10, 0xf81e64a2653c86ac
sd x10, 40(x9)
li x10, 0x8e5e8dc783e517c4
sd x10, 48(x9)
li x10, 0x14c5fa16787eb341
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
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x16
fnmsub.s f14, f19, f14, f15, dyn
csrrs x13, fflags, x0
fclass.s x20, f20
csrrs x19, fflags, x0
fli.s f16, 0x1.0p-7
csrrs x16, fflags, x0
fence rw, w
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f20, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x14, x15
fli.d f15, 8.0
csrrs x17, fflags, x0
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x19
fleq.s x18, f16, f17
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x10)
flt.s x14, f14, f15
csrrs x17, fflags, x0
fadd.d f17, f15, f19, rmm
csrrs x16, fflags, x0
remu x13, x19, x16
fsqrt.s f14, f13, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x17, x20, x14
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x18, fflags, x0
csrrsi x14, dscratch1, 9
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, dyn
csrrs x18, fflags, x0
li x11, 2415919053
c.sw x14, 0(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0xfffe9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x13, 1326
fcvt.s.d f16, f18, dyn
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x11)
fclass.s x17, f15
csrrs x16, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1386
fclass.s x20, f13
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 5
remuw x19, x18, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x19, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rtz
csrrs x15, fflags, x0
mulh x14, x20, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fli.s f16, 3.0
csrrs x13, fflags, x0
remuw x13, x13, x13
div x19, x17, x16
fmadd.s f19, f20, f20, f15, rtz
csrrs x20, fflags, x0
fsgnjx.s f14, f15, f16
csrrs x15, fflags, x0
fsgnj.d f18, f17, f17
csrrs x16, fflags, x0
fcvt.d.wu f16, x20
csrrs x17, fflags, x0
csrrci x19, mtval2, 31
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x19
sltiu x14, x18, 719
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3314350995597592226 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6805790774927907442 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
divu x20, x13, x14
fence.i
fsgnjx.s f16, f19, f14
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -772
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
and x16, x13, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x19, x14
fence.i
fence.i
csrrsi x16, dpc, 12
fence.i
fence.i
mulw x17, x19, x14
andi x15, x13, -1081
fmul.s f14, f13, f17, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x20, x18, x19
fence.tso
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 5(x9)
fence.i
li x2, 2415919040
c.sdsp x20, 8(sp)
fcvt.d.s f17, f20
csrrs x15, fflags, x0
slt x16, x16, x20
li x11, 2415919059
c.lw x13, 12(x11)
fmv.w.x f19, x20
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x15, x18, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
fcvt.lu.s x17, f18, rtz
csrrs x14, fflags, x0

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