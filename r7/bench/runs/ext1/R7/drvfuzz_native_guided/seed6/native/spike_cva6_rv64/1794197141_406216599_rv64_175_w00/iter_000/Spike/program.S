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
li x13, 0x7f0507c0cc37ec96
li x14, 0xe4a69ba35f8faca1
li x15, 0x80a941b0d5639a5a
li x16, 0xa11f5a90ab0ea7c6
li x17, 0xe91e0e95a3291674
li x18, 0x67c3986a5ade3f78
li x19, 0x1ad5d218c8d5d3d2
li x20, 0x2c7aa1de2063dda
li x8, 0xe420f53961109bea
fmv.d.x f13, x8
li x8, 0xbdcbc8c3da49eb3b
fmv.d.x f14, x8
li x8, 0x579567c18648b9bc
fmv.d.x f15, x8
li x8, 0x73a78c88e629bfed
fmv.d.x f16, x8
li x8, 0x6ccecf34330d7caf
fmv.d.x f17, x8
li x8, 0x855add91da8201f6
fmv.d.x f18, x8
li x8, 0xd95af9a299f02f29
fmv.d.x f19, x8
li x8, 0x5516b47e7800dd2a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb9ad106d22de48c2
sd x10, 0(x9)
li x10, 0x80585855b772c6da
sd x10, 8(x9)
li x10, 0xc7aaed062f585b18
sd x10, 16(x9)
li x10, 0xf26445c5c1c72df3
sd x10, 24(x9)
li x10, 0x3d571d4727e1bd62
sd x10, 32(x9)
li x10, 0x59eb4535c06a752c
sd x10, 40(x9)
li x10, 0xd0405513f9a99335
sd x10, 48(x9)
li x10, 0xa351d90982eb1e6d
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
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 3(x9)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919061
c.sdsp x20, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rup
csrrs x16, fflags, x0
mulh x15, x18, x15
fence.i
xor x20, x20, x13
c.lui x15, 0xffff2
fence.i
mulw x16, x19, x20
fmsub.s f18, f15, f20, f15, rne
csrrs x16, fflags, x0
ori x15, x16, -1665
fli.d f14, 1.0
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
c.addi x16, -1
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x19, x16, 5
fmsub.s f15, f19, f15, f14, dyn
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x15
fcvt.lu.d x15, f17, dyn
csrrs x13, fflags, x0
c.addi x13, -8
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f19, f15, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f20, f19, f20
csrrs x15, fflags, x0
addi x17, x14, 1305
c.mv x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x14, f16, f18
csrrs x19, fflags, x0
srliw x15, x17, 1
fcvt.l.s x20, f15, rne
csrrs x15, fflags, x0
remu x19, x20, x20
fsgnjx.d f20, f20, f20
csrrs x15, fflags, x0
li x10, 2415919061
lhu x20, 1(x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919038
ld x17, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x15, x17, x17
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 5(x10)
li x14, -6962734678228366365
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch0, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x17
li x15, 8
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, mcause, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x13, x17, 803
fmadd.d f13, f20, f18, f17, rne
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x17
li x9, 2415919065
fsw f16, 10(x9)
csrrs x20, fflags, x0
fmul.d f17, f19, f19, rmm
csrrs x14, fflags, x0
c.subw x14, x14
fence.i
fcvt.s.lu f20, x16, rtz
csrrs x16, fflags, x0
li x9, 2415919067
fld f16, 6(x9)
csrrs x18, fflags, x0
c.nop
fence.i
li x20, -9125766060177312363
csrrc x19, instret, x20
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 8(x12)
remuw x18, x18, x15
fltq.s x14, f17, f20
csrrs x19, fflags, x0
mulhsu x14, x20, x19
div x15, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7513099027725132649 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 7019890801213245193 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f16, f15, f16, f14, rne
csrrs x19, fflags, x0
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x17, fflags, x0
fence.i
li x11, 2415919070
lhu x14, 10(x11)
fence.i
c.ebreak
c.xor x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x15, x16, 3
csrrsi x13, frm, 21
fence.i
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x16
fli.s f18, 16.0
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 9(x9)
csrrs x14, fflags, x0
fence.i
li x10, 2415919034
fsd f14, 1(x10)
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x20, fflags, x0
divw x18, x16, x18
c.addiw x17, -29
fleq.d x16, f18, f17
csrrs x20, fflags, x0
fence.i
fsgnjx.d f19, f15, f14
csrrs x14, fflags, x0
srlw x13, x13, x15
fcvt.w.s x19, f18, rne
csrrs x16, fflags, x0
li x13, 31
csrrc x19, fflags, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 0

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