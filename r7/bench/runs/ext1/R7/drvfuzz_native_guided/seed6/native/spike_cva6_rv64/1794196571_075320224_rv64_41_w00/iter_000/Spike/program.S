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
li x13, 0xa93721b2acd07cb0
li x14, 0xe9adbf4dbd25feb7
li x15, 0x7312dc06826d9957
li x16, 0x9b26ea85a95784d
li x17, 0xfaafb100e030a6f2
li x18, 0xbf0b301474d12bdf
li x19, 0x8d7901e182c5dd4e
li x20, 0xe4b31933e0dc8da
li x8, 0xa79366281628504f
fmv.d.x f13, x8
li x8, 0x225b667336542f0f
fmv.d.x f14, x8
li x8, 0x5ce3f9fc6ae66493
fmv.d.x f15, x8
li x8, 0x5f2eceb5c673170
fmv.d.x f16, x8
li x8, 0xf4f7009e0798c3ec
fmv.d.x f17, x8
li x8, 0xb1d66e5b54785ae2
fmv.d.x f18, x8
li x8, 0xd672b7edce7c4381
fmv.d.x f19, x8
li x8, 0x6812a30e0496dc9d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5fc407ac87f507a
sd x10, 0(x9)
li x10, 0x3d8703b697d260c5
sd x10, 8(x9)
li x10, 0x864e765bba02a325
sd x10, 16(x9)
li x10, 0x553857cbd71dc3cd
sd x10, 24(x9)
li x10, 0x8fe293119833a246
sd x10, 32(x9)
li x10, 0x7fe259a54c564ed
sd x10, 40(x9)
li x10, 0xcd29d34a8069fc5
sd x10, 48(x9)
li x10, 0x260ed1b156a24ea1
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
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x15
fround.d f19, f20, rdn
csrrs x17, fflags, x0
mulw x15, x20, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x15, x14
fence.i
c.li x14, 21
remu x19, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f15, f16, f16
csrrs x20, fflags, x0
fnmsub.d f14, f20, f19, f19, rmm
csrrs x19, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rtz
csrrs x20, fflags, x0
mulw x13, x20, x16
addiw x16, x17, 1923
mulw x15, x18, x17
li x14, 22
csrrc x19, fflags, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x17
froundnx.s f20, f15, rne
csrrs x18, fflags, x0
xori x16, x15, 233
fdiv.d f19, f15, f19, rne
csrrs x16, fflags, x0
li x2, 2415919032
c.sdsp x20, 8(sp)
fcvt.wu.d x17, f19, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919063
lhu x14, 9(x12)
addiw x18, x13, -1276
li x12, 2415919054
lb x14, 14(x12)
fmv.d.x f20, x14
csrrs x18, fflags, x0
c.addiw x20, -25
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 12(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 755834762149265190 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5099804012830571155 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x20, x15, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x14, fflags, x0
fcvt.s.wu f19, x13, dyn
csrrs x16, fflags, x0
froundnx.d f16, f14, rmm
csrrs x14, fflags, x0
fmaxm.d f19, f13, f17
csrrs x18, fflags, x0
xor x20, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x19, f14, rtz
csrrs x19, fflags, x0
fcvt.d.l f14, x20, rne
csrrs x14, fflags, x0
c.srai x14, 63
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmax.d f14, f16, f15
csrrs x15, fflags, x0
fsgnjn.d f16, f18, f17
csrrs x14, fflags, x0
c.addiw x16, 9
fence.i
fli.s f19, 1.0
csrrs x18, fflags, x0
fminm.s f18, f16, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 12(x12)
c.ebreak
fli.s f13, nan
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
sltiu x14, x14, 106
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919034
c.sdsp x14, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f16, x15, rdn
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
fence.i
li x10, 2415919057
ld x20, 5(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f15, f20, f20, f18, dyn
csrrs x14, fflags, x0
fence.i
fcvt.s.w f17, x15, rmm
csrrs x20, fflags, x0
li x12, 2415919063
c.ld x14, 8(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f15, f17, f18
csrrs x18, fflags, x0
mulhsu x15, x15, x19
fleq.s x14, f14, f18
csrrs x18, fflags, x0
fence.i
fminm.s f16, f14, f14
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x13
slti x15, x18, -201
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 3(x8)
li x12, 2415919059
lbu x15, 0(x12)
li x2, 2415919040
c.swsp x14, 16(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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