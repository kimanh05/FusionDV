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
li x13, 0xc9568dc5bdc5ca19
li x14, 0x875ffceb3a434ee1
li x15, 0x8e11b4036483a532
li x16, 0x9addc5212c0e1e11
li x17, 0x9acef90271c36a42
li x18, 0x61156859613fc26
li x19, 0x7bea45c9247b5bf4
li x20, 0x7d71bb8dd3fb6a87
li x8, 0xcc2f85e6eac84c49
fmv.d.x f13, x8
li x8, 0x6391bd580d24a47e
fmv.d.x f14, x8
li x8, 0xea0318a0d32643aa
fmv.d.x f15, x8
li x8, 0xc85306621d19dd26
fmv.d.x f16, x8
li x8, 0x32ee045e946cc6e2
fmv.d.x f17, x8
li x8, 0xdfedecf6a587fdd1
fmv.d.x f18, x8
li x8, 0x8b9889f059545fbf
fmv.d.x f19, x8
li x8, 0x581bbb7e8aa204c2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14b4bf1635f842a2
sd x10, 0(x9)
li x10, 0x20ea61f297594352
sd x10, 8(x9)
li x10, 0x5a67e912bb60374
sd x10, 16(x9)
li x10, 0x3ccff8cf8301a291
sd x10, 24(x9)
li x10, 0x7df9aff4a0604ce5
sd x10, 32(x9)
li x10, 0xe737453792e7a95b
sd x10, 40(x9)
li x10, 0xa49cf1ab206f1a3d
sd x10, 48(x9)
li x10, 0x9b30b102ba4cb987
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
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 8(x8)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rdn
csrrs x14, fflags, x0
fmv.x.d x17, f17
csrrs x17, fflags, x0
fleq.d x17, f16, f18
csrrs x14, fflags, x0
froundnx.s f20, f18, rtz
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x19
li x20, -8524680598168790921
csrrc x14, mtval, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 0(x12)
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 739981978 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x17
li x17, 728827675163447925
csrrc x16, mtval, x17
divu x18, x19, x19
fence.i
li x16, 2820817551285735950
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x16
li x2, 2415919066
c.lwsp x19, 8(sp)
fadd.d f14, f20, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 11(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fcvt.wu.s x17, f17, rmm
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x17, fflags, x0
fmv.w.x f15, x14
csrrs x13, fflags, x0
c.srai x15, 26
fmin.s f19, f16, f13
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x20
fli.s f20, 0.75
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x18, -250
li x11, 2415919045
sb x13, 3(x11)
fsgnjx.d f14, f20, f20
csrrs x20, fflags, x0
c.lui x13, 0xfffe5
fli.s f20, 256.0
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x14
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x16, x15
fmaxm.d f19, f15, f14
csrrs x14, fflags, x0
c.sub x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x17
li x11, 2415919050
fsw f19, 2(x11)
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x17, x16
fmadd.s f20, f19, f20, f20, rtz
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 8(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f19, f16, f15, f19, rne
csrrs x20, fflags, x0
fence.i
fmaxm.d f15, f17, f15
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x18
srai x14, x13, 26
fcvt.s.w f19, x19, dyn
csrrs x14, fflags, x0
c.nop
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.s x14, f15
csrrs x17, fflags, x0
fence.i
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -100434272465639438
csrrc x15, dscratch0, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x16
divw x16, x18, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x16
fence.i
fsub.d f16, f20, f20, rtz
csrrs x16, fflags, x0
c.mv x13, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rmm
csrrs x15, fflags, x0
and x16, x15, x20
csrrci x16, mtval, 31
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x20, x16, -561
fmadd.d f15, f14, f17, f13, dyn
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 52
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x14, 1061
li x9, 2415919047
lh x18, 13(x9)
fence.i
li x2, 2415919055
c.ldsp x17, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x16, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
divuw x19, x15, x19
mulhu x16, x15, x17
fmv.x.d x14, f15
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 1(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x13
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 3(x8)
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)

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