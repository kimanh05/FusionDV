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
li x13, 0x3ab95b09d4d8e1a6
li x14, 0x2cd2ea823f06ab
li x15, 0xf4758a3929485af2
li x16, 0x69d20274ddc0f220
li x17, 0x5f3e20dd54da98
li x18, 0xcd7bebdd9f35a3f
li x19, 0xf802edc7b6267be
li x20, 0x8a74190ce0b97cb6
li x8, 0x3d684dd3cf9ac128
fmv.d.x f13, x8
li x8, 0x7508080a734c48da
fmv.d.x f14, x8
li x8, 0xa7c8bb5ad2bb0556
fmv.d.x f15, x8
li x8, 0xe93dca3b9584bdf8
fmv.d.x f16, x8
li x8, 0x5085d4de304a0fe
fmv.d.x f17, x8
li x8, 0x2af23f7b1d5f49ea
fmv.d.x f18, x8
li x8, 0x602aed9965d2c36c
fmv.d.x f19, x8
li x8, 0xb93432cbb7218608
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb8ed3c9920c9e7ad
sd x10, 0(x9)
li x10, 0x4e6d1c3dbdd0517c
sd x10, 8(x9)
li x10, 0xde15f886c2486e97
sd x10, 16(x9)
li x10, 0x84ff928af6adebe0
sd x10, 24(x9)
li x10, 0xf1484ab4fd631ec4
sd x10, 32(x9)
li x10, 0x7a10aa645b2cbde3
sd x10, 40(x9)
li x10, 0xbdbf1c715a9dfdbb
sd x10, 48(x9)
li x10, 0xffe95b086438cf1c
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
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 351
c.srai x15, 56
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x16, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x17
fmax.s f20, f14, f20
csrrs x19, fflags, x0
li x2, 2415919036
c.sdsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x17, x16, 13
fence.i
li x16, 0
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x16
fdiv.d f14, f17, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 10(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x17, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
c.sub x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x20
fsqrt.d f16, f20, dyn
csrrs x15, fflags, x0
flt.d x18, f14, f18
csrrs x18, fflags, x0
fence.i
divuw x16, x17, x13
remuw x13, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x18
sraw x19, x18, x18
li x12, 2415919035
sd x15, 10(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 8
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rne
csrrs x16, fflags, x0
srl x13, x19, x20
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 9(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f19, f20, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulhu x20, x19, x17
li x10, 2415919057
c.ld x14, 8(x10)
c.addi x17, -5
mulhu x13, x14, x13
fltq.s x13, f20, f19
csrrs x19, fflags, x0
divw x19, x19, x13
or x15, x17, x19
fmv.x.d x16, f16
csrrs x15, fflags, x0
fence.i
csrrwi x17, fcsr, 11
fminm.s f20, f15, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f20, 0.625
csrrs x17, fflags, x0
fcvt.d.lu f18, x18, rtz
csrrs x13, fflags, x0
c.or x14, x14
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rtz
csrrs x18, fflags, x0
csrrsi x19, dpc, 5
c.ebreak
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 7(x11)
fence.i
c.nop
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f13, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.d x18, f15, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f18, f16
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x17
fmv.w.x f14, x13
csrrs x13, fflags, x0
li x8, 2415919047
c.ld x14, 0(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
div x15, x14, x15
fcvt.lu.s x19, f14, dyn
csrrs x13, fflags, x0
fence.i
fmsub.s f18, f18, f13, f20, rdn
csrrs x18, fflags, x0
fsub.d f16, f14, f13, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x12, 2415919042
fsw f20, 9(x12)
csrrs x19, fflags, x0
sra x13, x17, x14
li x11, 2415919066
sb x13, 4(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x13
fcvt.lu.s x19, f18, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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