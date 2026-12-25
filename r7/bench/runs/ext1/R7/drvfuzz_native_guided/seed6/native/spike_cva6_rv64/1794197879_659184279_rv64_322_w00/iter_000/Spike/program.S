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
li x13, 0x1c387383efdb287a
li x14, 0x6283ed58b4f2e9de
li x15, 0x16e85be23c4b2950
li x16, 0xa2728c6a54fd42a
li x17, 0xd320b989583d4de6
li x18, 0xc6e5cd9543b6a2c
li x19, 0x9216716673204c90
li x20, 0xcca816bcbc8dcc3f
li x8, 0x70738b2176c19ae6
fmv.d.x f13, x8
li x8, 0x2d22f2340dd3328d
fmv.d.x f14, x8
li x8, 0x70c258ceee25ad14
fmv.d.x f15, x8
li x8, 0x85710f53fa7252cd
fmv.d.x f16, x8
li x8, 0x4851383c3a620fdc
fmv.d.x f17, x8
li x8, 0x4d0e9faf0216587b
fmv.d.x f18, x8
li x8, 0xa5eb578a3d376a33
fmv.d.x f19, x8
li x8, 0xc5e19508f9e0d972
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a4a3dfac96d2440
sd x10, 0(x9)
li x10, 0x5cf1d12a12a1d7b7
sd x10, 8(x9)
li x10, 0x2a702c0304a8a1c8
sd x10, 16(x9)
li x10, 0xc9be7086a14d86fa
sd x10, 24(x9)
li x10, 0x4057666475edf4c9
sd x10, 32(x9)
li x10, 0x541362416e5d4fea
sd x10, 40(x9)
li x10, 0xe5750491b1a3624d
sd x10, 48(x9)
li x10, 0x594eb05ba1edb97a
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
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 30
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.mv x20, x18
fcvt.d.w f16, x15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 45
c.lui x14, 0xfffe3
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fmaxm.s f15, f16, f13
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x15
remuw x18, x20, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 6(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6759306736059110958
csrrs x16, cycle, x14
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x16
fmv.x.w x13, f14
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x17
fcvt.l.d x13, f14, dyn
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 8(x9)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
feq.s x18, f16, f17
csrrs x18, fflags, x0
mul x15, x16, x15
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
fmsub.d f13, f19, f14, f14, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x15, mscratch, 8
li x19, -9223372036854775789
csrrw x17, mcause, x19
fnmadd.s f20, f20, f14, f14, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x13
csrrsi x18, time, 1
fence.i
fli.s f20, 3.0
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fminm.s f14, f16, f14
csrrs x15, fflags, x0
csrrwi x13, instret, 8
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x20, 6963825056623616802
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, mscratch, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x16, x15, -1728
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f20, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x14, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x19, 36
andi x17, x13, -1560
fleq.s x20, f14, f20
csrrs x13, fflags, x0
li x14, -461726575361020956
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, cycle, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x12)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x20
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 16(x8)
csrrs x14, fflags, x0
fence.i
fnmadd.d f16, f13, f14, f14, rup
csrrs x19, fflags, x0
fence.i
mulh x16, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x13, x19, x17
remu x19, x17, x20
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919043
lwu x14, 11(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x14
froundnx.d f18, f14, dyn
csrrs x13, fflags, x0
fence.i
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 5(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x19, fflags, x0
slt x13, x16, x16
li x11, 2415919068
c.sw x13, 16(x11)
addi x18, x16, 1128
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x13, x20, -1864
fle.d x18, f17, f14
csrrs x18, fflags, x0
slliw x15, x19, 2
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x20
divu x13, x20, x17
fcvt.d.w f19, x20
csrrs x19, fflags, x0
fence.i
c.slli x19, 11
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x13, fflags, x0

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