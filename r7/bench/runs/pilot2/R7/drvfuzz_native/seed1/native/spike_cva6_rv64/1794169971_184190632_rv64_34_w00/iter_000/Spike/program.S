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
li x13, 0xd9f2ca043efc4c2f
li x14, 0xe445d32ee69385bd
li x15, 0x40132dc6459f5abb
li x16, 0xb04f4cc143f01bc5
li x17, 0x2301c4078234a068
li x18, 0x585dad188a7ac14
li x19, 0x321506cf2af15d17
li x20, 0x489f3d448207416f
li x8, 0xe03806e81db701b6
fmv.d.x f13, x8
li x8, 0xf8f952a744f6a4c8
fmv.d.x f14, x8
li x8, 0x3303efcba683d82d
fmv.d.x f15, x8
li x8, 0x7377b91f7d801c2c
fmv.d.x f16, x8
li x8, 0xe10dc59ab66f5c36
fmv.d.x f17, x8
li x8, 0xc9d99077b6b4abd6
fmv.d.x f18, x8
li x8, 0x522b51e23348a4dc
fmv.d.x f19, x8
li x8, 0x266902ec42161f26
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xacf89dcaec9a94f5
sd x10, 0(x9)
li x10, 0x326c577d5a3bc286
sd x10, 8(x9)
li x10, 0x45a9bd9b6a36fe1f
sd x10, 16(x9)
li x10, 0x8f90c2fe6dd33baf
sd x10, 24(x9)
li x10, 0xd502fe28aa298a87
sd x10, 32(x9)
li x10, 0x2dceb1788d6d6c54
sd x10, 40(x9)
li x10, 0xa7c6990c4fcbfbf5
sd x10, 48(x9)
li x10, 0xbd86ef7b0188fa2e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x13, x14, 937
fdiv.d f17, f17, f20, dyn
csrrs x20, fflags, x0
froundnx.s f18, f13, dyn
csrrs x15, fflags, x0
fminm.d f20, f20, f14
csrrs x19, fflags, x0
divw x16, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x14, f18, dyn
csrrs x20, fflags, x0
c.subw x14, x15
fence.i
fsgnjn.s f16, f20, f20
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x14
c.lui x20, 0xfffef
divw x19, x13, x15
c.addi16sp sp, 16
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 14(x10)
fence.i
fence.i
li x12, 2415919043
fsw f13, 6(x12)
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x17, x16
fmaxm.d f19, f15, f17
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rmm
csrrs x14, fflags, x0
fcvt.wu.d x17, f17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f18, x16, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 5(x8)
fdiv.s f18, f14, f20, rmm
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 3(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x13
fence.i
srl x14, x13, x19
froundnx.s f14, f20, rup
csrrs x19, fflags, x0
fmaxm.d f20, f19, f13
csrrs x14, fflags, x0
li x14, -622264573643306154
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x14
xor x15, x14, x17
fcvt.w.s x13, f15, rne
csrrs x16, fflags, x0
mulhsu x15, x19, x14
fence.i
li x16, -3540477798875946299
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch0, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
xori x20, x13, -506
li x9, 2415919032
lhu x19, 3(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x17
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x15, x17, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rup
csrrs x14, fflags, x0
fnmadd.s f16, f20, f15, f17, rne
csrrs x15, fflags, x0
c.srli x15, 35
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 9(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.s.l f18, x19, dyn
csrrs x17, fflags, x0
fmv.x.w x13, f16
csrrs x17, fflags, x0
fmsub.s f16, f19, f17, f15, rmm
csrrs x16, fflags, x0
fence.i
remu x18, x17, x15
c.lui x18, 0xfffe0
csrrwi x13, dscratch1, 27
lui x15, 380928
li x12, 2415919047
lhu x20, 8(x12)
div x15, x15, x14
mul x16, x18, x17
fcvt.d.l f20, x16, dyn
csrrs x19, fflags, x0
c.and x15, x15
c.li x19, 7
fadd.d f15, f17, f16, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x16, -30
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x19, x20, 27
fmaxm.d f18, f15, f17
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x14
fleq.d x18, f19, f14
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -347
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.w.d x19, f20, rdn
csrrs x14, fflags, x0
c.lui x17, 0xfffff
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
fcvt.s.wu f15, x19, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x15, x13, 35
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 15(x8)
csrrs x14, fflags, x0
lui x16, 983040
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x14, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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