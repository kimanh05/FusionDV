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
li x13, 0x519301a0528faa23
li x14, 0xb02ff20c0d0b81de
li x15, 0xe5b3cf15ddb74aed
li x16, 0x79620c1b84ab80ac
li x17, 0x75dd78cefc009798
li x18, 0x3a5ad5687cf804f2
li x19, 0x67e0a85bc2ecb5e1
li x20, 0x698fbd128694c645
li x8, 0x2ac7f0e59f3a6269
fmv.d.x f13, x8
li x8, 0xa3ce2b6a90e8de6e
fmv.d.x f14, x8
li x8, 0x1d5aaaa7a92f5658
fmv.d.x f15, x8
li x8, 0x6cb0c7367d6796ae
fmv.d.x f16, x8
li x8, 0x80eeabfe204b4f58
fmv.d.x f17, x8
li x8, 0x9c440773ed5facf
fmv.d.x f18, x8
li x8, 0xb01dda9adce347f9
fmv.d.x f19, x8
li x8, 0x6adb26284db9e881
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a83b48328527568
sd x10, 0(x9)
li x10, 0x96afd58ef161909f
sd x10, 8(x9)
li x10, 0x8f5ebbf18455e509
sd x10, 16(x9)
li x10, 0xa73573acbf9600cb
sd x10, 24(x9)
li x10, 0x3f82c82ca68a2d08
sd x10, 32(x9)
li x10, 0xd00dd3751abf93bf
sd x10, 40(x9)
li x10, 0xc5eb24173dac11b3
sd x10, 48(x9)
li x10, 0x8b34e9090043ef4e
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
li x2, 2415919068
c.lwsp x18, 12(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f20, f19, f14
csrrs x18, fflags, x0
fence.i
li x2, 2415919054
c.lwsp x13, 4(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x17, x14, x14
fence iow, or
sltiu x20, x17, 1415
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x14, x13, x19
fence.i
li x19, 191631455269453077
csrrs x17, mscratch, x19
c.mv x15, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, dyn
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x18
fmsub.d f15, f18, f18, f18, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x18, -19
li x11, 2415919042
sd x18, 13(x11)
fmv.x.w x18, f18
csrrs x20, fflags, x0
fcvt.lu.s x13, f16, dyn
csrrs x17, fflags, x0
fleq.s x16, f16, f20
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x15, fflags, x0
fsub.d f13, f20, f13, rne
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x18
fmin.s f14, f14, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x14, x14, x16
c.addi16sp sp, 16
fmul.d f19, f18, f16, dyn
csrrs x16, fflags, x0
c.andi x14, -30
fnmadd.s f18, f17, f17, f15, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
or x19, x18, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x16, x13, 1742
fence.i
div x13, x19, x20
c.andi x13, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x15, x16, x13
remu x19, x16, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x16, -883
fsub.s f14, f13, f19, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x15, f18, f17
csrrs x13, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x19
fleq.s x20, f14, f15
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x18, x13
xor x19, x18, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 4(x12)
csrrs x17, fflags, x0
csrrwi x13, dscratch1, 8
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence.i
li x10, 2415919051
lbu x13, 10(x10)
srli x16, x16, 37
sll x15, x13, x13
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x19, -15
li x14, 112
csrrw x13, fcsr, x14
fcvt.s.l f18, x18, dyn
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x15, x20, x19
fleq.s x13, f13, f13
csrrs x19, fflags, x0
froundnx.d f19, f16, rup
csrrs x13, fflags, x0
fcvt.l.d x17, f19, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x15, x15
fcvt.l.s x19, f14, rmm
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fence.i
flt.s x19, f15, f19
csrrs x18, fflags, x0
fclass.d x15, f18
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 27
fence.i
li x8, 2415919062
ld x20, 3(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x16, x13
fmax.d f13, f14, f14
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x15, x13
li x9, 2415919049
c.sd x13, 8(x9)
fence.i
li x10, 2415919045
fsd f15, 3(x10)
csrrs x13, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsqrt.s f20, f17, rdn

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