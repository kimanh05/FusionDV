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
li x13, 0xe6e3b63e3a174806
li x14, 0xe524cea23cb3e89
li x15, 0x7eae34b24a0ee06e
li x16, 0x48ace1a8298445cf
li x17, 0xaeddb0750482017d
li x18, 0x6b1ac830fddb87d7
li x19, 0x7c6035aab96c95dc
li x20, 0x6f377273861ce8fc
li x8, 0x9e5d27a8a8d899fd
fmv.d.x f13, x8
li x8, 0x56c69c2644ba3bc3
fmv.d.x f14, x8
li x8, 0x98b7be20dfa31d67
fmv.d.x f15, x8
li x8, 0x6263a3c9ddd38ac0
fmv.d.x f16, x8
li x8, 0xb451181c3a98d5d2
fmv.d.x f17, x8
li x8, 0x7adf17ee9123d0ab
fmv.d.x f18, x8
li x8, 0xb93e752645259a59
fmv.d.x f19, x8
li x8, 0x2432f028d62ee9db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4bb96b6feb28242
sd x10, 0(x9)
li x10, 0xf335d48f7276b180
sd x10, 8(x9)
li x10, 0x8fd29425592aa3c4
sd x10, 16(x9)
li x10, 0x5150f308fea02046
sd x10, 24(x9)
li x10, 0xaecc43686752bb26
sd x10, 32(x9)
li x10, 0x75a8903ae415bd83
sd x10, 40(x9)
li x10, 0x99bc5ca758c51f0d
sd x10, 48(x9)
li x10, 0xf608d0e40961aaaa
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
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x17, x15
fcvt.s.lu f13, x14, rne
csrrs x17, fflags, x0
c.and x15, x15
fsgnjx.s f19, f18, f18
csrrs x13, fflags, x0
fadd.d f20, f13, f17, rne
csrrs x17, fflags, x0
li x13, -3124982160888934466
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, time, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 25
fleq.s x14, f19, f16
csrrs x17, fflags, x0
srai x18, x15, 1
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 15(x10)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x16, x13, x19
fence.i
c.srai x14, 49
mulhsu x19, x14, x18
divu x20, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x15
fence.i
fclass.s x19, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 0(x12)
csrrwi x14, frm, 14
c.subw x15, x14
csrrwi x17, time, 24
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x18, x15, x16
fltq.d x20, f15, f17
csrrs x18, fflags, x0
c.lui x18, 0x12
fence.i
fmul.s f15, f19, f13, dyn
csrrs x17, fflags, x0
xori x15, x18, -1822
sra x19, x15, x15
fltq.s x13, f17, f15
csrrs x17, fflags, x0
c.addi x16, -28
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
fcvt.s.w f18, x15, rup
csrrs x13, fflags, x0
li x10, 2415919037
c.sd x15, 16(x10)
fcvt.s.lu f17, x17, dyn
csrrs x18, fflags, x0
c.subw x13, x14
divuw x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x15, f17, f17
csrrs x18, fflags, x0
fnmadd.s f14, f15, f16, f14, rtz
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x19, fflags, x0
fcvt.d.lu f19, x16, dyn
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x13, x20, 50
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f15, f15, f18, f19, dyn
csrrs x18, fflags, x0
fmin.s f18, f13, f18
csrrs x14, fflags, x0
fence.i
csrrci x13, frm, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x17, x18
divuw x15, x17, x17
slti x17, x20, -92
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x18
fcvt.d.wu f20, x18
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x13
fence.tso
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 11(x9)
csrrs x15, fflags, x0
fminm.s f19, f20, f14
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fleq.d x14, f16, f18
csrrs x17, fflags, x0
fcvt.w.d x13, f16, rmm
csrrs x14, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 23
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x19, fflags, x0
remuw x15, x18, x13
fadd.d f20, f15, f14, dyn
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 0
fnmadd.d f15, f17, f19, f20, rdn
csrrs x19, fflags, x0
fcvt.d.l f18, x15, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x13, x20, x13
remu x14, x17, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 18
fence.i
froundnx.d f20, f17, rne
csrrs x17, fflags, x0
fmv.d.x f13, x13
csrrs x18, fflags, x0
c.slli x18, 23
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 20
fmul.s f13, f17, f16, rup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -1151
ori x20, x13, -1161
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x19, 59
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x17, -2040
fmax.s f15, f15, f13
csrrs x14, fflags, x0
fence.i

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