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
li x13, 0x5f4a919a2f1b7d6b
li x14, 0x3cd94be7c1343ce7
li x15, 0x68abac4de35641a6
li x16, 0xa833bc6fdc2c8208
li x17, 0x67f4a25fa8d33994
li x18, 0x3d3569cbb67ea09b
li x19, 0x6f37ba5565b2c4ed
li x20, 0x5f0aa264a14d343d
li x8, 0x7badc47086b6bcbc
fmv.d.x f13, x8
li x8, 0xedc78096bc23c9b9
fmv.d.x f14, x8
li x8, 0xf4ef509533c3a57f
fmv.d.x f15, x8
li x8, 0xdd1a863f9376ddd5
fmv.d.x f16, x8
li x8, 0xd4b28b21876f1951
fmv.d.x f17, x8
li x8, 0x1c388c4ed4ffa056
fmv.d.x f18, x8
li x8, 0x456d7cb08a2e5e08
fmv.d.x f19, x8
li x8, 0x2bb215d606f1e6f6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x13decb190707654f
sd x10, 0(x9)
li x10, 0x9bb104e75f190cf9
sd x10, 8(x9)
li x10, 0xa8a28691bc5fa703
sd x10, 16(x9)
li x10, 0xd3df00b9e2499cc9
sd x10, 24(x9)
li x10, 0xbaea1e0298b80760
sd x10, 32(x9)
li x10, 0x2d295c6202968e12
sd x10, 40(x9)
li x10, 0xacc7ba4c284e37e3
sd x10, 48(x9)
li x10, 0x5fc791247b932c3b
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
fcvt.s.w f13, x15, rne
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x14
c.li x19, 18
li x18, -2998866904890042200
csrrs x14, dscratch0, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919035
c.sdsp x15, 8(sp)
fmaxm.d f15, f13, f15
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 34
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x16, f14
csrrs x19, fflags, x0
li x10, 2415919039
lb x20, 4(x10)
sltiu x16, x17, -400
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919053
c.sd x14, 8(x12)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x9)
li x11, 2415919042
lh x20, 14(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 13
slti x18, x20, -607
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8833297500187943203 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3889945342725779012 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -182976616770915970
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, mtval, x14
fmin.s f15, f18, f17
csrrs x20, fflags, x0
fence.i
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x10)
csrrci x19, frm, 24
div x18, x14, x18
mulhu x17, x19, x13
fcvt.d.s f19, f16
csrrs x18, fflags, x0
c.slli x14, 50
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x17, 23
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x16
li x10, 2415919035
sw x19, 12(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 54
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x13, x15
fsub.s f15, f20, f18, rtz
csrrs x18, fflags, x0
divu x18, x20, x17
fltq.s x16, f17, f20
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fence.i
fadd.s f15, f17, f16, rup
csrrs x13, fflags, x0
fsub.d f17, f20, f19, dyn
csrrs x17, fflags, x0
sra x14, x20, x20
li x12, 2415919069
c.sw x14, 12(x12)
remu x16, x17, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 2
c.addi x13, -7
li x11, 2415919035
c.sd x15, 8(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x16, x17, x19
fclass.s x15, f16
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x16, f17, f13
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 8(x11)
c.subw x14, x14
srl x20, x20, x15
fence.i
fle.s x15, f18, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f20, f15, f20
csrrs x17, fflags, x0
fmin.d f16, f13, f15
csrrs x17, fflags, x0
c.srli x14, 55
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x15, f16
csrrs x19, fflags, x0
fmv.w.x f19, x13
csrrs x16, fflags, x0
li x12, 2415919067
c.lw x13, 4(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x13, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x18
li x9, 2415919049
sb x13, 10(x9)
fmadd.s f17, f15, f19, f14, rne
csrrs x13, fflags, x0
fence.i
fleq.d x17, f19, f17
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 16(x8)
csrrwi x16, fcsr, 4
li x9, 2415919051
fsw f15, 9(x9)
csrrs x15, fflags, x0
fsgnjn.s f20, f15, f16
csrrs x20, fflags, x0
flt.d x14, f13, f15
csrrs x20, fflags, x0
fence.i
li x14, 4715673331482353168
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, dpc, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2970591291462616670 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2285518492705603513 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x19, x20, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f18, f20, f13, f17, dyn
csrrs x15, fflags, x0
divu x19, x20, x16
fence.i
fminm.d f19, f15, f13
csrrs x15, fflags, x0
fcvt.l.d x17, f18, dyn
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