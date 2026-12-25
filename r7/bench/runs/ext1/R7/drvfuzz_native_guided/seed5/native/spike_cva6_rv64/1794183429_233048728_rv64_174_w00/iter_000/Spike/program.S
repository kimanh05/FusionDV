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
li x13, 0x9b5c85e0076028ca
li x14, 0x7000b48237370c9e
li x15, 0xded3c14f4d0d6032
li x16, 0x1950edf5a70dc277
li x17, 0x89782433c3f29daa
li x18, 0xc4ac26d3ed4ba789
li x19, 0x859cdcc6643aa844
li x20, 0x353c825af8b01ec4
li x8, 0x746583bafcef845f
fmv.d.x f13, x8
li x8, 0xefdeebb951cfb31d
fmv.d.x f14, x8
li x8, 0x9f1344f655169eb5
fmv.d.x f15, x8
li x8, 0xe8389ffedeed0d83
fmv.d.x f16, x8
li x8, 0xf2ae95040c1da22
fmv.d.x f17, x8
li x8, 0x5232f982b1a5ebb1
fmv.d.x f18, x8
li x8, 0xd89605810acb95e6
fmv.d.x f19, x8
li x8, 0x25d0f30710ec3d86
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b0ced30b7ab3758
sd x10, 0(x9)
li x10, 0x590ccbf576669c21
sd x10, 8(x9)
li x10, 0x237a12400361789b
sd x10, 16(x9)
li x10, 0x4b750e9bd99a034b
sd x10, 24(x9)
li x10, 0xf3d1acb6e1642bb2
sd x10, 32(x9)
li x10, 0x9fa67f4ae3f08c50
sd x10, 40(x9)
li x10, 0x62a6292176d70f18
sd x10, 48(x9)
li x10, 0x6033215cc744554f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fmaxm.d f16, f14, f13
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x20, x20
fence.i
fleq.s x18, f16, f16
csrrs x17, fflags, x0
c.addi16sp sp, 16
fltq.d x17, f15, f15
csrrs x17, fflags, x0
fli.s f20, 2.0
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919067
flw f19, 5(x11)
csrrs x17, fflags, x0
sraw x19, x16, x18
fdiv.s f13, f18, f18, dyn
csrrs x13, fflags, x0
li x17, 3466642665714881283
csrrs x14, dscratch1, x17
sraiw x17, x18, 31
fmv.d.x f13, x17
csrrs x16, fflags, x0
fcvt.d.l f19, x16, rdn
csrrs x16, fflags, x0
fadd.d f16, f15, f13, dyn
csrrs x15, fflags, x0
mul x19, x14, x14
remw x15, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrwi x17, cycle, 5
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x19
c.srai x14, 22
li x11, 2415919035
ld x16, 16(x11)
li x2, 2415919033
c.sdsp x15, 8(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x13, x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, 29
fence.tso
li x17, 34689018981542176
csrrw x13, mscratch, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rup
csrrs x17, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x9)
andi x15, x14, -161
csrrci x13, time, 16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x16
c.addiw x18, -9
fleq.s x19, f19, f15
csrrs x17, fflags, x0
fence.i
fnmsub.d f18, f16, f14, f17, dyn
csrrs x13, fflags, x0
fmul.s f20, f14, f14, rup
csrrs x20, fflags, x0
mul x13, x14, x20
fclass.d x13, f13
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rup
csrrs x15, fflags, x0
fence.i
li x8, 2415919060
ld x19, 5(x8)
fsub.s f18, f17, f17, dyn
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fadd.s f20, f16, f19, rup
csrrs x15, fflags, x0
lui x15, 65536
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 23
froundnx.s f15, f20, dyn
csrrs x17, fflags, x0
divw x18, x17, x13
csrrsi x17, fflags, 11
fence.i
fnmadd.d f18, f19, f14, f18, rdn
csrrs x16, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x15
fleq.d x13, f17, f16
csrrs x15, fflags, x0
li x12, 2415919042
fsw f14, 16(x12)
csrrs x19, fflags, x0
c.sub x15, x13
fence.i
mulw x18, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x13
c.xor x15, x14
divuw x17, x18, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x19
fdiv.s f18, f15, f18, rne
csrrs x17, fflags, x0
c.ebreak
li x8, 2415919034
c.sd x14, 8(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x18
fsqrt.d f19, f17, rtz
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
c.addi16sp sp, 16
fence.i
fadd.d f14, f15, f20, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f19, f20, f18
csrrs x14, fflags, x0
fmsub.s f16, f18, f20, f19, rdn
csrrs x17, fflags, x0
fcvt.d.wu f19, x16
csrrs x16, fflags, x0
fence orw, i
sltu x19, x16, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x16, x18
fmadd.d f17, f16, f18, f17, dyn
csrrs x19, fflags, x0
addiw x16, x16, -567
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1470029627 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1058861220 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup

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