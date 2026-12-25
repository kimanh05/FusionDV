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
li x13, 0xa556146ec12c75fb
li x14, 0x3b5f4592abaadbb7
li x15, 0xb5600d68e0b79125
li x16, 0x9d8cd9abe605f81d
li x17, 0xa4dd36ab064e626a
li x18, 0x5aca9cf55925bb60
li x19, 0x3287bf521ed24b7f
li x20, 0x942c57b52252b73b
li x8, 0xb3acf22dc216b2c2
fmv.d.x f13, x8
li x8, 0xd36f9426ac2cdbb3
fmv.d.x f14, x8
li x8, 0xab8a0d39f5af27a9
fmv.d.x f15, x8
li x8, 0x5b24f1dbd9bf5636
fmv.d.x f16, x8
li x8, 0x9d295cdcbd11079c
fmv.d.x f17, x8
li x8, 0x1f2d42148bdf6953
fmv.d.x f18, x8
li x8, 0x4728d4e5a6f3445
fmv.d.x f19, x8
li x8, 0x3de6d3a930ca42e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8713b13c75c2efdf
sd x10, 0(x9)
li x10, 0x16abd70eebf304da
sd x10, 8(x9)
li x10, 0x34a5405bbd2bf3f9
sd x10, 16(x9)
li x10, 0x56e908fd780d72c0
sd x10, 24(x9)
li x10, 0x8ab82667ba76913d
sd x10, 32(x9)
li x10, 0xfc364188c129d578
sd x10, 40(x9)
li x10, 0xdedf5c41478a258
sd x10, 48(x9)
li x10, 0xc15bda6e3af855fb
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
li x2, 2415919065
c.lwsp x15, 4(sp)
csrrci x18, cycle, 3
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x19
mulhu x14, x14, x14
fadd.d f18, f14, f14, rdn
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x20
li x19, 3940610687213188254
csrrs x16, time, x19
fltq.d x16, f14, f20
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1484
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x13, x19, x15
fence.tso
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x18
feq.s x17, f13, f18
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 6(x8)
csrrci x19, mcause, 15
fleq.s x20, f19, f13
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x20, f18, f20
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rne
csrrs x14, fflags, x0
fnmadd.s f15, f18, f19, f20, dyn
csrrs x20, fflags, x0
lui x19, 884736
fmin.d f17, f16, f17
csrrs x15, fflags, x0
remuw x18, x13, x20
mulhsu x16, x19, x16
fmaxm.s f14, f20, f19
csrrs x17, fflags, x0
csrrci x16, dcsr, 9
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
fcvt.lu.s x14, f14, rup
csrrs x15, fflags, x0
c.slli x20, 19
li x10, 2415919038
fsd f14, 6(x10)
csrrs x16, fflags, x0
c.andi x14, -11
fcvt.w.s x20, f13, dyn
csrrs x19, fflags, x0
fcvt.d.lu f13, x19, rne
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x17, x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
fltq.s x19, f16, f15
csrrs x15, fflags, x0
c.nop
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 3(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x16
addiw x19, x20, 1073
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 1(x11)
csrrs x15, fflags, x0
feq.s x17, f17, f17
csrrs x13, fflags, x0
fmv.w.x f14, x15
csrrs x20, fflags, x0
li x10, 2415919034
fsw f19, 8(x10)
csrrs x19, fflags, x0
fleq.s x19, f17, f15
csrrs x15, fflags, x0
fence i, o
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x15, x13, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -18
fmin.d f15, f17, f17
csrrs x14, fflags, x0
sll x14, x15, x13
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x17, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 15
fence.i
c.srli x14, 13
fence.i
fminm.d f19, f18, f16
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 51
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 25
fence.i
fcvt.s.l f19, x20, dyn
csrrs x15, fflags, x0
li x12, 2415919055
c.lw x14, 0(x12)
li x18, 3
csrrs x18, frm, x18
divw x16, x19, x14
fsub.d f18, f19, f19, dyn
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x18
addw x16, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6203754924819122279 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4280122432562164294 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 28
fcvt.s.wu f14, x19, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
addw x16, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.mv x18, x19
froundnx.s f13, f17, dyn
csrrs x16, fflags, x0
fadd.d f14, f17, f17, dyn
csrrs x18, fflags, x0
fcvt.wu.s x13, f15, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f20, f14, f17
csrrs x13, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x15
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