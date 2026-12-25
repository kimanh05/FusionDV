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
li x13, 0xc5b1181236c49385
li x14, 0xe6dfddafa2e03a51
li x15, 0xf2db3b101ac75c8a
li x16, 0xd9378fea211319
li x17, 0xe216de39ca644f14
li x18, 0xb9184f75509446f4
li x19, 0x3ea31eadf42f5a7b
li x20, 0x19192a62ce29c88c
li x8, 0x23a2f2e038f06811
fmv.d.x f13, x8
li x8, 0x5aaf5abf922e0c72
fmv.d.x f14, x8
li x8, 0x921e3bf38873b91e
fmv.d.x f15, x8
li x8, 0x37d8adb7047fb363
fmv.d.x f16, x8
li x8, 0x4da5d7a80530e63b
fmv.d.x f17, x8
li x8, 0x5d1849ccb56b3740
fmv.d.x f18, x8
li x8, 0x83892a125e6a09f6
fmv.d.x f19, x8
li x8, 0x9a2f27d79ffe9d2a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x856158054bf8f1a1
sd x10, 0(x9)
li x10, 0xb63131d698c72cd7
sd x10, 8(x9)
li x10, 0xed2cc27e2e66efb1
sd x10, 16(x9)
li x10, 0x6689d57f753bb543
sd x10, 24(x9)
li x10, 0xe3783c9c3d5f4be8
sd x10, 32(x9)
li x10, 0x6c0e77379a9d36be
sd x10, 40(x9)
li x10, 0x6387345969ecaecd
sd x10, 48(x9)
li x10, 0x3dad4ab899ef3e9e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
divu x15, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmaxm.s f18, f16, f19
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x14
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919040
lhu x13, 10(x8)
c.and x13, x13
fli.d f20, 0.4375
csrrs x14, fflags, x0
fsgnj.s f13, f18, f20
csrrs x14, fflags, x0
fsgnjx.d f16, f14, f19
csrrs x18, fflags, x0
flt.s x13, f18, f16
csrrs x19, fflags, x0
fadd.d f17, f18, f20, dyn
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x18, 425984
fcvtmod.w.d x17, f20, rtz
csrrs x19, fflags, x0
fmv.x.w x16, f18
csrrs x15, fflags, x0
fence.i
fmv.d.x f13, x15
csrrs x19, fflags, x0
addi x13, x14, -1397
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x19, -1850
fence.i
fcvt.s.w f16, x14, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fnmsub.d f18, f17, f19, f17, rtz
csrrs x17, fflags, x0
fcvt.lu.s x16, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x13, fflags, x0
divu x14, x14, x17
li x11, 2415919055
c.ld x13, 8(x11)
fli.d f16, 8.0
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 9(x8)
csrrwi x20, mcause, 20
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rmm
csrrs x13, fflags, x0
mulw x16, x13, x14
fcvt.s.w f13, x19, rdn
csrrs x17, fflags, x0
fmaxm.d f13, f20, f15
csrrs x16, fflags, x0
slliw x20, x18, 24
fmaxm.s f16, f18, f16
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
c.xor x15, x14
sltu x19, x20, x14
remuw x14, x18, x16
li x11, 2415919070
lh x16, 4(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 1
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f18, f17, f18, f16, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f17, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x13
c.addw x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033
c.sdsp x20, 16(sp)
li x18, 8509871285725628746
csrrw x17, dscratch1, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x13, x13
addi x14, x16, 828
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x15
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x19
remw x16, x15, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, -1958
li x8, 2415919045
c.ld x14, 16(x8)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x20, x13
fence.i
li x18, 1541410040454287055
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval, x18
fmaxm.s f14, f17, f13
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x20
remw x14, x14, x15
c.mv x16, x18
fminm.d f15, f19, f19
csrrs x14, fflags, x0
c.srai x14, 35
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x15, 0xffff6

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