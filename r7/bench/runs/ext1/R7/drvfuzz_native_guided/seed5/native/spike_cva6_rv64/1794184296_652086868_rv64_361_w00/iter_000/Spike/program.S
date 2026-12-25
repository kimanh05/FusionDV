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
li x13, 0x8eceb86e81abca5d
li x14, 0xaa9c9085c03e5725
li x15, 0x9bd4525cee7d6c52
li x16, 0x32a9f9f451d0a32a
li x17, 0x104bdbcbaa72a20e
li x18, 0x38526c0f905d2134
li x19, 0x76c03c3dcf0a944f
li x20, 0x8b0a614d4ac9080f
li x8, 0x9640a160d9fa2c53
fmv.d.x f13, x8
li x8, 0x69256971988edf41
fmv.d.x f14, x8
li x8, 0x37bd8cd25e6e190e
fmv.d.x f15, x8
li x8, 0xd9ada4f97c19c860
fmv.d.x f16, x8
li x8, 0x952e26a65215743d
fmv.d.x f17, x8
li x8, 0xf40f537a1fe5289d
fmv.d.x f18, x8
li x8, 0x558b401bddbe6f77
fmv.d.x f19, x8
li x8, 0xefb03d602a08f47a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb9f481ae40bf44cf
sd x10, 0(x9)
li x10, 0x33bddd9ef9883ff7
sd x10, 8(x9)
li x10, 0x7eede8c9f591a02a
sd x10, 16(x9)
li x10, 0x47e17692788b3b4
sd x10, 24(x9)
li x10, 0xe100ef9d65e33216
sd x10, 32(x9)
li x10, 0x7c934b83b99cdfc1
sd x10, 40(x9)
li x10, 0xc7d4b4bab75a299c
sd x10, 48(x9)
li x10, 0x8c081528504bac19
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
remuw x19, x15, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1877681904 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3962782693 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrci x13, dscratch0, 24
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 11(x10)
csrrs x18, fflags, x0
mulh x18, x18, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x14, fflags, x0
fence i, ow
sraw x15, x20, x17
fsgnjn.d f14, f13, f17
csrrs x17, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x13, f14, f15
csrrs x17, fflags, x0
and x17, x16, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x20
divu x14, x16, x19
fmadd.d f16, f13, f17, f13, dyn
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 582521562 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1834920178 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.d x19, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmax.s f18, f14, f14
csrrs x14, fflags, x0
lui x17, 339968
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x18, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x17, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x13
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x20
fmadd.d f16, f15, f15, f19, rup
csrrs x13, fflags, x0
slti x19, x17, 1628
mulw x14, x15, x16
divu x13, x14, x19
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x16
fence.i
fmax.d f17, f17, f20
csrrs x14, fflags, x0
fli.d f15, 8.0
csrrs x18, fflags, x0
flt.s x19, f13, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919048
fsd f16, 8(x8)
csrrs x15, fflags, x0
fmv.w.x f18, x14
csrrs x15, fflags, x0
c.subw x14, x13
fcvt.lu.s x15, f15, rmm
csrrs x19, fflags, x0
sltu x20, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919059
sd x20, 14(x12)
c.mv x14, x13
csrrsi x13, mtval, 18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
fclass.d x19, f19
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
csrrwi x20, dscratch1, 1
c.lui x14, 0xfffea
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rdn
csrrs x15, fflags, x0
fmax.d f15, f16, f18
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x19, x14
c.add x13, x15
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919037
c.swsp x20, 4(sp)
fleq.d x20, f13, f19
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.sub x13, x15
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
slti x14, x14, 692
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 12(x12)
fadd.d f17, f13, f14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f16 # Post data-sensitive cleanup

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