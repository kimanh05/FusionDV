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
li x13, 0xe8de997cc8a51507
li x14, 0x96bb5a65662562ff
li x15, 0x9fcfa76629fd1a47
li x16, 0x984fc22340cfe39a
li x17, 0xeb4c58941e2e4eac
li x18, 0x49f7217208a4b6a4
li x19, 0x6380bbbc4f81437
li x20, 0xbb0572358cff
li x8, 0x2fa420eacca88bb5
fmv.d.x f13, x8
li x8, 0xd43d4934f8c17438
fmv.d.x f14, x8
li x8, 0x3f124d05acaf97a2
fmv.d.x f15, x8
li x8, 0x1a8d2f4a139fc7ee
fmv.d.x f16, x8
li x8, 0xb9d721b2e6f82b05
fmv.d.x f17, x8
li x8, 0x8dec6214b7d5bc2d
fmv.d.x f18, x8
li x8, 0xd7252be42e53317c
fmv.d.x f19, x8
li x8, 0xb8b81dbf64f0764b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd02262fa8c4a37dd
sd x10, 0(x9)
li x10, 0xa87489bdacb1b52a
sd x10, 8(x9)
li x10, 0x65b00adc16e56092
sd x10, 16(x9)
li x10, 0x389ace251ee4bbb8
sd x10, 24(x9)
li x10, 0xb77e5d3f97dad2fb
sd x10, 32(x9)
li x10, 0x78f1fa73fff42ffc
sd x10, 40(x9)
li x10, 0x501b16c64de4a73c
sd x10, 48(x9)
li x10, 0xe337af11debabdf5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fence.i
c.andi x15, -17
mulw x14, x19, x14
slliw x15, x17, 8
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fmv.x.w x16, f19
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
sra x15, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 21
li x18, -1203121328301964989
csrrc x13, dscratch0, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x15
fcvt.wu.s x20, f14, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
fli.s f17, 256.0
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x17
mulhu x14, x20, x15
xor x14, x20, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x19, x15
fle.s x19, f20, f15
csrrs x16, fflags, x0
li x14, 1141587272
csrrw x17, dcsr, x14
li x15, 6177254670908948692
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x15
flt.s x17, f20, f20
csrrs x16, fflags, x0
fdiv.s f13, f19, f18, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2355953220 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2253299891 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x19, x17
li x11, 2415919059
lhu x17, 9(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x20
fltq.d x19, f18, f13
csrrs x16, fflags, x0
fmaxm.d f13, f17, f15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence iow, i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fsqrt.s f18, f19, dyn
csrrs x16, fflags, x0
fleq.d x17, f14, f17
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rtz
csrrs x13, fflags, x0
fleq.d x15, f16, f18
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 15(x12)
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
div x17, x19, x19
fround.d f15, f13, rdn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x13, -1974
fcvt.lu.d x13, f18, dyn
csrrs x17, fflags, x0
li x8, 2415919063
lb x20, 5(x8)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x20, 2003
c.subw x13, x14
li x20, 7419354857822379202
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x20
fence.i
c.addw x14, x13
divu x20, x16, x15
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 9(x8)
csrrs x20, fflags, x0
divw x20, x19, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f19, f19, f13, f18, dyn
csrrs x13, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x17, fflags, x0
div x20, x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x18, x13, -407
c.andi x14, 16
c.srai x14, 51
fleq.s x19, f18, f16
csrrs x17, fflags, x0
fminm.d f20, f17, f20
csrrs x20, fflags, x0
fmin.d f19, f13, f19
csrrs x19, fflags, x0
fcvt.d.l f14, x16, rmm
csrrs x16, fflags, x0
c.add x20, x14
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x15
c.mv x15, x15
fclass.d x17, f15
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fclass.d x13, f15
csrrs x18, fflags, x0
fence.i
c.mv x14, x13
add x20, x14, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x13, x14
c.lui x14, 0xfffe9
fmadd.d f17, f14, f15, f17, dyn
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fnmadd.s f19, f17, f15, f19, dyn
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x17
c.and x14, x13
li x2, 2415919042
c.sdsp x20, 0(sp)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x20
fminm.d f13, f19, f19
csrrs x15, fflags, x0
li x16, 2478732264248937222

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