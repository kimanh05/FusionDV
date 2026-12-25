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
li x13, 0xed51b7db9b4e6a65
li x14, 0x1074ea2bad9d3253
li x15, 0xdb9fb507dd273611
li x16, 0xc8d9566786986ae4
li x17, 0x49d1a5f4ea46dd27
li x18, 0x12105f017690a949
li x19, 0x6cb0f012bc8e034f
li x20, 0x645f555b9f74745e
li x8, 0x49c3402e88b1b646
fmv.d.x f13, x8
li x8, 0x1e23ed268c6471ca
fmv.d.x f14, x8
li x8, 0xaa27017f25dfd610
fmv.d.x f15, x8
li x8, 0xfe3789319739e555
fmv.d.x f16, x8
li x8, 0x8b9b7ab4b0d19b8b
fmv.d.x f17, x8
li x8, 0xf36718c219af4100
fmv.d.x f18, x8
li x8, 0x994ce753da0f3fc6
fmv.d.x f19, x8
li x8, 0xe41b21f6ee4a3b22
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1578a6b6152ad159
sd x10, 0(x9)
li x10, 0x331dd9b1bda69eba
sd x10, 8(x9)
li x10, 0xefd307bc26d9db7b
sd x10, 16(x9)
li x10, 0x2dae708f7ed71e93
sd x10, 24(x9)
li x10, 0x27e2e53cdd0e6ee3
sd x10, 32(x9)
li x10, 0xa15cc18feb862744
sd x10, 40(x9)
li x10, 0x748ae4f09d64d023
sd x10, 48(x9)
li x10, 0x8f7f2f7c2a645f6e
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
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x14
fence.tso
divu x18, x19, x17
fsgnj.d f13, f18, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x15
fadd.s f14, f13, f16, dyn
csrrs x13, fflags, x0
c.nop
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f17, x16, dyn
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x16, f18, rdn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919036
c.sdsp x20, 16(sp)
addiw x20, x16, 1921
c.ebreak
divuw x17, x17, x13
fnmsub.d f15, f13, f19, f13, rmm
csrrs x15, fflags, x0
fmin.d f19, f18, f18
csrrs x13, fflags, x0
fmaxm.s f19, f16, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x14
fence.i
divu x14, x14, x18
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
fnmsub.s f17, f13, f13, f14, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1756594363237115785
csrrs x14, cycle, x13
fmadd.s f13, f18, f17, f14, rmm
csrrs x18, fflags, x0
mulhu x13, x16, x13
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
fcvt.d.wu f16, x15
csrrs x15, fflags, x0
sltiu x17, x16, 954
srai x13, x14, 34
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x14, 19
csrrsi x19, cycle, 10
fsgnj.d f15, f14, f15
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x13, x13, x18
fcvt.w.d x13, f14, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x17, x20, x13
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 2(x8)
csrrs x17, fflags, x0
li x11, 2415919041
fsd f19, 4(x11)
csrrs x20, fflags, x0
slt x20, x15, x13
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 2(x8)
li x13, 25
csrrc x17, mcause, x13
fltq.d x20, f14, f19
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
fmv.x.d x16, f16
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x14
li x11, 2415919060
lwu x13, 0(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x16, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x13, 38
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
mulhsu x14, x13, x20
fclass.d x15, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.lui x20, 0xfffe1
csrrsi x18, instret, 14
fence.i
fence.i
fnmadd.d f19, f13, f13, f20, rdn
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
csrrsi x13, mscratch, 24
fence.i
fsqrt.d f19, f19, dyn
csrrs x13, fflags, x0
fcvt.s.w f15, x15, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x13, x19, x19
fsgnjx.s f20, f19, f16
csrrs x17, fflags, x0
rem x17, x14, x18
fmul.s f20, f16, f20, rdn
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