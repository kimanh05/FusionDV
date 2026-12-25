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
li x13, 0xd2ffc579d367c05e
li x14, 0x21adf51c22c5341f
li x15, 0x99a21d8a2b20ef6
li x16, 0xe093f2bc687d6b4e
li x17, 0x8b4c3ac39a450096
li x18, 0xb914ccafb85925cf
li x19, 0xe54d4be54d46dfa2
li x20, 0xf88914c145df99a7
li x8, 0xa4a5c0bfd1990468
fmv.d.x f13, x8
li x8, 0x2001d6e091010d8
fmv.d.x f14, x8
li x8, 0xa5886909a55c142e
fmv.d.x f15, x8
li x8, 0xb2d3686ef9e11ba1
fmv.d.x f16, x8
li x8, 0xa9d91750a94b7b7f
fmv.d.x f17, x8
li x8, 0xdf36341c1feade2b
fmv.d.x f18, x8
li x8, 0x10c32c6bb9da5db1
fmv.d.x f19, x8
li x8, 0x5d937b6b1a1d0304
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x85659d9bdf9133fd
sd x10, 0(x9)
li x10, 0x3b8c7e437d2e6179
sd x10, 8(x9)
li x10, 0x41c9455a51d36fc3
sd x10, 16(x9)
li x10, 0x4b8914cda86e0271
sd x10, 24(x9)
li x10, 0x83497d88e420d518
sd x10, 32(x9)
li x10, 0xefed1b457f5773fb
sd x10, 40(x9)
li x10, 0x5342f42629d3fdce
sd x10, 48(x9)
li x10, 0xc042aa14b1767aec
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f14, f14, f15
csrrs x18, fflags, x0
xori x14, x20, 50
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x15
fli.s f13, 0x1.0p-3
csrrs x18, fflags, x0
li x12, 2415919068
ld x17, 4(x12)
fdiv.s f17, f16, f14, dyn
csrrs x16, fflags, x0
c.slli x14, 46
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6575777328762924729 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 7262958605376519860 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2820233770644707391
csrrs x18, time, x14
li x9, 2415919040
c.ld x13, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f16, f19, f20, f18, rtz
csrrs x18, fflags, x0
fmin.s f19, f15, f17
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 3089892677535076446
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, instret, x14
li x20, -1105279976060032399
csrrc x20, instret, x20
addiw x19, x17, -410
slt x18, x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x13
mulhu x13, x15, x16
fnmsub.s f15, f20, f20, f14, rdn
csrrs x19, fflags, x0
c.nop
li x12, 2415919045
c.lw x14, 12(x12)
froundnx.d f20, f18, dyn
csrrs x16, fflags, x0
li x2, 2415919050
c.ldsp x13, 8(sp)
addiw x16, x19, -1643
feq.d x14, f17, f18
csrrs x16, fflags, x0
fence.i
fence.i
mulh x20, x15, x15
fmsub.s f13, f13, f16, f19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x13, x15
froundnx.s f13, f18, dyn
csrrs x15, fflags, x0
fsgnjx.d f19, f18, f18
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x20, x15, x19
fclass.s x17, f15
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x10)
fcvt.s.w f19, x18, dyn
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x20, -1578
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f17, f20, dyn
csrrs x19, fflags, x0
c.mv x14, x18
c.mv x16, x14
c.addi16sp sp, 16
li x19, 6583576959780567650
csrrc x20, mtval, x19
sub x17, x14, x18
fcvt.w.s x19, f13, rup
csrrs x17, fflags, x0
fence.i
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f19, f13, f14, f14, dyn
csrrs x14, fflags, x0
fmv.x.d x13, f15
csrrs x13, fflags, x0
c.add x19, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
fcvt.wu.s x13, f13, rtz
csrrs x19, fflags, x0
fdiv.s f17, f19, f20, rmm
csrrs x17, fflags, x0
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x15, x15
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x19, x19
c.li x20, 17
froundnx.d f15, f20, rne
csrrs x19, fflags, x0
fmv.w.x f14, x20
csrrs x16, fflags, x0
fmadd.d f20, f14, f15, f15, rmm
csrrs x18, fflags, x0
div x17, x14, x15
fminm.s f13, f13, f14
csrrs x20, fflags, x0
fcvt.d.lu f17, x17, rmm
csrrs x13, fflags, x0
fleq.d x16, f13, f19
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slt x18, x16, x17
fleq.d x18, f13, f17
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x18
li x20, 1073779332
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, dcsr, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
divu x20, x14, x14
mulw x13, x13, x20
fence.i
fadd.d f14, f16, f16, dyn
csrrs x14, fflags, x0
addiw x13, x17, 4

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