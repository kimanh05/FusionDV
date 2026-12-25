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
li x13, 0xd3146ba4df90f69c
li x14, 0x5a0e317f2c05c09a
li x15, 0x523945003550f850
li x16, 0x61d2ce644b008645
li x17, 0x52821d1d000b0b8a
li x18, 0x1ab2bd3a80d151f6
li x19, 0x5d176f770b439a12
li x20, 0xe755caffb76e33cd
li x8, 0x20b1cad1847fbbe5
fmv.d.x f13, x8
li x8, 0xac7b4b8bda64857
fmv.d.x f14, x8
li x8, 0x7b1d37d542417cb2
fmv.d.x f15, x8
li x8, 0x6c0fed601dd4611e
fmv.d.x f16, x8
li x8, 0x974ac27eba3e2810
fmv.d.x f17, x8
li x8, 0x5e2e7ed13e3acf75
fmv.d.x f18, x8
li x8, 0xa050733995d626d
fmv.d.x f19, x8
li x8, 0xed5090e49cfaba9c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeff94022806c2467
sd x10, 0(x9)
li x10, 0xdd7c9e06112cb2e
sd x10, 8(x9)
li x10, 0x9c0ad32e424e5f5c
sd x10, 16(x9)
li x10, 0x1babbf76d7074989
sd x10, 24(x9)
li x10, 0xbaebb396e799d3a3
sd x10, 32(x9)
li x10, 0xd88666f9e0a2ef5a
sd x10, 40(x9)
li x10, 0xd8836f4f7d85631b
sd x10, 48(x9)
li x10, 0x4d917d81301f64a9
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
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 2415919057
lb x18, 15(x8)
c.addi16sp sp, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x13, x15, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x16
fsgnj.s f20, f16, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x13, x14, 1850
c.srai x14, 19
fmaxm.s f20, f13, f13
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
srl x19, x13, x15
c.and x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x16
divu x13, x13, x15
li x17, -2503080084433165005
csrrw x14, mtval, x17
fcvt.lu.d x20, f15, dyn
csrrs x17, fflags, x0
li x11, 2415919043
sh x13, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x16, x13, 19
li x14, -9223372036854775807
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, mcause, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x14
c.li x15, 13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 0(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6527692000070401596 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -9003784153539711154 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x14, -17
fsub.s f18, f18, f16, dyn
csrrs x15, fflags, x0
fmv.x.d x18, f17
csrrs x13, fflags, x0
fence.i
mulw x13, x13, x16
fcvt.l.s x17, f14, rup
csrrs x15, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x19
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 15(x8)
fence.i
fli.d f15, 0x1.0p-8
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 0(x12)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -7
fcvt.s.w f17, x17, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x14, 50
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x15, fflags, x0
srli x16, x17, 23
fence.i
fleq.s x15, f16, f19
csrrs x19, fflags, x0
and x17, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f16, f14, f20, dyn
csrrs x14, fflags, x0
li x2, 2415919061
c.ldsp x16, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919064
c.swsp x18, 4(sp)
li x12, 2415919035
c.sd x15, 0(x12)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x20
li x12, 2415919049
c.lw x15, 4(x12)
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
divuw x19, x18, x19
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 15(x10)
fcvt.l.d x17, f14, dyn
csrrs x16, fflags, x0
remu x15, x15, x18
fsgnj.s f13, f15, f13
csrrs x16, fflags, x0
li x12, 2415919061
c.ld x13, 16(x12)
fmaxm.d f16, f17, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fleq.d x15, f16, f18
csrrs x13, fflags, x0
fence.tso
xor x16, x20, x15
fence.i
fsub.s f16, f19, f16, dyn
csrrs x20, fflags, x0
fence.i
froundnx.d f17, f18, rdn
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x17, 23
csrrw x17, fflags, x17
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
c.lui x13, 0x8
csrrci x14, mcause, 16
c.srai x15, 39
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.s f14, f19, rup
csrrs x18, fflags, x0
fence.i
fcvt.d.s f16, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f15, x16, rmm
csrrs x19, fflags, x0
fsgnj.s f20, f18, f14
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x19, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 1(x8)
csrrs x16, fflags, x0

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