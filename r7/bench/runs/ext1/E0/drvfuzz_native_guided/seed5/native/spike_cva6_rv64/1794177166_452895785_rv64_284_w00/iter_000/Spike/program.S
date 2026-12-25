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
li x13, 0x587756c3788929e0
li x14, 0xdbb7138e48e2eab5
li x15, 0x428a2c13aba4dda3
li x16, 0xfcafab8509e81f69
li x17, 0xa0d8526312082a45
li x18, 0xd3cc5242115256a
li x19, 0xb2ec2580f81787ba
li x20, 0xa164323c97460725
li x8, 0x75a7a004f0dcdc4c
fmv.d.x f13, x8
li x8, 0xf07e7f6f9865842e
fmv.d.x f14, x8
li x8, 0x830a7111ec73a80f
fmv.d.x f15, x8
li x8, 0xcdf00b9256996394
fmv.d.x f16, x8
li x8, 0x9253f96446e59b2f
fmv.d.x f17, x8
li x8, 0x5a1843d26beef206
fmv.d.x f18, x8
li x8, 0x48cad2706288a6ff
fmv.d.x f19, x8
li x8, 0x1a96f225c7a51f9e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf90f31aa00de5ee
sd x10, 0(x9)
li x10, 0x1d5bc68dfc01f3cf
sd x10, 8(x9)
li x10, 0xfb719c7b7d05b3ba
sd x10, 16(x9)
li x10, 0x596d6e2545a9756b
sd x10, 24(x9)
li x10, 0x66dc066e5b1a32f3
sd x10, 32(x9)
li x10, 0x620593f53b2f0048
sd x10, 40(x9)
li x10, 0x1a05f1335b3aeb96
sd x10, 48(x9)
li x10, 0x5ad2e683131b84a9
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
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f17, f13, f17
csrrs x17, fflags, x0
fmin.d f15, f14, f14
csrrs x20, fflags, x0
rem x13, x13, x20
c.sub x13, x14
fmv.x.w x15, f15
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x17
li x2, 2415919049
c.swsp x16, 12(sp)
remw x19, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919058
c.sw x14, 8(x11)
fnmadd.d f13, f18, f14, f14, rtz
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x18, x15
fence.i
mulhu x14, x19, x20
fcvtmod.w.d x13, f13, rtz
csrrs x20, fflags, x0
sllw x19, x20, x15
fround.s f18, f19, rne
csrrs x15, fflags, x0
li x11, 2415919044
sb x13, 11(x11)
c.lui x19, 0xffff6
fence.i
li x8, 2415919033
flw f15, 14(x8)
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 8(x8)
fence.i
csrrwi x16, cycle, 21
srl x19, x14, x15
fleq.d x20, f13, f20
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 49
fround.s f15, f17, dyn
csrrs x15, fflags, x0
li x12, 2415919071
lh x19, 1(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.addi x14, -25
li x10, 2415919054
lb x19, 13(x10)
fence.i
mulhsu x13, x18, x18
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rtz
csrrs x20, fflags, x0
fcvt.lu.s x13, f16, rdn
csrrs x15, fflags, x0
li x11, 2415919061
c.sd x13, 0(x11)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x13, 0xfffe4
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x19
mulhu x15, x13, x19
fsgnj.d f19, f13, f13
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
srl x19, x18, x18
fence ir, rw
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 8(x11)
csrrci x15, fflags, 11
li x11, 2415919060
c.lw x13, 12(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x19, x13, 63
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 594195455 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3432649692 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fsgnj.s f18, f16, f16
csrrs x17, fflags, x0
fle.s x17, f13, f14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 327111042795899848 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2921827954679732062 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence io, rw
fcvt.l.d x17, f16, dyn
csrrs x18, fflags, x0
fminm.d f19, f19, f19
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x17
csrrci x18, dscratch0, 4
fsgnjx.d f16, f19, f13
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x19
li x17, 0
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, frm, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -6
rem x14, x20, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x14, 30
fcvt.wu.s x14, f20, rmm
csrrs x18, fflags, x0
csrrwi x14, dscratch1, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f14, f20, f17, dyn
csrrs x16, fflags, x0
fle.d x16, f13, f16
csrrs x19, fflags, x0
sltiu x19, x19, 1785
fmv.d.x f15, x17
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
fmsub.s f13, f14, f14, f16, rne
csrrs x14, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, rmm
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, dyn
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x15
fmaxm.s f16, f13, f14
csrrs x15, fflags, x0
fmin.d f16, f15, f18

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