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
li x13, 0x8ae223e87d0d64f9
li x14, 0x1b74b2d6eea0273
li x15, 0xa9925cb75313e945
li x16, 0x5849f98aea36e327
li x17, 0x85f8034e0927d540
li x18, 0x67f4994eae951277
li x19, 0xe760e04dc3dd5e4e
li x20, 0x50420d8f92f5ab66
li x8, 0x538f2159ab6710a3
fmv.d.x f13, x8
li x8, 0xdf4688b5751e561d
fmv.d.x f14, x8
li x8, 0x49a6c6c217ce89be
fmv.d.x f15, x8
li x8, 0xb8f101df5afb8f8
fmv.d.x f16, x8
li x8, 0xd8b6c41f3f3b304a
fmv.d.x f17, x8
li x8, 0xc895cebb74d18e20
fmv.d.x f18, x8
li x8, 0xafdb7c17139bf6ce
fmv.d.x f19, x8
li x8, 0x812f174b0ebd637c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22534843d0069371
sd x10, 0(x9)
li x10, 0x95fa3317b675107
sd x10, 8(x9)
li x10, 0x44644dffe0b36c3e
sd x10, 16(x9)
li x10, 0xcf181fbecca5f8af
sd x10, 24(x9)
li x10, 0xe848782d1ef34741
sd x10, 32(x9)
li x10, 0x90aa9f7827015430
sd x10, 40(x9)
li x10, 0x3a006e335582f6c9
sd x10, 48(x9)
li x10, 0x653e64836e042b29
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
c.and x13, x14
fminm.s f17, f19, f20
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f17, x14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x17, x17, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence or, o
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x17, f15, f14
csrrs x17, fflags, x0
li x9, 2415919067
c.sw x14, 4(x9)
mulhu x18, x16, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, dyn
csrrs x20, fflags, x0
lui x15, 1040384
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x14, f16, f18
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x14
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 15(x8)
fcvt.s.w f18, x16, rtz
csrrs x15, fflags, x0
fadd.s f17, f18, f20, dyn
csrrs x18, fflags, x0
li x8, 2415919038
fld f13, 8(x8)
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x17
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x14, x14, 47
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x18
fmv.x.w x19, f18
csrrs x16, fflags, x0
fence.i
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 13(x11)
fence.i
fleq.d x13, f15, f14
csrrs x18, fflags, x0
sltiu x17, x13, 614
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x15, x16, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x19, x18, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
fltq.d x15, f18, f15
csrrs x19, fflags, x0
fence.i
csrrsi x17, time, 0
c.xor x13, x13
fltq.s x13, f13, f18
csrrs x14, fflags, x0
addw x18, x20, x13
fli.d f18, 0.5
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x19
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fminm.s f13, f15, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f17, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 12(x11)
li x20, -2320294558896474133
csrrc x16, mtval2, x20
froundnx.d f15, f18, rdn
csrrs x19, fflags, x0
fence.i
c.lui x13, 0xfffe7
c.mv x15, x14
li x19, -545082249765055752
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x17, time, x19
fence i, o
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x14, x13, 56
fmadd.s f20, f14, f16, f15, dyn
csrrs x20, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x16
fcvt.wu.d x19, f18, rup
csrrs x13, fflags, x0
div x20, x18, x17
fcvt.lu.s x13, f15, rdn
csrrs x17, fflags, x0
fleq.d x14, f14, f17
csrrs x18, fflags, x0
ori x20, x19, 1196
mulh x15, x15, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x19, x13, x17
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x16
froundnx.d f17, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919041
c.sdsp x15, 0(sp)
fence.i
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fsgnjn.s f16, f15, f15
csrrs x14, fflags, x0
fmax.d f15, f20, f17
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x18, 485
subw x19, x17, x14
c.ebreak
li x2, 2415919052
c.swsp x20, 0(sp)
li x17, 7880314983049484612
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f18, f16, f20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
fcvt.w.s x18, f20, dyn
csrrs x18, fflags, x0
fcvt.l.d x13, f19, rup
csrrs x14, fflags, x0
fminm.s f15, f20, f17
csrrs x14, fflags, x0
fmax.d f16, f17, f14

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