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
li x13, 0x7ae5d0f2d1a0e77c
li x14, 0x972383695b92aa48
li x15, 0xf086568cae491ade
li x16, 0x895b4938ff4206cc
li x17, 0x419450d27b41425b
li x18, 0x3b288314ef94610e
li x19, 0x14bbfbc4f4d41121
li x20, 0xd32a17e57ad6c3f0
li x8, 0x819e43bc4bfe0e68
fmv.d.x f13, x8
li x8, 0xa7798244cd98f0f1
fmv.d.x f14, x8
li x8, 0xe7b22a2c96f49830
fmv.d.x f15, x8
li x8, 0x4ba88b76f4c1f9d6
fmv.d.x f16, x8
li x8, 0xf967c6cfa11007ef
fmv.d.x f17, x8
li x8, 0x88f97ef907bad232
fmv.d.x f18, x8
li x8, 0xdeb897c0bfc755b
fmv.d.x f19, x8
li x8, 0x35f3dae855631f02
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd377bf12c605de4c
sd x10, 0(x9)
li x10, 0x6b9cdf08038767ac
sd x10, 8(x9)
li x10, 0x7c047c6235d89b58
sd x10, 16(x9)
li x10, 0x58877582b8f28092
sd x10, 24(x9)
li x10, 0x1e8ee3bc23cbda7f
sd x10, 32(x9)
li x10, 0x856778a96f2edae2
sd x10, 40(x9)
li x10, 0x95bba1d470f15632
sd x10, 48(x9)
li x10, 0x1cea5d411ba83e70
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6391222 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1610553527 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919041
c.sd x14, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
or x19, x16, x16
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x17
srai x19, x15, 14
fmaxm.s f14, f20, f15
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x15, x13
li x11, 2415919035
fsd f14, 10(x11)
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f17, 0x1.0p-15
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x19
fcvt.d.s f19, f16
csrrs x17, fflags, x0
divu x19, x13, x19
c.li x18, 2
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
sraiw x14, x16, 8
csrrci x17, dscratch0, 17
fclass.s x18, f15
csrrs x17, fflags, x0
froundnx.s f15, f19, dyn
csrrs x17, fflags, x0
li x12, 2415919070
c.sd x14, 0(x12)
fnmsub.s f20, f17, f18, f16, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 722715367 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 5(x12)
csrrs x16, fflags, x0
fcvtmod.w.d x18, f17, rtz
csrrs x17, fflags, x0
fcvt.l.d x18, f15, rtz
csrrs x15, fflags, x0
li x13, -323663857911371780
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x13
fmin.s f16, f19, f19
csrrs x14, fflags, x0
c.addiw x19, -16
li x10, 2415919044
lh x19, 0(x10)
rem x19, x13, x16
fcvt.w.s x19, f17, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x19, x18, x15
fli.d f19, 65536.0
csrrs x13, fflags, x0
fcvt.wu.d x20, f19, rdn
csrrs x17, fflags, x0
c.mv x16, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x17, fflags, x0
fence.i
fence.i
divw x13, x15, x20
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
remuw x20, x14, x16
sltu x20, x20, x20
fcvt.s.lu f13, x14, dyn
csrrs x14, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x18
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x18
fmv.d.x f20, x20
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919044
lb x13, 10(x10)
remuw x20, x15, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fence.i
srli x19, x18, 41
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3815088382 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2363043706 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x17, x18, x15
feq.d x17, f20, f13
csrrs x15, fflags, x0
c.addiw x14, 6
div x17, x20, x18
li x2, 2415919063
c.sdsp x13, 8(sp)
add x18, x18, x20
li x15, 1669824883246108939
csrrs x20, instret, x15
c.xor x14, x14
rem x13, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f17, f20, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x16, x13, x13
c.add x13, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
fmax.s f20, f13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 1(x10)
li x12, 2415919033
c.ld x15, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.d f15, f19, f19, rmm
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x13, x13
slt x17, x20, x18
li x19, 3521660523100248870
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x17, x13, -294
fclass.s x17, f18
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 50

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