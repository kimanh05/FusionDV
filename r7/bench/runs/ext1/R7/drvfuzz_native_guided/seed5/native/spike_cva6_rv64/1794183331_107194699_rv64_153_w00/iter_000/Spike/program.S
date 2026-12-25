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
li x13, 0x7b4780de6e0eb60a
li x14, 0x422b6cf69a0cba7e
li x15, 0x66af1de4608792ad
li x16, 0x2952a1b4faef565d
li x17, 0x891ea94124c0dba7
li x18, 0xa9728d4378d6694a
li x19, 0xc81f96668a5b352a
li x20, 0x71f0b0fc5164857f
li x8, 0x7324c7fbc559e117
fmv.d.x f13, x8
li x8, 0xbe8681340024868d
fmv.d.x f14, x8
li x8, 0xa2aac848116886d6
fmv.d.x f15, x8
li x8, 0xf1753e597f3f7af7
fmv.d.x f16, x8
li x8, 0x6c5d35e3cef4d2f3
fmv.d.x f17, x8
li x8, 0xfb6c4b57acd7492c
fmv.d.x f18, x8
li x8, 0xf883b1a2fceeb2ef
fmv.d.x f19, x8
li x8, 0x5acd7c78c99210d7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd53e4cc6d9f698c3
sd x10, 0(x9)
li x10, 0x7a2cb0c84911df9f
sd x10, 8(x9)
li x10, 0x3cc1ad6a90ddbc6f
sd x10, 16(x9)
li x10, 0x56e01d99bf09b275
sd x10, 24(x9)
li x10, 0xfac5cabc5e346b02
sd x10, 32(x9)
li x10, 0x79973bd3a80a9836
sd x10, 40(x9)
li x10, 0x98b20606e4b2f9b6
sd x10, 48(x9)
li x10, 0x7ca8cc92678866b8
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
fence.i
fmaxm.s f15, f20, f14
csrrs x17, fflags, x0
fence.i
mulhu x19, x15, x20
remuw x13, x20, x18
fence.i
c.srli x13, 38
and x14, x14, x20
fleq.s x15, f13, f19
csrrs x15, fflags, x0
c.li x20, 9
li x8, 2415919067
lh x17, 8(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
add x14, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f18, f20, f13
csrrs x20, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x18, x18, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rmm
csrrs x18, fflags, x0
fnmsub.d f16, f17, f17, f16, rne
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
and x16, x16, x18
flt.s x18, f20, f15
csrrs x14, fflags, x0
feq.s x16, f13, f13
csrrs x16, fflags, x0
fleq.s x14, f16, f19
csrrs x19, fflags, x0
fleq.d x16, f19, f18
csrrs x18, fflags, x0
li x12, 2415919070
c.sw x13, 8(x12)
fence.i
fadd.d f13, f20, f20, dyn
csrrs x17, fflags, x0
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
fence.i
addw x14, x15, x20
li x10, 2415919071
c.lw x15, 8(x10)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x8)
fcvt.s.d f18, f13, rup
csrrs x20, fflags, x0
addw x15, x20, x17
li x2, 2415919053
c.swsp x20, 16(sp)
li x12, 2415919054
fsw f13, 16(x12)
csrrs x19, fflags, x0
remuw x18, x18, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 15(x9)
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x8)
fminm.d f13, f17, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f19, f20, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
remw x13, x13, x18
c.li x13, -9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2888046663307582127 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3962999858154405314 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 3(x9)
fsqrt.d f13, f19, rne
csrrs x19, fflags, x0
c.or x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x18, fflags, x0
c.add x17, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f19, f16, f20
csrrs x13, fflags, x0
fence.i
fsqrt.d f16, f13, rdn
csrrs x13, fflags, x0
fnmadd.s f20, f20, f13, f13, rmm
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x17, x13
c.andi x14, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
andi x15, x19, 569
fcvt.s.d f15, f18, rtz
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
fmax.d f18, f18, f17
csrrs x18, fflags, x0
rem x17, x15, x15
fle.d x14, f17, f14
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x13
divw x13, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
addi x19, x18, 1548
div x18, x15, x15
add x20, x16, x14
fence.i
fadd.s f13, f18, f16, dyn
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x2, 2415919049
c.lwsp x15, 12(sp)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7126273451753810463 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2302278024084287824 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x19, x14
fltq.s x14, f13, f13
csrrs x15, fflags, x0
fsub.s f13, f13, f13, rne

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