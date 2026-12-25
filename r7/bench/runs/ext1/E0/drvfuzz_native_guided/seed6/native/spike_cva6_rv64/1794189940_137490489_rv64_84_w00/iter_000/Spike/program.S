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
li x13, 0x98c36fda8be6d6cf
li x14, 0x2a5eec05897ecea9
li x15, 0xf547463205327eeb
li x16, 0xdec11dbb75ed435a
li x17, 0x1ec2e3fdb85269bb
li x18, 0xffef66f441d6c444
li x19, 0xf03ad77179dc819b
li x20, 0xa1c36f82838e9349
li x8, 0xb04b4ca20e1bd269
fmv.d.x f13, x8
li x8, 0x34165b0576fe4ca7
fmv.d.x f14, x8
li x8, 0x92fd95b3d7d05f
fmv.d.x f15, x8
li x8, 0x2d46b73743ad63b6
fmv.d.x f16, x8
li x8, 0x36d010427b3e8f0c
fmv.d.x f17, x8
li x8, 0x58f279cd7e366041
fmv.d.x f18, x8
li x8, 0x2d8abee007a9ef5a
fmv.d.x f19, x8
li x8, 0xd7d41c61f225960e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x60d05571d3399680
sd x10, 0(x9)
li x10, 0x59abd10f1a054062
sd x10, 8(x9)
li x10, 0x2ee04138512d6dee
sd x10, 16(x9)
li x10, 0xfbb7ef29806b9b69
sd x10, 24(x9)
li x10, 0x9b8e8123fe331400
sd x10, 32(x9)
li x10, 0xee29d917ae49cfc4
sd x10, 40(x9)
li x10, 0x188c93f604654abb
sd x10, 48(x9)
li x10, 0xcdfcc010b85f31c1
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
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f20, f16, f17
csrrs x18, fflags, x0
csrrsi x18, mtval, 31
fcvt.d.l f15, x18, rdn
csrrs x19, fflags, x0
slti x13, x13, -1934
fadd.s f13, f19, f15, rmm
csrrs x13, fflags, x0
fcvt.w.d x14, f19, rtz
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x18
fli.s f18, 0x1.0p-15
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
csrrsi x16, fcsr, 9
divw x18, x16, x17
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x17
fence.i
feq.s x14, f17, f19
csrrs x16, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x17
mulhsu x17, x15, x19
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x13
fence.i
froundnx.s f16, f17, rmm
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 16(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x15
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 63
fround.s f14, f14, rup
csrrs x20, fflags, x0
flt.s x14, f14, f15
csrrs x19, fflags, x0
fcvt.wu.d x17, f18, dyn
csrrs x15, fflags, x0
fsub.d f19, f14, f18, rne
csrrs x16, fflags, x0
li x10, 2415919055
c.sw x15, 16(x10)
mulhsu x19, x13, x20
fmax.d f18, f13, f17
csrrs x19, fflags, x0
fcvt.d.lu f17, x17, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f20, f18, f14
csrrs x17, fflags, x0
fence.i
c.addw x14, x14
fli.d f20, 3.0
csrrs x17, fflags, x0
li x8, 2415919054
lw x13, 8(x8)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919067
lw x18, 3(x11)
slliw x14, x15, 29
andi x13, x20, -819
li x9, 2415919032
flw f14, 14(x9)
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x19, 817
fence.tso
li x10, 2415919071
c.sd x15, 0(x10)
li x12, 2415919072
c.sd x14, 8(x12)
fcvt.d.lu f17, x14, rne
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
csrrsi x19, dcsr, 25
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8308130672242479778 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f19, f14, f15, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f19, f19, f19, rtz
csrrs x13, fflags, x0
fence.i
fmadd.s f20, f19, f16, f16, rne
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 1062
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 5(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x14
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x13, x17
fence.i
c.addi16sp sp, 16
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x12)
fnmsub.d f17, f17, f17, f17, rmm
csrrs x14, fflags, x0
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x14
fmaxm.d f17, f13, f19
csrrs x18, fflags, x0
fclass.s x17, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f18, f20, f16
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 1
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
lui x15, 40960
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x15
or x16, x17, x20
fmin.s f13, f16, f18
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2075627283809485368 # Pseudo instruction for data-sensitive setup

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