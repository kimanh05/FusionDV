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
li x13, 0x13f3f69fc5201e7c
li x14, 0xbc25488a953ad41b
li x15, 0x8e5d341d22854afd
li x16, 0x90d78017d71a4066
li x17, 0xa23efb05535fe960
li x18, 0x42a80c3fd80ff3a
li x19, 0x911b527ce8d37d6b
li x20, 0xcb7036c63da4f0c4
li x8, 0x98448b68499a13e
fmv.d.x f13, x8
li x8, 0x70ab06ee1e3e38cf
fmv.d.x f14, x8
li x8, 0x8a2fdadffdec733f
fmv.d.x f15, x8
li x8, 0x7ab6c886be1936a
fmv.d.x f16, x8
li x8, 0xf2d117e39e6fcc8
fmv.d.x f17, x8
li x8, 0x1df05c64673d03d0
fmv.d.x f18, x8
li x8, 0x22781e6fca18ec1e
fmv.d.x f19, x8
li x8, 0x2890abbb74961313
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b3b90d3412e3ca4
sd x10, 0(x9)
li x10, 0x8087f7951ce27935
sd x10, 8(x9)
li x10, 0xfabd6ac54c9ef323
sd x10, 16(x9)
li x10, 0x5b9dbd2a7479f066
sd x10, 24(x9)
li x10, 0xfe895f2aeffa7577
sd x10, 32(x9)
li x10, 0x8a89bae9f3c02633
sd x10, 40(x9)
li x10, 0x3b3fc9504c8708b0
sd x10, 48(x9)
li x10, 0x627182d43a18ae37
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x15, f13, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -165
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x18
li x2, 2415919070
c.sdsp x17, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x13, 521
li x11, 2415919056
c.sw x13, 4(x11)
c.li x16, -8
lui x13, 8192
fcvt.s.wu f14, x20, rtz
csrrs x14, fflags, x0
fadd.s f15, f18, f13, rtz
csrrs x15, fflags, x0
li x9, 2415919045
sd x14, 6(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x14, x20
fltq.s x19, f14, f16
csrrs x15, fflags, x0
fence.tso
fdiv.d f18, f13, f18, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x17, f15, f17
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 9(x11)
csrrs x13, fflags, x0
li x8, 2415919040
c.lw x14, 4(x8)
fmin.s f18, f18, f15
csrrs x15, fflags, x0
li x14, -1174707874163317621
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x14
li x2, 2415919055
c.sdsp x13, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x19
c.srli x14, 17
li x8, 2415919067
c.lw x14, 4(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 3
fence.i
froundnx.s f14, f15, rup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
c.ebreak
fmsub.d f20, f16, f16, f16, rmm
csrrs x18, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rmm
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 0(x10)
csrrs x15, fflags, x0
fence.i
fcvt.d.w f19, x17
csrrs x19, fflags, x0
divuw x15, x13, x17
c.addi x17, -28
c.li x13, -14
c.sub x13, x13
fdiv.d f19, f13, f13, rup
csrrs x14, fflags, x0
mul x19, x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x17, f20, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x19, frm, 21
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x20
fsub.s f14, f19, f19, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919060
c.swsp x14, 8(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x20, x16, x13
fcvt.s.w f16, x14, rtz
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 19
fsgnjx.s f14, f16, f14
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 14(x12)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x17
fleq.s x16, f15, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x13, x19, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x15, x18
fence.i
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 10(x10)
slti x19, x19, -766
fdiv.s f18, f13, f16, dyn
csrrs x16, fflags, x0
remuw x20, x16, x17
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x15
fsgnj.d f20, f15, f13
csrrs x18, fflags, x0
c.srli x14, 63
fence.i
fnmadd.d f19, f19, f13, f16, rtz
csrrs x13, fflags, x0
fmaxm.d f14, f16, f20
csrrs x17, fflags, x0
fence.i
fcvt.s.lu f20, x15, dyn
csrrs x17, fflags, x0
fleq.d x17, f13, f18
csrrs x13, fflags, x0
srl x14, x18, x20
fence.i
fmaxm.s f20, f19, f15
csrrs x19, fflags, x0
fclass.s x13, f14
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