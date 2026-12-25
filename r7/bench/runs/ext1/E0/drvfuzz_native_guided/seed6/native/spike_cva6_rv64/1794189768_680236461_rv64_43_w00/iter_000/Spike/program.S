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
li x13, 0xcd67c93dfe927b15
li x14, 0xfd6cb3c736661e75
li x15, 0xe2183816ba164e58
li x16, 0x968051a542f2fd02
li x17, 0x4c844ab2e885ea63
li x18, 0x82946a1690858163
li x19, 0x7c7f63e56688c54a
li x20, 0xd58f2cf0098aa653
li x8, 0xabcce7cd249d08a
fmv.d.x f13, x8
li x8, 0x4ec9872fd675b144
fmv.d.x f14, x8
li x8, 0xc94019617f6d5cf8
fmv.d.x f15, x8
li x8, 0x4da9afef8da86c3c
fmv.d.x f16, x8
li x8, 0x6c9cf457d54388c8
fmv.d.x f17, x8
li x8, 0x76a4697d67f013e7
fmv.d.x f18, x8
li x8, 0x81d17ab9c8f2c014
fmv.d.x f19, x8
li x8, 0x6f2940dd14f1411f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x17df2eae32978d38
sd x10, 0(x9)
li x10, 0x92b922081bb04062
sd x10, 8(x9)
li x10, 0x31a3c01f7ab25d2b
sd x10, 16(x9)
li x10, 0xefd4c02e21f947fa
sd x10, 24(x9)
li x10, 0xd6a0eb553806d09
sd x10, 32(x9)
li x10, 0xc77f5b7bab5b6322
sd x10, 40(x9)
li x10, 0x5b98b767e099688e
sd x10, 48(x9)
li x10, 0xba0343e70e67e74d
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 26
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
c.li x18, -23
fcvt.s.wu f20, x14, rup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x15, x15, x19
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 6(x10)
fcvt.d.lu f20, x14, rdn
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x16
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rmm
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x20
and x15, x16, x18
csrrci x20, frm, 12
fence.i
fcvt.w.d x13, f15, dyn
csrrs x20, fflags, x0
fence.i
c.li x14, -31
fence.i
fmin.s f15, f20, f17
csrrs x18, fflags, x0
rem x13, x15, x20
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x13
fle.s x18, f20, f15
csrrs x15, fflags, x0
ori x17, x20, -1098
fli.s f19, 1.5
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fround.s f19, f14, dyn
csrrs x17, fflags, x0
c.sub x15, x14
fminm.s f15, f16, f19
csrrs x19, fflags, x0
li x12, 2415919057
c.sw x15, 0(x12)
fleq.d x15, f19, f13
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x17
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x19
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f19, f20, f16, f20, rup
csrrs x15, fflags, x0
c.lui x20, 0xc
sra x15, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x19, dscratch1, 17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x11, 2415919061
lhu x13, 14(x11)
slti x15, x17, 882
fcvt.d.w f15, x13
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f19, f14, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x20
fcvt.l.s x14, f16, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x18
feq.s x16, f19, f19
csrrs x19, fflags, x0
fsgnjx.s f20, f20, f18
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x17
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 10(x9)
fcvt.wu.s x17, f18, rne
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 3
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x18, x15
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x13
csrrs x20, fflags, x0
fence.i
fle.d x13, f19, f19
csrrs x19, fflags, x0
fmadd.d f19, f13, f15, f18, rne
csrrs x18, fflags, x0
fcvt.l.s x16, f16, rtz
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
feq.s x14, f13, f14
csrrs x16, fflags, x0
fence.i
li x12, 2415919043
lhu x20, 13(x12)
fence ior, o
fcvt.w.d x16, f19, rne
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x16
li x11, 2415919053
c.ld x13, 0(x11)
csrrwi x19, instret, 27
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x15, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -425823877050150739 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6390165514001787600 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919062
c.lwsp x19, 4(sp)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x19
addiw x15, x14, -779
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 34
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 9
c.srai x13, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup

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