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
li x13, 0x11bdec6436a572f0
li x14, 0x56812a11032197db
li x15, 0x6686c2d35f55948
li x16, 0x5221e51bbb2572a8
li x17, 0x265e50f8bd1dc67c
li x18, 0xc345279d6d1640e9
li x19, 0x50c18e3a16b44f67
li x20, 0x4db5caa01444d409
li x8, 0x7c1d1914bbca2bfb
fmv.d.x f13, x8
li x8, 0x263a69da673b6195
fmv.d.x f14, x8
li x8, 0x9d040a2f9fafb37c
fmv.d.x f15, x8
li x8, 0x4979f326a7fecd71
fmv.d.x f16, x8
li x8, 0xf62b7e7afe2ad5ea
fmv.d.x f17, x8
li x8, 0x5f45d81c71e2092e
fmv.d.x f18, x8
li x8, 0xf8ce94f7f29bbcc5
fmv.d.x f19, x8
li x8, 0x67417398f2b9c2e2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x92de08e07e25e20b
sd x10, 0(x9)
li x10, 0x60d95dba3b428149
sd x10, 8(x9)
li x10, 0x32f9b024619d8bc
sd x10, 16(x9)
li x10, 0x7ed4da4308e08959
sd x10, 24(x9)
li x10, 0x7cf12835b914f241
sd x10, 32(x9)
li x10, 0xbf5e0e7cb65d43dd
sd x10, 40(x9)
li x10, 0x2f833c77075f0880
sd x10, 48(x9)
li x10, 0x1914ea89004ae7c9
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
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f20, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -30
ori x19, x18, -1926
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x19
divu x19, x16, x18
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x13
froundnx.d f13, f18, rup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2870166996128245868 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3513939427663653397 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x15, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x9)
csrrs x17, fflags, x0
li x2, 2415919041
c.swsp x20, 8(sp)
fcvt.d.lu f13, x18, rtz
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
mulh x14, x17, x16
fdiv.s f17, f17, f18, rtz
csrrs x13, fflags, x0
fence.i
fsgnjx.d f17, f16, f16
csrrs x20, fflags, x0
fnmadd.d f13, f20, f20, f17, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f15, x19, rdn
csrrs x15, fflags, x0
csrrsi x15, mtval2, 2
fence.i
mulw x19, x14, x20
fcvt.s.lu f19, x17, rne
csrrs x13, fflags, x0
mul x14, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slti x13, x13, 867
li x8, 2415919067
flw f18, 11(x8)
csrrs x19, fflags, x0
c.lui x19, 0xfffe0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x14, x19, 1321
c.or x14, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 4(x10)
csrrs x17, fflags, x0
rem x18, x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f13, min
csrrs x14, fflags, x0
fcvt.l.d x14, f17, rne
csrrs x17, fflags, x0
fence.i
fsqrt.d f19, f20, dyn
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x16, x16, x18
flt.s x18, f16, f13
csrrs x17, fflags, x0
li x15, 7417312845073936480
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x13, dpc, x15
sllw x13, x14, x20
fmv.x.w x19, f19
csrrs x14, fflags, x0
fence.i
addi x13, x14, 1139
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x16, fflags, x0
li x16, 30
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x15, mcause, x16
fence.tso
fence.i
csrrwi x15, fflags, 3
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x13, x15, x18
c.srai x14, 51
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
c.srli x15, 20
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x14
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x14, x18
addw x14, x20, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x16, x20, 27
fence.i
divu x16, x16, x15
li x19, 8899717678806682845
csrrc x20, dscratch0, x19
li x11, 2415919055
lwu x17, 1(x11)
fmv.x.w x19, f17
csrrs x20, fflags, x0
c.addi x19, -5
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, dyn
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x20
fnmsub.d f20, f15, f20, f19, rdn
csrrs x14, fflags, x0
fmsub.s f18, f14, f14, f17, rup
csrrs x18, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
andi x15, x19, -1958
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16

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