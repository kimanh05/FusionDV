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
li x13, 0x33acb93822e40046
li x14, 0x5cbf45062b2c0a07
li x15, 0x496748f67f0f4575
li x16, 0xb9aeb763e2174ae2
li x17, 0xd43ad54a38aa69c4
li x18, 0x7321b728391a83ea
li x19, 0xdb1f4bcda1d13760
li x20, 0xa6b5232e215d6a0a
li x8, 0x562a6c051b453029
fmv.d.x f13, x8
li x8, 0xfa8c8366f596a551
fmv.d.x f14, x8
li x8, 0x382753255fe55392
fmv.d.x f15, x8
li x8, 0xff27389d7f26da9a
fmv.d.x f16, x8
li x8, 0x283130e0a8f607ec
fmv.d.x f17, x8
li x8, 0x535d9b96ad7f1e9f
fmv.d.x f18, x8
li x8, 0xb7861f57cb54616e
fmv.d.x f19, x8
li x8, 0x7c160c84ea60bdf4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53e5809f5ec328c7
sd x10, 0(x9)
li x10, 0x6f5edd2c69fee830
sd x10, 8(x9)
li x10, 0x925b7df6e7dd47ab
sd x10, 16(x9)
li x10, 0x41cfeae7194535e6
sd x10, 24(x9)
li x10, 0x5a74bbe5c6d4d570
sd x10, 32(x9)
li x10, 0x277ca836148228aa
sd x10, 40(x9)
li x10, 0x25625b7b20ea9488
sd x10, 48(x9)
li x10, 0x9174643ef86f47e3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x18
fsgnj.s f20, f13, f18
csrrs x13, fflags, x0
fminm.d f19, f13, f14
csrrs x15, fflags, x0
fround.s f18, f14, rne
csrrs x16, fflags, x0
divw x17, x14, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x20
fmaxm.d f15, f19, f15
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
remu x20, x19, x19
fence.i
c.lui x15, 0xffffe
fadd.d f18, f20, f19, rdn
csrrs x13, fflags, x0
fence.i
feq.d x16, f16, f18
csrrs x13, fflags, x0
fence.i
fence.i
ori x16, x17, 2039
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 6(x12)
csrrs x16, fflags, x0
c.srai x14, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x15
fmv.w.x f20, x14
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
sub x20, x17, x16
sll x20, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, dyn
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x16
fsgnjn.d f13, f13, f15
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f15, f20, f15
csrrs x17, fflags, x0
flt.s x18, f18, f18
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 16(x8)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x14, f13, f13
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x17, x13
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x14
li x15, 4571866154116371189
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval, x15
fcvt.s.l f16, x17, rtz
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, dyn
csrrs x18, fflags, x0
fence.tso
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x13, fflags, x0
csrrci x17, dpc, 14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x20, 11
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x13
c.li x15, -9
c.andi x15, 4
fence.i
fence.tso
divu x18, x13, x20
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x15
fminm.d f16, f20, f13
csrrs x15, fflags, x0
c.addi16sp sp, 16
fmaxm.s f16, f16, f13
csrrs x19, fflags, x0
fcvt.lu.d x15, f13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1217707706612052725 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x17, x17, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x18, x20
csrrci x15, mcause, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
li x10, 2415919060
flw f14, 16(x10)
csrrs x16, fflags, x0
fleq.s x14, f17, f17
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 2(x12)
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
c.sub x13, x15
fmul.s f19, f17, f14, dyn
csrrs x14, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 4(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 7(x10)
mulhu x16, x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f13, x15, dyn
csrrs x20, fflags, x0
fence.i
li x8, 2415919040
c.sd x13, 0(x8)
slti x16, x20, -1454
fcvt.wu.s x13, f16, dyn
csrrs x15, fflags, x0
fli.d f16, 0x1.0p-4
csrrs x19, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x11)
fnmsub.d f20, f13, f19, f19, rmm
csrrs x17, fflags, x0
srliw x15, x18, 15
fclass.s x20, f16
csrrs x13, fflags, x0
c.addiw x20, 8
fadd.d f14, f20, f19, rne
csrrs x17, fflags, x0
remuw x14, x18, x20
fence.i
fence.i
srai x16, x15, 44
c.xor x15, x15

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