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
li x13, 0x7be6b6e8b73e3853
li x14, 0x1cce72c8658b0f7a
li x15, 0x4d6a46a35ee181d5
li x16, 0xf05dd6c4316f1115
li x17, 0xd2e84d137b70b442
li x18, 0x2606abbb9e457f7
li x19, 0xa4814a16f5d6c2e0
li x20, 0x95dc8463e0771e67
li x8, 0xe17b2de9ee7a57ff
fmv.d.x f13, x8
li x8, 0x79c464967366b6a3
fmv.d.x f14, x8
li x8, 0xf773d0777421a0d1
fmv.d.x f15, x8
li x8, 0x6e2ebb73ac209376
fmv.d.x f16, x8
li x8, 0x72e1f49119f000d5
fmv.d.x f17, x8
li x8, 0xf7ef67f8b61df1e5
fmv.d.x f18, x8
li x8, 0x70d18ea414312baf
fmv.d.x f19, x8
li x8, 0x2257a02c1691c72f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf283c8ab7b1450f2
sd x10, 0(x9)
li x10, 0xedcc4dd9a8367dc9
sd x10, 8(x9)
li x10, 0xc850a8bab79fe8e9
sd x10, 16(x9)
li x10, 0x41399424b2e8cf84
sd x10, 24(x9)
li x10, 0x38a10fca74fd651b
sd x10, 32(x9)
li x10, 0xeb01962c79a96b1f
sd x10, 40(x9)
li x10, 0x4242d0136cd2af72
sd x10, 48(x9)
li x10, 0xe89c50da829ba37c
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
mulw x16, x13, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x19, x13
c.li x13, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.s f19, f19, f15
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 11
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, dyn
csrrs x18, fflags, x0
li x11, 2415919058
c.lw x13, 4(x11)
c.xor x14, x13
fence.i
fltq.s x17, f15, f16
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x17, f15
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, dyn
csrrs x20, fflags, x0
fcvt.s.w f16, x19, rmm
csrrs x19, fflags, x0
fltq.d x17, f17, f14
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x20, f14
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -1511
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1441
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
fence.i
fmul.s f20, f16, f16, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x13
fminm.d f13, f17, f16
csrrs x19, fflags, x0
fence.i
fli.s f17, 0.875
csrrs x17, fflags, x0
fmin.d f16, f15, f14
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x13, x13, 14
fmax.s f14, f19, f16
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x10)
fence.i
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x18, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x16, x20
fcvtmod.w.d x18, f14, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
fence.i
div x20, x16, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 17
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x18
sra x15, x13, x14
feq.d x18, f16, f15
csrrs x20, fflags, x0
csrrwi x16, mtval, 22
li x14, 337878351703201744
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x14, dpc, x14
fence.i
fsgnjx.d f16, f19, f18
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
or x20, x19, x14
divu x14, x20, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x15, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x13, f16, rmm
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x13
mulw x14, x20, x17
divu x14, x15, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.wu f14, x17
csrrs x19, fflags, x0
sll x19, x20, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 13(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f17, f13
csrrs x18, fflags, x0
divw x18, x20, x19
fcvt.wu.s x19, f20, rup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x14, fflags, x0
fence.i
fmv.x.w x19, f18
csrrs x19, fflags, x0
fmv.x.w x18, f14
csrrs x13, fflags, x0
fclass.s x18, f20
csrrs x16, fflags, x0
fadd.s f15, f19, f16, dyn
csrrs x17, fflags, x0
fnmadd.s f13, f19, f20, f14, rne
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
or x19, x15, x13
li x2, 2415919053
c.sdsp x17, 8(sp)
csrrci x16, dscratch0, 19
divu x16, x19, x20
remw x20, x18, x19
slliw x14, x16, 23
li x14, 62
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, fcsr, x14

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