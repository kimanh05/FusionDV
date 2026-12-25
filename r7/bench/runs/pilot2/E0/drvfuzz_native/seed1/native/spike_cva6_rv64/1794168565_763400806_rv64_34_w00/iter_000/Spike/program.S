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
li x13, 0xf274e6b9e3435df1
li x14, 0x92c0c7e1da6c9141
li x15, 0x89d0c2ebb0b2879
li x16, 0x6b4d91ea4d2f1a8
li x17, 0x48b4779eb304e064
li x18, 0x577a2f2e7d72da9
li x19, 0xaf27050963d328d
li x20, 0x1cf86f20c6a0e3e8
li x8, 0x91ba7ea0c19a9714
fmv.d.x f13, x8
li x8, 0x78e3e92a21cfc691
fmv.d.x f14, x8
li x8, 0xf3a7b8b780bebfc8
fmv.d.x f15, x8
li x8, 0x906374bbc29942e3
fmv.d.x f16, x8
li x8, 0xe5db767141bdaff9
fmv.d.x f17, x8
li x8, 0x9f5bc4b88316964e
fmv.d.x f18, x8
li x8, 0xc8795c89f63c5da
fmv.d.x f19, x8
li x8, 0x650c32fef2ca5a67
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb34520e2dd7ba77d
sd x10, 0(x9)
li x10, 0x2d0d3ac1154c299a
sd x10, 8(x9)
li x10, 0x301784c82c01c331
sd x10, 16(x9)
li x10, 0xb4cb216cb2437792
sd x10, 24(x9)
li x10, 0x2fe04b11a7bb5044
sd x10, 32(x9)
li x10, 0x89b98ebd01d7c784
sd x10, 40(x9)
li x10, 0x9441714b90728ec3
sd x10, 48(x9)
li x10, 0x7c43876c4d9eb8e7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence iow, or
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 7367139108678860309 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x18
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 11
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fleq.s x17, f18, f16
csrrs x19, fflags, x0
srliw x13, x15, 6
c.xor x14, x14
sub x14, x20, x14
sraiw x17, x20, 20
fdiv.d f20, f17, f15, rtz
csrrs x16, fflags, x0
fmaxm.d f13, f18, f16
csrrs x18, fflags, x0
mul x16, x15, x16
c.andi x15, 17
fence.i
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x13, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 12(x12)
li x10, 2415919051
c.sw x15, 12(x10)
c.slli x20, 42
csrrci x20, instret, 24
li x10, 2415919072
fsw f13, 3(x10)
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x14, x20
fsqrt.s f20, f15, rup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x15, fflags, x0
sra x13, x17, x15
fli.s f18, 0x1.0p-15
csrrs x18, fflags, x0
fence.i
li x16, 3529613518482598050
csrrw x17, cycle, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919071
lh x15, 1(x12)
fence.i
subw x19, x14, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x15, 0xffff0
mulw x19, x19, x19
fsqrt.s f13, f20, rtz
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x13
froundnx.s f17, f16, dyn
csrrs x13, fflags, x0
li x2, 2415919045
c.ldsp x13, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 11(x8)
li x10, 2415919061
sd x16, 12(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x19
fcvt.wu.s x16, f20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 15(x12)
csrrs x14, fflags, x0
li x15, 51
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, fcsr, x15
li x9, 2415919069
sb x15, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x17, f14, dyn
csrrs x15, fflags, x0
mulw x16, x20, x17
c.or x15, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x17, x16, x19
fround.d f14, f16, rmm
csrrs x14, fflags, x0
slli x18, x16, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 3940198518017448571
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch1, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 6(x11)
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x12)
fnmadd.d f15, f19, f19, f18, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.or x14, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x15
fcvt.d.l f14, x14, rmm
csrrs x19, fflags, x0
mulh x20, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919053
c.lwsp x19, 8(sp)
c.add x19, x17
fmadd.s f18, f13, f16, f16, dyn
csrrs x13, fflags, x0
sra x15, x19, x13
fmaxm.d f16, f15, f14
csrrs x19, fflags, x0
fleq.s x14, f17, f14
csrrs x19, fflags, x0
c.li x19, -19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
div x18, x16, x13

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