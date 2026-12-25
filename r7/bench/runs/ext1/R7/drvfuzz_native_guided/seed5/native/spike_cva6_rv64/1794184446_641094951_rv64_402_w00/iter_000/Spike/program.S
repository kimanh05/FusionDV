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
li x13, 0x5268a1fdb6d7797a
li x14, 0x3b918fa87bd685c8
li x15, 0x2050ca1328bb9680
li x16, 0xb6e5deeadbeff63f
li x17, 0x70ded5cc0b45c4bb
li x18, 0x46fc9fc18767ef7d
li x19, 0x960da897a88fb248
li x20, 0x6e7d5710fd4f467
li x8, 0x26348b49ee6aa484
fmv.d.x f13, x8
li x8, 0x4bbc465e914ff710
fmv.d.x f14, x8
li x8, 0xa90642f7deab2300
fmv.d.x f15, x8
li x8, 0xb2bce2e89d8a4525
fmv.d.x f16, x8
li x8, 0x2d7cdd820b8ecd79
fmv.d.x f17, x8
li x8, 0xba2576ba162ab6f7
fmv.d.x f18, x8
li x8, 0x5794795eb19c1fd0
fmv.d.x f19, x8
li x8, 0x28134ed8a0535158
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x23ec0f59ac9802ff
sd x10, 0(x9)
li x10, 0xd9f94696b0c6daf7
sd x10, 8(x9)
li x10, 0x773aa076610ae541
sd x10, 16(x9)
li x10, 0x30a4086ab48ec063
sd x10, 24(x9)
li x10, 0xe5730f3b2c0d9d94
sd x10, 32(x9)
li x10, 0xa3029a8477006787
sd x10, 40(x9)
li x10, 0x556d7695071bdbd5
sd x10, 48(x9)
li x10, 0x6bd0cf5db725de3e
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
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x17, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x15, x19, x19
li x19, 30
csrrc x19, fflags, x19
c.and x13, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
div x20, x13, x19
divw x14, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x17, f15
csrrs x15, fflags, x0
srli x18, x16, 62
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x15, fflags, x0
remuw x15, x20, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5879551652699833937 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8432404731948232953 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f18, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x15, 454656
fmaxm.d f19, f19, f17
csrrs x17, fflags, x0
fcvt.l.d x15, f14, rup
csrrs x17, fflags, x0
c.li x17, -9
fmul.s f15, f16, f16, dyn
csrrs x17, fflags, x0
fmsub.d f14, f14, f14, f16, dyn
csrrs x20, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, 9
srai x13, x13, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x16, 14
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 11(x8)
fnmadd.s f20, f17, f18, f18, dyn
csrrs x20, fflags, x0
fence.i
li x10, 2415919065
sw x15, 10(x10)
fence.i
fleq.s x20, f18, f13
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 18
fnmadd.d f16, f18, f13, f14, rne
csrrs x18, fflags, x0
fltq.d x19, f15, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f13, x20
csrrs x14, fflags, x0
fsub.s f18, f19, f16, rdn
csrrs x20, fflags, x0
mulw x17, x18, x20
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x16, 0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x16, -488
fence.i
fence.i
fsgnjx.d f18, f14, f15
csrrs x17, fflags, x0
li x17, 17
csrrc x19, fflags, x17
srai x20, x16, 37
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x19
fmaxm.s f14, f17, f14
csrrs x17, fflags, x0
li x11, 2415919055
sw x19, 13(x11)
fmul.d f19, f20, f13, rup
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x16, x14, 48
remu x14, x17, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x14, 24
fence.i
fleq.d x13, f17, f17
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
fsgnj.s f13, f16, f19
csrrs x20, fflags, x0
c.ebreak
li x2, 2415919059
c.lwsp x17, 0(sp)
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x15
li x9, 2415919046
lwu x14, 12(x9)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 16(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x18, 1019
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x18, x13, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3784089980 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2726674091 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x18, x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x16
fnmadd.s f15, f18, f16, f17, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f15, f20, f13, f18, rup
csrrs x13, fflags, x0
fmax.d f20, f20, f20
csrrs x19, fflags, x0
c.nop
fle.s x13, f17, f17
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
fence.i
fmv.d.x f16, x15
csrrs x14, fflags, x0
c.subw x15, x15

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