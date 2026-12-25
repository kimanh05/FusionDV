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
li x13, 0x11435eccc020514f
li x14, 0xa8b7348a6724e204
li x15, 0x652280ee6c6a2bf
li x16, 0x3a1f1ee2e7116a59
li x17, 0xd74d37e56f32b729
li x18, 0xd1180a0ceea104b7
li x19, 0x374c711e24160b7b
li x20, 0x7227b71f88f68517
li x8, 0x6f16becd35fec61d
fmv.d.x f13, x8
li x8, 0x6053c17bd0c1e2b6
fmv.d.x f14, x8
li x8, 0xa343cef1f823fb0e
fmv.d.x f15, x8
li x8, 0xb45f7b1290bae69
fmv.d.x f16, x8
li x8, 0x8e0afe183e54af3f
fmv.d.x f17, x8
li x8, 0x3b7b85c861bee8f
fmv.d.x f18, x8
li x8, 0xe57815f0192a9854
fmv.d.x f19, x8
li x8, 0x7ff22e6bf5d65611
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4082ad03b61011cd
sd x10, 0(x9)
li x10, 0xc094534763b07d51
sd x10, 8(x9)
li x10, 0xb18f86317513453f
sd x10, 16(x9)
li x10, 0x4a8255f4980ac73
sd x10, 24(x9)
li x10, 0xf51f644250c2b3fd
sd x10, 32(x9)
li x10, 0x7ac9d803b1e1b114
sd x10, 40(x9)
li x10, 0x2c44ffad6799d06
sd x10, 48(x9)
li x10, 0x8ceb0d7dbf93829e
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.sub x14, x14
li x11, 2415919061
sh x20, 11(x11)
fadd.s f14, f14, f15, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x15, f15, rdn
csrrs x20, fflags, x0
remuw x16, x13, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x17, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x17
c.srai x14, 42
remw x15, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 845339353 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1080607699 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x9, 2415919043
lb x14, 10(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x19
fmv.d.x f18, x17
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
fdiv.d f14, f15, f14, dyn
csrrs x18, fflags, x0
fence.i
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rtz
csrrs x20, fflags, x0
li x9, 2415919042
c.sd x14, 8(x9)
fcvt.s.lu f16, x15, rtz
csrrs x15, fflags, x0
remu x20, x15, x15
fence.i
fleq.d x19, f16, f16
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x13, x14
fence.i
li x2, 2415919060
c.ldsp x17, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x19
remu x19, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1353208564 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 972176865 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0xffff5
fnmsub.s f18, f16, f18, f20, rup
csrrs x18, fflags, x0
mul x16, x19, x17
fltq.s x15, f14, f20
csrrs x13, fflags, x0
fadd.s f13, f17, f17, dyn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rtz
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 5(x11)
csrrs x13, fflags, x0
fsub.d f20, f18, f19, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fadd.d f17, f14, f17, dyn
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x20, x19, 62
slti x19, x19, 523
li x17, -6893179892605556142
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x17
li x8, 2415919052
c.ld x15, 8(x8)
fence.i
fle.d x16, f13, f13
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5381485697705042266 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4599688198805932766 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 3
fli.s f14, 1.75
csrrs x13, fflags, x0
fleq.s x20, f17, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x16, f15, f13
csrrs x19, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 7(x8)
csrrs x18, fflags, x0
fround.s f15, f13, rne
csrrs x18, fflags, x0
sraw x19, x19, x15
fence.i
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x18
fence.i
fmv.d.x f18, x16
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -24
li x8, 2415919036
lb x19, 4(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x17
fence.i
fsqrt.d f17, f20, rup
csrrs x20, fflags, x0
li x10, 2415919065
lhu x16, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9
csrrs x13, fflags, x20
andi x13, x13, -1537
fence.i
fence.i
fli.d f19, 0x1.0p-3
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x14, 528384
or x14, x20, x19
c.subw x14, x15
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x15, x17
li x8, 2415919046
c.ld x15, 0(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup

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