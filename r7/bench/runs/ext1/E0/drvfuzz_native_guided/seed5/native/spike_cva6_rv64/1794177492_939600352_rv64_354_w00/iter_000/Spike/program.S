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
li x13, 0xbe2d03319d6dde36
li x14, 0xb0502eadf28eca51
li x15, 0x8bcdfe89df3940ee
li x16, 0x946a68a7f8eedd6e
li x17, 0x2f2e05b96c27e86f
li x18, 0xd7fa0f4d1f9558dc
li x19, 0x3bccba2c5daafb8c
li x20, 0xb52d60b9153c24b3
li x8, 0x30a2f14aeed846c0
fmv.d.x f13, x8
li x8, 0x1fb109dbc775cc60
fmv.d.x f14, x8
li x8, 0xb50db068776c7c18
fmv.d.x f15, x8
li x8, 0x247abe66328e816
fmv.d.x f16, x8
li x8, 0xcd116fab66a7849c
fmv.d.x f17, x8
li x8, 0xe3c43a3226fd87b9
fmv.d.x f18, x8
li x8, 0x76246f5ce64f71bf
fmv.d.x f19, x8
li x8, 0x3f3c3b7a2959151e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x749cf46c48986681
sd x10, 0(x9)
li x10, 0xf96d044160baa8dc
sd x10, 8(x9)
li x10, 0x2f53c8d7372a5d84
sd x10, 16(x9)
li x10, 0x242dde9cff898eb3
sd x10, 24(x9)
li x10, 0x6291823d97a7a3d
sd x10, 32(x9)
li x10, 0xcb9560f0d04bc0d7
sd x10, 40(x9)
li x10, 0x555cc586a928c488
sd x10, 48(x9)
li x10, 0xc761b1a8334c8666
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
c.add x14, x14
fcvt.l.d x20, f16, dyn
csrrs x20, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -29
fcvt.s.wu f20, x14, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x14, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x18, x14
div x19, x18, x20
c.li x15, -23
fsgnj.s f20, f19, f19
csrrs x13, fflags, x0
remw x14, x20, x18
fltq.s x20, f20, f13
csrrs x16, fflags, x0
remuw x19, x17, x19
divu x20, x13, x15
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 23
fmul.d f18, f17, f19, rup
csrrs x14, fflags, x0
fcvt.d.s f13, f17
csrrs x18, fflags, x0
slt x13, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -20
add x16, x18, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x14, fflags, x0
li x8, 2415919052
fsd f17, 3(x8)
csrrs x14, fflags, x0
li x10, 2415919060
lbu x15, 4(x10)
remu x19, x18, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1201
fsgnj.s f13, f20, f20
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x18
fmaxm.s f17, f17, f17
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x16, f18, f15
csrrs x20, fflags, x0
li x8, 2415919072
ld x17, 15(x8)
rem x18, x18, x18
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x20, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919053
c.lw x15, 0(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x15, f15
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, dyn
csrrs x20, fflags, x0
fmax.d f19, f13, f13
csrrs x13, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
fmadd.s f15, f15, f20, f20, dyn
csrrs x18, fflags, x0
feq.s x17, f18, f14
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x19
fence.i
c.addi x13, -9
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 35
sub x15, x19, x20
fence.i
c.ebreak
fence.tso
sltiu x19, x18, -1403
fcvt.l.s x19, f20, rmm
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4154834338 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1225477097 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f20, f14, f14
csrrs x19, fflags, x0
c.lui x15, 0xffff7
mulw x17, x17, x14
fsgnjn.d f17, f13, f19
csrrs x17, fflags, x0
add x19, x19, x16
li x20, -2938829527180605199
csrrw x16, mtval, x20
sraiw x16, x20, 11
li x12, 2415919035
flw f14, 16(x12)
csrrs x15, fflags, x0
fnmadd.s f14, f16, f15, f15, rtz
csrrs x16, fflags, x0
li x2, 2415919064
c.sdsp x13, 0(sp)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
fmaxm.d f15, f14, f17
csrrs x16, fflags, x0
c.add x14, x16
fcvt.d.lu f18, x14, rmm
csrrs x14, fflags, x0
fcvtmod.w.d x18, f13, rtz
csrrs x15, fflags, x0
froundnx.d f13, f15, rmm
csrrs x13, fflags, x0
fsgnj.s f16, f14, f15
csrrs x13, fflags, x0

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