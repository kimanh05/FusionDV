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
li x13, 0x6e1a3e361b11d09b
li x14, 0x48fa139b24ea90e
li x15, 0xd30226bed3757ab9
li x16, 0x56097663fa96e7d1
li x17, 0xc3bf4ad7a1721701
li x18, 0x8e4c8bebaca0941d
li x19, 0x4759fddd77755571
li x20, 0xb2b0bc9b43fd0cfd
li x8, 0xc45d35a2856f0522
fmv.d.x f13, x8
li x8, 0xca494a02a16c2be9
fmv.d.x f14, x8
li x8, 0x954359d94e0ac44f
fmv.d.x f15, x8
li x8, 0xe4263a22c5a19529
fmv.d.x f16, x8
li x8, 0x47598734d3ba92ae
fmv.d.x f17, x8
li x8, 0xf2199c5e01a3a44e
fmv.d.x f18, x8
li x8, 0x61c0e3600b8e1992
fmv.d.x f19, x8
li x8, 0xd1fbfe7d2ff37df1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd11baad82f023fc1
sd x10, 0(x9)
li x10, 0x59e0102776205602
sd x10, 8(x9)
li x10, 0xae28cb485b9cf35f
sd x10, 16(x9)
li x10, 0xe6831e5d4180bfff
sd x10, 24(x9)
li x10, 0x58e8d1b902aaf5b5
sd x10, 32(x9)
li x10, 0xe61f29391a02e6c5
sd x10, 40(x9)
li x10, 0x150cf8303721daff
sd x10, 48(x9)
li x10, 0x273ead731ca6706b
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
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, dyn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x15, x20
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x19
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2454899369 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2590246187 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f16, f20, f20
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x16, 123
li x11, 2415919057
ld x17, 6(x11)
fence.i
froundnx.s f19, f13, dyn
csrrs x15, fflags, x0
c.addw x15, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f20, f18, f15, f20, dyn
csrrs x20, fflags, x0
fsqrt.s f13, f14, rup
csrrs x14, fflags, x0
flt.d x16, f20, f20
csrrs x18, fflags, x0
fsgnj.d f20, f14, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x14, -1983
c.xor x14, x13
fminm.s f18, f16, f13
csrrs x18, fflags, x0
fminm.d f16, f18, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, 11
fround.d f15, f13, rup
csrrs x15, fflags, x0
c.xor x15, x13
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rdn
csrrs x15, fflags, x0
feq.s x16, f15, f17
csrrs x19, fflags, x0
li x2, 2415919050
c.ldsp x13, 8(sp)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x18, f17, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919059
c.ldsp x18, 8(sp)
fleq.s x15, f20, f19
csrrs x17, fflags, x0
c.and x14, x13
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 7(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1016024682081096684
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, dpc, x20
and x14, x18, x18
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x14
xor x19, x15, x17
srai x14, x19, 40
fence.i
li x2, 2415919056
c.swsp x20, 4(sp)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 7(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x16, x17
c.xor x13, x13
fmsub.s f19, f14, f18, f17, rtz
csrrs x14, fflags, x0
divw x19, x19, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rtz
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rne
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x17
div x15, x18, x16
fence.i
c.xor x15, x14
li x10, 2415919037
fsw f18, 14(x10)
csrrs x16, fflags, x0
fence.tso
fsqrt.d f13, f18, rne
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 1(x9)
mulhu x13, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x18, mtval, 7
li x2, 2415919048
c.sdsp x19, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x14, x20
froundnx.s f17, f15, rmm
csrrs x18, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 15(x9)
fle.d x19, f18, f13
csrrs x19, fflags, x0
fence.i
fmul.d f20, f13, f13, dyn
csrrs x20, fflags, x0
csrrwi x20, dscratch1, 22
divuw x17, x17, x19
fsqrt.s f19, f19, rup
csrrs x15, fflags, x0
fence.i
c.sub x14, x13
fmv.d.x f18, x16
csrrs x13, fflags, x0
c.addw x14, x13
mulhu x18, x16, x17
li x10, 2415919055
sb x14, 1(x10)
li x13, 4233385303453996378
csrrs x16, time, x13
fnmsub.d f13, f20, f16, f16, rmm
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f20, f20, f14
csrrs x18, fflags, x0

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