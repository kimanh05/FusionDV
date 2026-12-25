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
li x13, 0x3d87b9d65cf2ebe0
li x14, 0xd9a3e03c2abccd82
li x15, 0x3c81e6ffa45e8626
li x16, 0x1c4306b01a9447a6
li x17, 0x78c9ee100e6242c0
li x18, 0x95cac59cbe0e66eb
li x19, 0xfbfa82da64d02d4a
li x20, 0xd70842c6b1f1a3ec
li x8, 0x72a8cdef0b2fa63e
fmv.d.x f13, x8
li x8, 0xc488a8aeacc6e907
fmv.d.x f14, x8
li x8, 0x16be7ba0fc1153f8
fmv.d.x f15, x8
li x8, 0x64f3518b65fcf058
fmv.d.x f16, x8
li x8, 0xf7a92061b1c1bc3
fmv.d.x f17, x8
li x8, 0xf9d17e9e5f0593cd
fmv.d.x f18, x8
li x8, 0xa46831c396f3b942
fmv.d.x f19, x8
li x8, 0x405afc4c95703c73
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2bf88d0f32bd5abe
sd x10, 0(x9)
li x10, 0x5fe8dc4ed37c4f76
sd x10, 8(x9)
li x10, 0x944fb6da8a3d9003
sd x10, 16(x9)
li x10, 0xe5c18b0fbc5ca190
sd x10, 24(x9)
li x10, 0xec8c877034d615df
sd x10, 32(x9)
li x10, 0x5c2c248f309508b4
sd x10, 40(x9)
li x10, 0x642dd9c805e7c952
sd x10, 48(x9)
li x10, 0x8e261ad86ea877c2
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
fminm.s f13, f19, f14
csrrs x15, fflags, x0
fence.i
fsub.d f16, f19, f14, dyn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x19, x13, 966
fence.i
srlw x17, x17, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x16, -363
c.li x17, -2
li x10, 2415919044
fsd f16, 0(x10)
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, dyn
csrrs x16, fflags, x0
c.or x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 529306892741186500 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2178778807902031663 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919055
sw x18, 15(x11)
fli.d f20, 0x1.0p-4
csrrs x19, fflags, x0
froundnx.d f15, f13, rtz
csrrs x18, fflags, x0
froundnx.s f15, f14, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x17, x15, x16
srliw x17, x13, 19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x14, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x18, x14, x20
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f14, x13, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919053
lhu x15, 9(x10)
c.add x19, x14
fnmsub.s f17, f19, f15, f15, dyn
csrrs x13, fflags, x0
fleq.s x14, f15, f13
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
li x13, 6085182373493629509
csrrs x17, time, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919042
c.sdsp x19, 8(sp)
fence.i
fmaxm.s f13, f20, f18
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 14(x10)
csrrs x20, fflags, x0
fence.i
or x17, x18, x17
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 2(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x13, x13, x17
li x12, 2415919068
fsd f20, 11(x12)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f13, f20, rdn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 917252514 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 359047200 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x16, -2
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x18
mulh x18, x13, x13
fleq.d x19, f13, f13
csrrs x17, fflags, x0
csrrwi x18, dscratch1, 19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f13, f16, f14, f19, rdn
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 4(x11)
csrrs x18, fflags, x0
fcvt.d.wu f20, x18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919068
c.swsp x15, 8(sp)
li x11, 2415919049
c.sw x15, 0(x11)
c.ebreak
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 2(x9)
fence.i
li x8, 2415919040
fld f16, 0(x8)
csrrs x19, fflags, x0
divuw x13, x20, x14
fminm.d f18, f19, f20
csrrs x18, fflags, x0
c.ebreak
fence.i
slliw x16, x15, 21
fnmsub.s f19, f17, f15, f16, rne
csrrs x20, fflags, x0
fence.i
csrrwi x17, dscratch0, 16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x17
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x19
fcvt.l.d x14, f16, dyn
csrrs x20, fflags, x0
fence.i
remu x16, x20, x13
mulhsu x17, x18, x14
fltq.s x16, f20, f17
csrrs x20, fflags, x0
divw x17, x19, x15
or x18, x19, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x19
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 5(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.s f14, f17, f19, rmm
csrrs x17, fflags, x0
rem x13, x19, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjx.d f16, f14, f14
csrrs x17, fflags, x0
fcvt.d.w f20, x15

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