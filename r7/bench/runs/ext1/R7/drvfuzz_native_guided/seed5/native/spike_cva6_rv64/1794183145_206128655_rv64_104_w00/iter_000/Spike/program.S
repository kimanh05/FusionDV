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
li x13, 0x6103d2dee73fe624
li x14, 0x6f34460404dc1cb1
li x15, 0x8ed71814b6141833
li x16, 0x38a1443ad0b85b64
li x17, 0xe4d68cd5bab590df
li x18, 0x66079f22e851eb16
li x19, 0xa66de64ab29109f4
li x20, 0x8acb9952fe7d656c
li x8, 0x6f87e53290d83aa4
fmv.d.x f13, x8
li x8, 0xb300d98714023bf2
fmv.d.x f14, x8
li x8, 0x4cdc1ef431e0065c
fmv.d.x f15, x8
li x8, 0xa82c04360061d1dd
fmv.d.x f16, x8
li x8, 0xf068cec66499e176
fmv.d.x f17, x8
li x8, 0x879a51973d92c4e9
fmv.d.x f18, x8
li x8, 0x7b8307bb01ab7cdc
fmv.d.x f19, x8
li x8, 0x9672fa92317e8614
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x629f38195ab0398d
sd x10, 0(x9)
li x10, 0xdb3ce8646f42e435
sd x10, 8(x9)
li x10, 0x5ef81885ee997a97
sd x10, 16(x9)
li x10, 0x111d8335c16cfae
sd x10, 24(x9)
li x10, 0xa93bdc7c4ea29926
sd x10, 32(x9)
li x10, 0x6880705be7c67558
sd x10, 40(x9)
li x10, 0x55cee2bebc9f8f6
sd x10, 48(x9)
li x10, 0x9246a844ef6a5a54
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
fminm.s f19, f14, f14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f20, f18, f14, dyn
csrrs x13, fflags, x0
fcvt.w.d x18, f18, rne
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 792460702 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3066177657 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f20, f20
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x14, fflags, x0
fence.i
c.and x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
c.lui x13, 0x1c
sub x13, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x13, x13, x15
mul x19, x20, x19
fence.i
li x12, 2415919036
c.lw x14, 0(x12)
c.nop
fsgnjx.d f14, f14, f19
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x19
fmaxm.s f19, f18, f19
csrrs x15, fflags, x0
fdiv.d f18, f16, f16, rmm
csrrs x18, fflags, x0
fence.i
li x2, 2415919046
c.ldsp x14, 0(sp)
remuw x18, x13, x20
slt x18, x18, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x18, x14
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rdn
csrrs x20, fflags, x0
div x15, x18, x17
froundnx.d f13, f18, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 16(x11)
csrrs x19, fflags, x0
fence.i
or x18, x19, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x16, x13
flt.d x13, f16, f17
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x20, x16
fence.i
fltq.s x15, f17, f14
csrrs x14, fflags, x0
c.li x13, -10
li x8, 2415919035
lhu x15, 11(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
fcvt.s.wu f17, x17, dyn
csrrs x18, fflags, x0
sra x16, x15, x18
fcvt.wu.s x15, f16, rmm
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1801
fence.tso
sltiu x15, x18, 805
li x17, -8401567095421185278
csrrw x14, dscratch0, x17
fli.s f17, 0.375
csrrs x14, fflags, x0
fsgnj.d f14, f16, f14
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x15, x15, x19
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f16, 0.5
csrrs x15, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x13, 628
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x13, x16
fli.d f18, 0.625
csrrs x20, fflags, x0
c.add x20, x18
fence ow, io
mulh x17, x16, x13
c.srli x14, 22
csrrwi x14, mtval2, 19
sll x14, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x18, fflags, x0
li x8, 2415919049
c.lw x15, 16(x8)
fle.d x16, f18, f16
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x18, 0
fmv.x.w x19, f17
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x19, x14, x13
fmin.s f20, f16, f19
csrrs x15, fflags, x0
lui x17, 655360
li x2, 2415919049
c.swsp x16, 8(sp)
fmul.s f13, f20, f15, rtz
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x17
fcvt.s.d f19, f13, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.w.s x13, f18, rtz
csrrs x20, fflags, x0
fcvt.s.w f16, x15, rtz
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
fadd.d f15, f18, f13, rtz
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