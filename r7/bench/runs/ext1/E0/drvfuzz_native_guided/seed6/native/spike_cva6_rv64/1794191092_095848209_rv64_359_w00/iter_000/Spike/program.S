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
li x13, 0xa17015a7686ec210
li x14, 0x6ea6707ffc992d28
li x15, 0x68fa9016e3c54819
li x16, 0xdb44d85c22d44389
li x17, 0x3c999b9fd8f93b68
li x18, 0xebf5231bef72c6b3
li x19, 0x684a27ab112ae3d8
li x20, 0xfeee0666c22615b
li x8, 0x1b4428707d6c6618
fmv.d.x f13, x8
li x8, 0x398b169f202888
fmv.d.x f14, x8
li x8, 0xae0ef7a868e1100b
fmv.d.x f15, x8
li x8, 0x403092bfe30a5ae0
fmv.d.x f16, x8
li x8, 0xd440f30fdc528c10
fmv.d.x f17, x8
li x8, 0xa4fa379e9726156b
fmv.d.x f18, x8
li x8, 0x89afaa16832a0b75
fmv.d.x f19, x8
li x8, 0xd48499c1c7530a75
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b7a6382b47cbfb5
sd x10, 0(x9)
li x10, 0xb68b3c1186a182e3
sd x10, 8(x9)
li x10, 0x61136b38cd8e6d64
sd x10, 16(x9)
li x10, 0x5d15e0282ac93b11
sd x10, 24(x9)
li x10, 0x95a3c6e504b010c5
sd x10, 32(x9)
li x10, 0x1867488639d08221
sd x10, 40(x9)
li x10, 0x98796c1826e89497
sd x10, 48(x9)
li x10, 0x85f6d672b0454664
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
fcvt.l.s x18, f14, rne
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x13, x20
li x13, 1141093016
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x13
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 25
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x18
flt.s x20, f13, f20
csrrs x15, fflags, x0
fence.i
fence.i
fleq.d x17, f19, f16
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
fleq.d x14, f18, f17
csrrs x14, fflags, x0
li x11, 2415919045
lw x15, 11(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x20
fsgnj.d f13, f20, f16
csrrs x19, fflags, x0
srliw x19, x20, 12
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4477599814639394549 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4522668876198384575 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x16, 5
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x14, -1565
c.mv x19, x14
fmaxm.d f20, f15, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
fsgnjx.d f13, f15, f18
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
fleq.d x18, f14, f16
csrrs x20, fflags, x0
and x18, x16, x14
fadd.s f15, f19, f20, rup
csrrs x18, fflags, x0
fence.i
fence.i
fmaxm.s f16, f20, f13
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 848123681 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 254662072 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x13, x20, x17
c.ebreak
divu x13, x13, x16
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 5(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x20
fcvt.d.w f14, x19
csrrs x17, fflags, x0
li x15, 17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x15
c.li x20, 2
fence.i
csrrwi x15, mtval2, 27
fli.s f20, 4.0
csrrs x20, fflags, x0
sra x17, x15, x15
mulw x16, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
remu x18, x17, x18
c.li x16, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x16, f16, f15
csrrs x17, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 14(x10)
fround.d f16, f13, rne
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x18, x19, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x19, fflags, x0
c.sub x14, x14
li x11, 2415919058
flw f18, 14(x11)
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 11
csrrsi x16, dpc, 5
mul x13, x16, x19
fsub.s f17, f13, f19, dyn
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x16, x13
fsub.d f15, f16, f17, rup
csrrs x19, fflags, x0
fcvt.lu.s x13, f16, rtz
csrrs x14, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 12
fence.i
fsub.s f16, f16, f20, dyn
csrrs x16, fflags, x0
fcvt.s.w f14, x16, rne
csrrs x18, fflags, x0
fleq.s x19, f18, f18
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x14
remw x19, x14, x14
li x2, 2415919062
c.lwsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4802933755519331496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x17, f14, f14
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, 2
fltq.d x16, f18, f19
csrrs x15, fflags, x0
slliw x18, x19, 17
fclass.s x14, f15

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