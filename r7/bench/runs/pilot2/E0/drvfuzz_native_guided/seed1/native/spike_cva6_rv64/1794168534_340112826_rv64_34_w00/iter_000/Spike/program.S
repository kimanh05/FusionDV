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
li x13, 0x41b3e0fc934fd247
li x14, 0xd91fc633a0126592
li x15, 0xb8d07b646fa8e5b1
li x16, 0x38299f446c910caa
li x17, 0xa1244821aec30eab
li x18, 0xad1dcade730ad73e
li x19, 0x8ecde5c39b968206
li x20, 0xee3088f43715194c
li x8, 0xf9909561f81846d3
fmv.d.x f13, x8
li x8, 0xb6373a7ff5f152df
fmv.d.x f14, x8
li x8, 0xbb089dcd8ed65e8a
fmv.d.x f15, x8
li x8, 0xbc92e44c196b2169
fmv.d.x f16, x8
li x8, 0x9bedff1959a741e2
fmv.d.x f17, x8
li x8, 0xab3b8bd480ef27d5
fmv.d.x f18, x8
li x8, 0xcadc46be561b93d0
fmv.d.x f19, x8
li x8, 0x66765bef26380d9a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb344c9fe9504cd59
sd x10, 0(x9)
li x10, 0xa259a809d8de853e
sd x10, 8(x9)
li x10, 0xaabf922eb74837d3
sd x10, 16(x9)
li x10, 0xfaf97c244666b8aa
sd x10, 24(x9)
li x10, 0xfe7510d942a97659
sd x10, 32(x9)
li x10, 0xadac8e8441f41beb
sd x10, 40(x9)
li x10, 0xdc99b335cbcdf65b
sd x10, 48(x9)
li x10, 0xfe9bc893605ebff4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
c.mv x14, x15
li x17, 0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x17
mulh x18, x19, x14
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 11(x11)
remuw x13, x13, x19
fcvt.s.lu f16, x16, dyn
csrrs x14, fflags, x0
fcvt.lu.d x14, f18, dyn
csrrs x19, fflags, x0
mulhu x19, x18, x13
fle.d x15, f19, f14
csrrs x20, fflags, x0
fcvt.lu.s x14, f15, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x13, f17, f19
csrrs x19, fflags, x0
li x12, 2415919072
fsw f19, 6(x12)
csrrs x14, fflags, x0
li x10, 2415919055
fsd f13, 3(x10)
csrrs x16, fflags, x0
c.addiw x15, 22
li x11, 2415919066
lw x18, 12(x11)
fleq.d x18, f14, f18
csrrs x14, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
remw x16, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x19, x14
xor x13, x18, x14
fence.i
froundnx.s f18, f13, dyn
csrrs x20, fflags, x0
fcvt.d.l f13, x16, rmm
csrrs x14, fflags, x0
fmv.x.w x20, f15
csrrs x20, fflags, x0
fmaxm.d f14, f17, f18
csrrs x16, fflags, x0
fmaxm.d f20, f20, f20
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f20, f13, f18, dyn
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 5(x10)
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f19, x16, rtz
csrrs x18, fflags, x0
fleq.s x18, f19, f15
csrrs x16, fflags, x0
fcvt.wu.s x20, f15, rdn
csrrs x17, fflags, x0
c.nop
fence i, iorw
fence.i
li x2, 2415919065
c.swsp x17, 4(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x20
fsgnjn.s f16, f19, f17
csrrs x14, fflags, x0
add x13, x19, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fence.i
slt x14, x14, x15
div x13, x14, x16
mulhsu x19, x19, x16
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x15, x18
fence.i
fadd.d f18, f14, f18, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x20, f14
csrrs x17, fflags, x0
fmv.x.w x20, f14
csrrs x16, fflags, x0
fence.i
lui x19, 536576
c.addw x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x16
c.slli x13, 52
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f13, f19, f20, rup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x18, x15, x20
fence.i
c.addw x15, x15
slliw x16, x19, 17
fclass.s x13, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919036
lb x19, 14(x12)
fence r, o
li x2, 2415919040
c.sdsp x19, 0(sp)
fence.tso
fence.i
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x18
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 12(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
and x14, x20, x19
mulhsu x18, x15, x19
fence.i
remu x17, x13, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 11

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