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
li x13, 0x39e3b72ad6783e83
li x14, 0x74ae8a6a9ee4891d
li x15, 0xddae3bab8498143c
li x16, 0xad8bac7b66a646e
li x17, 0x9a4a3255a7936339
li x18, 0x8be35a3edcf42224
li x19, 0x620481fcb70bb6e1
li x20, 0x5e29fd44d1973c68
li x8, 0x7e59832dc3e92dcc
fmv.d.x f13, x8
li x8, 0xf2b9f82b1a6114fa
fmv.d.x f14, x8
li x8, 0xf8cfdaa179a63612
fmv.d.x f15, x8
li x8, 0x53d37dea54ff73e5
fmv.d.x f16, x8
li x8, 0x57db285b55ff15f
fmv.d.x f17, x8
li x8, 0x87e07e3cda691066
fmv.d.x f18, x8
li x8, 0xc6b46c484363f261
fmv.d.x f19, x8
li x8, 0x4e87165abb598820
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62f30b3f47ccf91b
sd x10, 0(x9)
li x10, 0xa63ef1d05525973e
sd x10, 8(x9)
li x10, 0x15a549036cca797f
sd x10, 16(x9)
li x10, 0xcfca21b61dce06b2
sd x10, 24(x9)
li x10, 0x54112779c8d87882
sd x10, 32(x9)
li x10, 0x534ae31e4853c252
sd x10, 40(x9)
li x10, 0x727230bd7be0b230
sd x10, 48(x9)
li x10, 0x82ed7a07f5ea4f0f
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
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 10(x8)
csrrs x16, fflags, x0
fli.d f13, 1.75
csrrs x15, fflags, x0
mulh x16, x18, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 4(x9)
csrrs x13, fflags, x0
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x18
fence.i
fltq.s x15, f14, f15
csrrs x20, fflags, x0
flt.d x15, f16, f15
csrrs x13, fflags, x0
c.addi x13, -16
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x18, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14
andi x14, x15, 1249
fence.i
c.lui x20, 0xfffed
csrrsi x13, mcause, 12
fmax.s f14, f13, f20
csrrs x14, fflags, x0
sllw x14, x20, x18
c.nop
slli x16, x15, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x20, f20, f14
csrrs x19, fflags, x0
fmaxm.d f13, f13, f18
csrrs x20, fflags, x0
fmaxm.d f16, f16, f17
csrrs x20, fflags, x0
xor x18, x13, x13
fle.d x15, f14, f14
csrrs x15, fflags, x0
fcvt.wu.s x13, f13, rtz
csrrs x20, fflags, x0
fence.i
c.ebreak
fmv.x.w x13, f16
csrrs x19, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x9)
fmin.s f14, f17, f19
csrrs x16, fflags, x0
sraiw x19, x17, 12
fcvt.w.d x16, f17, dyn
csrrs x19, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x15, x16
addw x17, x14, x20
addi x20, x19, 122
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x16
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x9)
srl x20, x19, x14
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x17
li x11, 2415919059
ld x15, 11(x11)
c.lui x16, 0x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fmv.x.w x17, f15
csrrs x18, fflags, x0
fli.d f14, 0.875
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919053
c.lw x15, 12(x8)
fdiv.s f18, f20, f20, rtz
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f13, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x18
mulhu x18, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3551203709825061519 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x14, f19, f17
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 14(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fmin.d f14, f13, f13
csrrs x19, fflags, x0
c.subw x15, x15
mul x17, x19, x17
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x15, x18
csrrsi x19, mcause, 30
remuw x19, x19, x16
srai x17, x17, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f17, f17, f17, f13, rdn
csrrs x20, fflags, x0
fcvt.lu.d x17, f20, dyn
csrrs x17, fflags, x0
fsgnjn.s f17, f16, f16
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x16
li x18, -265030291394755876
csrrc x16, mscratch, x18
fence.i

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