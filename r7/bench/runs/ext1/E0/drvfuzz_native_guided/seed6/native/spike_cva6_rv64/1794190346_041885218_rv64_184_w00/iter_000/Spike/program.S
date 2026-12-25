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
li x13, 0x8df67bdf1fb06e2
li x14, 0x6c55941cb8b0b2a1
li x15, 0x2cb88d7458a86b94
li x16, 0x52be3efac287511
li x17, 0x2ce46834cf0cbcf3
li x18, 0x9877fc70b5bfb530
li x19, 0xcbcbe7db8beca65f
li x20, 0x926e089211dc5f8d
li x8, 0x800b81e0ba97dcba
fmv.d.x f13, x8
li x8, 0xa5622f5bfc7235b
fmv.d.x f14, x8
li x8, 0x30cc51a859d89a74
fmv.d.x f15, x8
li x8, 0x4bff6f73867bde71
fmv.d.x f16, x8
li x8, 0xe22d4a60afdb766d
fmv.d.x f17, x8
li x8, 0x84ec1914a64cd6d8
fmv.d.x f18, x8
li x8, 0x40ff5e1c299e058c
fmv.d.x f19, x8
li x8, 0x45d4e8fdb51633a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x358ee8c5515b17ba
sd x10, 0(x9)
li x10, 0xe480c0cd839a178
sd x10, 8(x9)
li x10, 0x10b445834f25b639
sd x10, 16(x9)
li x10, 0x25236a0ebbef7693
sd x10, 24(x9)
li x10, 0xede2e2e45aefa1a
sd x10, 32(x9)
li x10, 0xd2e63adc741197c7
sd x10, 40(x9)
li x10, 0xf31fd119a688ca04
sd x10, 48(x9)
li x10, 0x249f992857421f89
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -8700541249573057052
csrrs x14, mtval, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 38
fsub.d f14, f16, f18, dyn
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919038
c.lwsp x17, 4(sp)
fcvt.d.w f15, x13
csrrs x16, fflags, x0
fence.i
xori x13, x16, -1370
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x18, x16, x14
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f19, f20, f20, f16, rtz
csrrs x13, fflags, x0
fence.i
fence.i
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 3(x11)
csrrs x18, fflags, x0
li x10, 2415919065
fld f13, 2(x10)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x20, x13, x17
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 24
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x16, x18, 57
fence.tso
li x8, 2415919062
sd x19, 3(x8)
fcvt.l.s x19, f14, dyn
csrrs x19, fflags, x0
fltq.s x14, f17, f20
csrrs x17, fflags, x0
fcvt.d.s f19, f15
csrrs x19, fflags, x0
li x11, 2415919045
c.sd x13, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
fence.i
srli x20, x20, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x18, f20, f13
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x16, 303
c.li x16, -26
fsgnjx.s f17, f19, f20
csrrs x18, fflags, x0
c.srli x14, 43
andi x19, x18, 1951
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fsgnj.s f17, f18, f19
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x18, x14
fmsub.s f15, f16, f14, f14, rtz
csrrs x17, fflags, x0
fmadd.s f15, f15, f17, f16, dyn
csrrs x18, fflags, x0
li x18, 17
csrrs x20, fflags, x18
fence.i
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 5(x9)
csrrs x14, fflags, x0
c.ebreak
or x15, x17, x15
li x12, 2415919051
fsd f17, 4(x12)
csrrs x18, fflags, x0
fence.i
mulh x15, x19, x20
sltiu x14, x14, 1425
fcvt.d.w f18, x20
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x19, fflags, x0
fmadd.s f16, f18, f14, f20, dyn
csrrs x15, fflags, x0
c.xor x14, x15
mul x19, x14, x19
fcvt.d.lu f17, x20, rmm
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 5(x10)
fltq.d x16, f18, f18
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x14, x15
fmadd.s f19, f14, f13, f16, rmm
csrrs x19, fflags, x0
remw x18, x20, x15
divuw x14, x17, x17
li x17, 3461414188757698292
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, dpc, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -30
fmul.s f18, f20, f19, rtz
csrrs x20, fflags, x0
fadd.d f18, f14, f19, dyn
csrrs x13, fflags, x0
mulh x15, x20, x15
fmsub.s f19, f16, f16, f18, dyn
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 3(x8)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sub x13, x14, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x20, x15, x13
fcvt.s.wu f18, x15, rup
csrrs x13, fflags, x0
remuw x15, x19, x14
c.nop
fnmsub.s f15, f13, f19, f17, dyn
csrrs x17, fflags, x0
fsgnjn.d f19, f20, f20
csrrs x14, fflags, x0
divu x17, x15, x20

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