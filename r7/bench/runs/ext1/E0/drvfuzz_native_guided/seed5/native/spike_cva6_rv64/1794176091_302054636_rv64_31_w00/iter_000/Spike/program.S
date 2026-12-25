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
li x13, 0xe1fe8b9cbb7140de
li x14, 0xa2bd939e28807c93
li x15, 0xfa6fdd4102afbf41
li x16, 0x8a7d9a4dba4b76a8
li x17, 0x19d7d5afc40181e5
li x18, 0x7239b02f3aa28c98
li x19, 0x53607b83845705d8
li x20, 0x4d9bf02d8a65ba
li x8, 0x2024b4d7c4a474f
fmv.d.x f13, x8
li x8, 0x76226b921e5f659c
fmv.d.x f14, x8
li x8, 0x35cfd145c9faffc7
fmv.d.x f15, x8
li x8, 0x404e41a3a99cb24f
fmv.d.x f16, x8
li x8, 0x8cdff2e9529f7a5c
fmv.d.x f17, x8
li x8, 0xb19f1a668e169a5a
fmv.d.x f18, x8
li x8, 0x2d5d3aa75951bd80
fmv.d.x f19, x8
li x8, 0xdb67200ce31e5851
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x28f7e93025c9b1f1
sd x10, 0(x9)
li x10, 0x7c64da1ac038b0c7
sd x10, 8(x9)
li x10, 0xe9519db55f73ac6d
sd x10, 16(x9)
li x10, 0xf3dc5ccdeb1ebfa0
sd x10, 24(x9)
li x10, 0xbafb0c5b67c104e9
sd x10, 32(x9)
li x10, 0xef2be577980ffdb7
sd x10, 40(x9)
li x10, 0x72020f94399fd3d9
sd x10, 48(x9)
li x10, 0x9f66844cd82c942b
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
srlw x18, x13, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x13, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fltq.s x16, f19, f17
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x13
fmadd.d f20, f15, f13, f15, dyn
csrrs x20, fflags, x0
fltq.s x17, f14, f16
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 8(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
c.slli x19, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x15, x15, x16
fence.i
divw x13, x15, x15
flt.s x19, f18, f18
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x20, x19, x20
fcvt.d.wu f18, x20
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x18
fnmsub.s f19, f16, f14, f13, dyn
csrrs x18, fflags, x0
fence.i
fadd.s f16, f18, f14, rmm
csrrs x13, fflags, x0
fli.d f18, 0.875
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 14(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x15, x13, -1469
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x9)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 42
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.s x20, f17, rdn
csrrs x18, fflags, x0
li x12, 2415919057
sd x18, 7(x12)
fmsub.s f14, f18, f20, f20, rtz
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 15(x8)
csrrs x15, fflags, x0
fsgnj.d f20, f17, f13
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x17, x13, -1187
fence.i
xori x16, x20, 1088
rem x20, x18, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
flt.d x17, f18, f13
csrrs x14, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 4(x12)
fltq.d x13, f19, f18
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x19
remuw x15, x17, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x16
fnmadd.d f18, f13, f16, f14, rmm
csrrs x14, fflags, x0
fltq.d x20, f15, f19
csrrs x13, fflags, x0
fmv.x.w x13, f17
csrrs x18, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x15, x18, x13
fnmsub.d f13, f17, f18, f15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f18, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fcvt.s.d f20, f15, dyn
csrrs x19, fflags, x0
sltiu x13, x17, 206
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
fence.i
fclass.s x14, f13
csrrs x13, fflags, x0
fround.d f17, f15, dyn
csrrs x20, fflags, x0
divu x15, x14, x19
sra x18, x17, x18
fence.i
fence.i
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x12)
li x8, 2415919045
flw f15, 1(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f20, f17, f13
csrrs x16, fflags, x0
c.or x14, x13
fmax.s f13, f14, f15
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fmul.s f19, f20, f20, dyn
csrrs x17, fflags, x0
fmaxm.d f18, f20, f15
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x16
li x8, 2415919060
lhu x18, 7(x8)
mulhsu x16, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f13, 3.0
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x15, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
c.srli x13, 63
fclass.s x15, f20
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 31
fence.i
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x20, x20, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup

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