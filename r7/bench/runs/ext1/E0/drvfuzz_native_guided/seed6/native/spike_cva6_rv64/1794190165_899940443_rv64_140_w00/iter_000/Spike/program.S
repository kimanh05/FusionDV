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
li x13, 0x1ac6d74d1e03ee9a
li x14, 0xe6ce42fda3ab3b6b
li x15, 0xb28cd77b12952919
li x16, 0xa42e243f09f7648d
li x17, 0x4d63c2e429ccb24e
li x18, 0xb282224bea146f4d
li x19, 0xf5490f1cdd35748c
li x20, 0xb8fc09c9a0149311
li x8, 0xe31b17ebbbad0895
fmv.d.x f13, x8
li x8, 0x2bf03f4ca3896d40
fmv.d.x f14, x8
li x8, 0x9e7969515a991833
fmv.d.x f15, x8
li x8, 0xe7b088e54a4fff36
fmv.d.x f16, x8
li x8, 0x3567844a75bd85c1
fmv.d.x f17, x8
li x8, 0x3ab2ea2c6843f3b4
fmv.d.x f18, x8
li x8, 0xb710db78acb287b
fmv.d.x f19, x8
li x8, 0xc294d4becac9b947
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xae276b9bc54ed9f6
sd x10, 0(x9)
li x10, 0x57d43524f3d3f714
sd x10, 8(x9)
li x10, 0xecee5e7fbf3a85fb
sd x10, 16(x9)
li x10, 0x4f2f0e1ed65e7f83
sd x10, 24(x9)
li x10, 0x75886e3c22dfae30
sd x10, 32(x9)
li x10, 0x72503ef80843283d
sd x10, 40(x9)
li x10, 0x3708f946598e68b1
sd x10, 48(x9)
li x10, 0x723d7ee97821116f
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
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 1
fence.i
fcvt.d.lu f16, x19, rtz
csrrs x16, fflags, x0
fence.i
fcvt.wu.s x16, f20, rne
csrrs x18, fflags, x0
fcvt.l.d x13, f15, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4938971 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3104628984 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f19, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f15, x13
csrrs x18, fflags, x0
li x9, 2415919067
c.sd x15, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 25
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f13, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x19, x14, 26
fle.d x15, f15, f20
csrrs x17, fflags, x0
fence.i
c.add x20, x18
fadd.s f20, f15, f20, rtz
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 3(x10)
fdiv.s f13, f15, f15, dyn
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x14
li x15, 5456675176502567575
csrrs x20, cycle, x15
mulhu x20, x20, x15
fmv.w.x f18, x15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x19, f13, f20
csrrs x19, fflags, x0
c.srli x15, 15
fli.d f17, 2.5
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x19, x15
c.lui x19, 0x1d
fence.i
mulhu x18, x18, x15
slti x20, x17, 1885
fence.i
rem x19, x20, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x16, -450
froundnx.d f16, f15, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
fsgnj.d f20, f17, f20
csrrs x19, fflags, x0
fclass.d x19, f17
csrrs x15, fflags, x0
fsqrt.d f17, f13, rmm
csrrs x15, fflags, x0
fcvt.w.s x20, f19, rup
csrrs x14, fflags, x0
li x19, 4722191100178557305
csrrw x13, dscratch1, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
and x14, x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x14, x14, 1133
fsgnjx.s f19, f20, f13
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, dyn
csrrs x13, fflags, x0
fleq.s x18, f15, f16
csrrs x15, fflags, x0
csrrwi x17, dcsr, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f18, x14, rdn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919069
c.lw x13, 0(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x14
li x20, -6824962353646078069
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval2, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x13
feq.s x15, f20, f19
csrrs x17, fflags, x0
c.srli x15, 26
fadd.d f18, f13, f17, rup
csrrs x14, fflags, x0
froundnx.s f15, f18, rmm
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x18
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
c.nop
fence.i
slliw x15, x13, 2
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x18
fence.i
mulw x16, x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x15, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
addi x15, x19, 236
fmax.d f15, f14, f13
csrrs x18, fflags, x0
fcvt.wu.s x18, f14, rup
csrrs x18, fflags, x0
feq.s x20, f13, f19
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x20, x18, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x15, -798
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
add x14, x20, x14
fcvt.d.lu f19, x17, rtz
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x17
sltu x17, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0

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