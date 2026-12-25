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
li x13, 0x2594d00c869df84f
li x14, 0xbe71ee6db4507c8d
li x15, 0x77d6a840d6006e69
li x16, 0x5f6d6dcecc9d6f4f
li x17, 0xe33493b4bc841412
li x18, 0x39f162450e885ee6
li x19, 0xac8a145727b7b670
li x20, 0x44fddafa5e762ff7
li x8, 0x5533665dddaa7f30
fmv.d.x f13, x8
li x8, 0x54f50a14fc3590ba
fmv.d.x f14, x8
li x8, 0xec55080945930369
fmv.d.x f15, x8
li x8, 0x2e95d5bc84cbc3ff
fmv.d.x f16, x8
li x8, 0xd5605ed4b0f537e7
fmv.d.x f17, x8
li x8, 0x5604a45e89bf574a
fmv.d.x f18, x8
li x8, 0x5a2a6811818b949f
fmv.d.x f19, x8
li x8, 0xd6da9b97ee53d03e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca43cdd5f4bc79db
sd x10, 0(x9)
li x10, 0x5aeb6cd33136407a
sd x10, 8(x9)
li x10, 0x80da8558d9d5067e
sd x10, 16(x9)
li x10, 0x851c14049f9ccf8a
sd x10, 24(x9)
li x10, 0xb094832f4d586b1f
sd x10, 32(x9)
li x10, 0xdd6d0dca0ddc7c7
sd x10, 40(x9)
li x10, 0x9fabbd16c7eb1c2c
sd x10, 48(x9)
li x10, 0x471773bdaa1b8832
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
mulh x16, x15, x13
fmul.s f16, f15, f15, rup
csrrs x13, fflags, x0
addi x19, x14, -154
fdiv.d f14, f18, f16, dyn
csrrs x20, fflags, x0
c.lui x15, 0xfffe6
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 30
fcvt.w.d x20, f17, rmm
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
fmin.s f17, f20, f18
csrrs x14, fflags, x0
froundnx.d f15, f19, dyn
csrrs x14, fflags, x0
c.andi x14, 15
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 4(x8)
csrrs x17, fflags, x0
fmaxm.s f16, f15, f16
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 30
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x13, 33
fmul.s f18, f18, f15, rdn
csrrs x19, fflags, x0
fcvt.wu.s x17, f20, rtz
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x15, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x14
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
fmin.d f18, f13, f19
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, dyn
csrrs x20, fflags, x0
li x8, 2415919035
c.sd x13, 8(x8)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x15
divw x20, x20, x18
fcvt.lu.d x20, f14, rup
csrrs x14, fflags, x0
fnmsub.s f20, f17, f14, f15, rup
csrrs x17, fflags, x0
fmv.x.d x19, f14
csrrs x17, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 16(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x13, x18
fminm.s f19, f17, f16
csrrs x18, fflags, x0
c.ebreak
fmsub.d f14, f15, f13, f13, dyn
csrrs x13, fflags, x0
fsgnjx.d f13, f17, f19
csrrs x16, fflags, x0
fleq.s x14, f18, f15
csrrs x14, fflags, x0
fdiv.d f13, f16, f16, rdn
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x20
subw x16, x20, x19
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3826805214 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1666607709 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
fence.i
fli.d f14, 0x1.0p-7
csrrs x16, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
and x16, x13, x18
sltu x15, x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fcvt.l.s x13, f14, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x10)
li x2, 2415919059
c.sdsp x18, 0(sp)
slti x20, x16, -1153
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x20, 20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
fmul.s f17, f18, f19, rup
csrrs x18, fflags, x0
fmax.s f19, f13, f13
csrrs x17, fflags, x0
rem x19, x17, x14
fmin.d f15, f17, f13
csrrs x18, fflags, x0
fround.d f17, f16, dyn
csrrs x19, fflags, x0
fmin.s f20, f19, f20
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x19, 810
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -22
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x19, x14
fsgnj.d f13, f18, f19
csrrs x19, fflags, x0
fcvt.w.d x20, f16, rne
csrrs x19, fflags, x0
froundnx.s f17, f13, rne
csrrs x19, fflags, x0
csrrci x17, time, 0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8847252810204161855 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4245717087030798680 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f19, f19, f18, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x15
c.or x14, x14
remu x18, x16, x19
fnmadd.s f19, f15, f20, f14, rup
csrrs x13, fflags, x0
li x15, -9223372036854775808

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