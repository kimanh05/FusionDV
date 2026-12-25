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
li x13, 0x5ee53072b07935f1
li x14, 0xb9d18465cb58f6bf
li x15, 0xa8eb34dbae2a1f29
li x16, 0xfdbce64987e6ac9f
li x17, 0x9043bd75630e5763
li x18, 0xf8485d0f95e373f9
li x19, 0xc6fcb69fa7474f55
li x20, 0x4e23ac98f22f7f4d
li x8, 0x6def282a1e61be5b
fmv.d.x f13, x8
li x8, 0xb773cb84c6f00d72
fmv.d.x f14, x8
li x8, 0x911d8671280d8abd
fmv.d.x f15, x8
li x8, 0xb90afff8ea650ad8
fmv.d.x f16, x8
li x8, 0xa7184cd8ca7b403e
fmv.d.x f17, x8
li x8, 0xc213c81f701fd637
fmv.d.x f18, x8
li x8, 0x830b74230df5beda
fmv.d.x f19, x8
li x8, 0xf5839dbe4be1b0ec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdd58f21f2796e65
sd x10, 0(x9)
li x10, 0x3093593dabfff536
sd x10, 8(x9)
li x10, 0x7977bd5c0f3f5373
sd x10, 16(x9)
li x10, 0x2a7bf38c61d9f67
sd x10, 24(x9)
li x10, 0x38bbb0568b222a18
sd x10, 32(x9)
li x10, 0x96329ef30d30cb27
sd x10, 40(x9)
li x10, 0x6bc2d494d5abb6de
sd x10, 48(x9)
li x10, 0x56839b7217ca85a4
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
li x8, 2415919068
sb x19, 0(x8)
fence.i
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x16, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 5(x9)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 197039888840915584 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x13, mtval, 5
li x2, 2415919048
c.lwsp x16, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
flt.s x19, f17, f17
csrrs x14, fflags, x0
c.or x13, x14
fcvt.d.l f15, x15, dyn
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 3(x9)
fmin.s f13, f16, f15
csrrs x17, fflags, x0
feq.d x16, f17, f14
csrrs x19, fflags, x0
divuw x18, x20, x20
fle.s x15, f18, f19
csrrs x14, fflags, x0
fence.i
li x12, 2415919032
fsd f20, 11(x12)
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fcvt.s.w f20, x14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3377518000 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4116094710 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
or x17, x17, x14
div x15, x19, x14
fcvt.d.w f18, x20
csrrs x18, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x20, 32
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x15, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x15, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
c.ebreak
remuw x19, x20, x15
slli x18, x18, 15
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x16
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919045
lbu x18, 4(x10)
fleq.s x20, f18, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f16, f20, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f15, f17, f17
csrrs x14, fflags, x0
ori x19, x16, 286
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x13, x17
divu x18, x15, x14
fcvt.s.w f17, x16, rmm
csrrs x13, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
fence.i
c.li x17, -30
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x16, fflags, x0
fclass.d x19, f19
csrrs x15, fflags, x0
fence.i
fsub.s f13, f15, f15, rtz
csrrs x18, fflags, x0
rem x20, x16, x19
fmv.d.x f16, x17
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x14, fflags, x0
fmv.x.w x17, f18
csrrs x19, fflags, x0
fsub.s f14, f15, f17, dyn
csrrs x14, fflags, x0
fmv.x.d x19, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x16, x13, 36
mul x17, x13, x13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x15
fence.i
fclass.s x14, f18
csrrs x18, fflags, x0
addi x20, x15, -1473
c.addiw x17, 27
fcvt.s.w f19, x19, rdn
csrrs x14, fflags, x0
c.subw x15, x14
divw x17, x15, x16
fsgnjx.s f15, f18, f19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraw x17, x13, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x20
fence.i
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 2(x8)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
rem x18, x20, x17
li x11, 2415919067
fsd f16, 10(x11)
csrrs x20, fflags, x0
fcvt.s.w f18, x13, dyn
csrrs x20, fflags, x0
li x2, 2415919072
c.sdsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 30
c.ebreak
li x12, 2415919057
fld f15, 8(x12)
csrrs x16, fflags, x0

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