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
li x13, 0x526b07877c7617c3
li x14, 0x8b3587d519ba342c
li x15, 0x9d6a16dc584442b8
li x16, 0x23859ec1dbde1b91
li x17, 0xd843f051afe8f5f6
li x18, 0x2578dcf85c031d4
li x19, 0xa38b9ff6a13c0059
li x20, 0x9910ff7a55d6e5c2
li x8, 0xca634719e35d3bd7
fmv.d.x f13, x8
li x8, 0xa368d7660fd40c9b
fmv.d.x f14, x8
li x8, 0xae04cfe71df66532
fmv.d.x f15, x8
li x8, 0x949367c2b6174385
fmv.d.x f16, x8
li x8, 0xb9608e868a1cba33
fmv.d.x f17, x8
li x8, 0xf00288ae56345a8b
fmv.d.x f18, x8
li x8, 0x3b8dfef232d1db71
fmv.d.x f19, x8
li x8, 0xaa33079f4ebf8a18
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x42fb32d03b9d31d1
sd x10, 0(x9)
li x10, 0xe92d02c25258118b
sd x10, 8(x9)
li x10, 0x8bd8f753c0e55147
sd x10, 16(x9)
li x10, 0x6f619bd790eac4ae
sd x10, 24(x9)
li x10, 0x15b6e1f29a366d25
sd x10, 32(x9)
li x10, 0x90292bec52ef3f26
sd x10, 40(x9)
li x10, 0x196f0c1fb04f22dc
sd x10, 48(x9)
li x10, 0xfc26236c8afbdef1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
c.addw x15, x13
li x10, 2415919057
c.sd x15, 16(x10)
srl x17, x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x18, 112
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x18
fle.s x16, f20, f14
csrrs x20, fflags, x0
froundnx.d f17, f13, rne
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x13
fence.i
remuw x20, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x18, f14, rdn
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 15(x12)
csrrs x15, fflags, x0
fleq.s x15, f14, f16
csrrs x14, fflags, x0
xor x16, x17, x19
fmul.s f16, f16, f13, rtz
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 775
c.srai x15, 18
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 18
fcvt.d.w f18, x14
csrrs x17, fflags, x0
fsgnjn.d f19, f14, f18
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x13
fclass.s x15, f17
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.s.wu f13, x20, rmm
csrrs x17, fflags, x0
fence.i
fcvt.l.d x20, f19, rmm
csrrs x16, fflags, x0
fsub.d f15, f17, f13, rtz
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x15
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x15
c.srai x14, 15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x13, -22
c.addi x15, -21
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x14
fsgnjn.d f17, f17, f15
csrrs x20, fflags, x0
fence.i
li x10, 2415919071
flw f14, 11(x10)
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x10)
fence.i
divuw x14, x13, x18
c.mv x17, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x16, dscratch1, 26
sltu x20, x13, x15
mulw x19, x20, x20
fmv.w.x f15, x19
csrrs x16, fflags, x0
fmv.x.w x20, f18
csrrs x15, fflags, x0
fnmsub.s f13, f14, f15, f20, dyn
csrrs x19, fflags, x0
csrrwi x13, dpc, 11
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rup
csrrs x13, fflags, x0
li x9, 2415919042
lbu x19, 15(x9)
fence.i
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 11(x12)
fsgnj.s f15, f18, f13
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x18
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f18, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmsub.s f14, f20, f16, f13, rup
csrrs x19, fflags, x0
fsgnjx.s f14, f19, f18
csrrs x13, fflags, x0
fmadd.d f20, f19, f19, f18, rne
csrrs x19, fflags, x0
fence.i
li x11, 2415919058
ld x14, 10(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x19, x13, x19
fmv.d.x f20, x16
csrrs x14, fflags, x0
fence.i
li x11, 2415919061
ld x19, 10(x11)
c.li x16, 31
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
flt.s x13, f19, f19
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli x20, x14, 47
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x18, 12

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