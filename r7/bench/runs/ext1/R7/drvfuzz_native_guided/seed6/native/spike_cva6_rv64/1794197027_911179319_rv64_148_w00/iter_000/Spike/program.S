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
li x13, 0x57db589752abbe01
li x14, 0x8a85ebdd66b0a3c8
li x15, 0xc874b7e5c97dfbb4
li x16, 0xc95c6eb2f6e8f10c
li x17, 0xfaa2fd49532cd4a6
li x18, 0x5629049f2cd54003
li x19, 0x2e797f3ee2444371
li x20, 0x913ba94fc2144a9a
li x8, 0x45b5cc445d38728
fmv.d.x f13, x8
li x8, 0x17caa2d51c7479aa
fmv.d.x f14, x8
li x8, 0xe53298fd5d114a66
fmv.d.x f15, x8
li x8, 0x61ab503eb22654c5
fmv.d.x f16, x8
li x8, 0xc8b2e073a01c4999
fmv.d.x f17, x8
li x8, 0xfca5e4313e13176c
fmv.d.x f18, x8
li x8, 0xa5cdf0579fc946f6
fmv.d.x f19, x8
li x8, 0x309611c901b4b25e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf7525d850b22991c
sd x10, 0(x9)
li x10, 0xc1aca60d8654fcf9
sd x10, 8(x9)
li x10, 0xeee29551de3e95fc
sd x10, 16(x9)
li x10, 0xf3fe6ac8ec0a8fee
sd x10, 24(x9)
li x10, 0xb45656d033bc122e
sd x10, 32(x9)
li x10, 0xfe4f74e533a02a88
sd x10, 40(x9)
li x10, 0xc933d7e86939bad0
sd x10, 48(x9)
li x10, 0x80577d2fe1c303dc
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
divw x19, x19, x15
ori x16, x20, 1969
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f17, f15, f20
csrrs x13, fflags, x0
csrrci x20, mcause, 17
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x15
li x2, 2415919050
c.swsp x18, 4(sp)
fcvt.s.d f18, f19, dyn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
add x20, x18, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x14
addi x14, x17, -447
flt.s x17, f20, f18
csrrs x17, fflags, x0
fmaxm.d f17, f20, f18
csrrs x19, fflags, x0
fcvt.w.s x17, f15, dyn
csrrs x20, fflags, x0
froundnx.s f18, f16, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x18
fcvt.l.s x14, f14, rdn
csrrs x20, fflags, x0
fltq.d x14, f18, f16
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
li x13, 4
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x13
fcvt.d.s f19, f16
csrrs x17, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 22
fltq.d x13, f19, f13
csrrs x14, fflags, x0
c.addi x15, -4
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x16
divu x13, x17, x15
sra x19, x13, x19
li x14, 6871756524950867187
csrrc x16, instret, x14
csrrci x14, dscratch0, 8
mulh x16, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f19, f17, f15, f19, dyn
csrrs x15, fflags, x0
fence.i
fmax.d f13, f14, f17
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 1(x9)
slliw x17, x14, 1
fsgnjx.d f15, f19, f13
csrrs x14, fflags, x0
fcvt.l.s x15, f15, rne
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rne
csrrs x14, fflags, x0
fence.i
feq.d x19, f13, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x19, x18, x20
fround.d f17, f20, rdn
csrrs x15, fflags, x0
fence.i
fmax.d f18, f18, f20
csrrs x20, fflags, x0
fcvt.d.l f20, x13, dyn
csrrs x13, fflags, x0
flt.d x16, f20, f20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 580
li x20, -1203554445950318283
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x13
fmax.d f13, f18, f16
csrrs x17, fflags, x0
fmadd.s f20, f20, f16, f15, rtz
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x15, x17, x13
fminm.s f15, f20, f13
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 18
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x20
fnmadd.d f18, f20, f20, f15, dyn
csrrs x15, fflags, x0
addi x17, x16, 910
li x2, 2415919041
c.swsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1089822530551224358 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srli x18, x20, 23
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 13
li x2, 2415919037
c.ldsp x20, 0(sp)
c.addiw x14, -4
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x20
li x11, 2415919064
c.sw x15, 16(x11)
fence.i
fence.i
fcvt.d.l f15, x13, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 9(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x13
fle.d x15, f13, f20
csrrs x20, fflags, x0
fence.i
remu x14, x14, x13
feq.s x13, f20, f20
csrrs x18, fflags, x0
c.add x18, x19
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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