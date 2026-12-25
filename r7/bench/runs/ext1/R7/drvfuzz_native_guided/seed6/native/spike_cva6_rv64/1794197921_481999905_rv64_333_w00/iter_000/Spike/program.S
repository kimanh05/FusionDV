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
li x13, 0x83456381eede35eb
li x14, 0xb759833032d274d9
li x15, 0x91907f751a399746
li x16, 0xa6fdce44effcd330
li x17, 0xaea972047c0f9247
li x18, 0x778c49bbdebbf1d7
li x19, 0xef06035e26df02ab
li x20, 0x30df809fe1075f5b
li x8, 0xd8f1441e94f50148
fmv.d.x f13, x8
li x8, 0xc9892c844208be3b
fmv.d.x f14, x8
li x8, 0xe30042cf85a388a3
fmv.d.x f15, x8
li x8, 0x67210435091af341
fmv.d.x f16, x8
li x8, 0x2a5ee0c858389e89
fmv.d.x f17, x8
li x8, 0x91bc63882a701ce5
fmv.d.x f18, x8
li x8, 0xcdbc7e11e8abd85d
fmv.d.x f19, x8
li x8, 0x75620ca8cdf30dd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5e040be9f943764c
sd x10, 0(x9)
li x10, 0x94f39025d5fff32f
sd x10, 8(x9)
li x10, 0xda76c71d2c3a7fd1
sd x10, 16(x9)
li x10, 0xe2ddfa9787f4fef4
sd x10, 24(x9)
li x10, 0xab3214f448607d2e
sd x10, 32(x9)
li x10, 0x78d6154a47e6e650
sd x10, 40(x9)
li x10, 0x96e5c8326143e4c2
sd x10, 48(x9)
li x10, 0xc90567099eaa6819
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
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x12)
fence.i
mulhsu x15, x18, x17
sllw x14, x20, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, dyn
csrrs x16, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 1(x10)
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8684883468602967006 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -5215966065330185313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
fence.i
fmaxm.d f13, f20, f18
csrrs x20, fflags, x0
fle.s x15, f16, f18
csrrs x17, fflags, x0
rem x15, x19, x15
fence.i
froundnx.s f19, f20, dyn
csrrs x19, fflags, x0
c.nop
slt x16, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x16, 954368
fmaxm.s f17, f19, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x14, x14, -1813
fnmadd.d f19, f15, f13, f14, dyn
csrrs x14, fflags, x0
fli.s f16, 0x1.0p-7
csrrs x15, fflags, x0
sll x17, x17, x16
fence.i
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x16, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
add x16, x15, x18
li x11, 2415919042
lh x14, 14(x11)
fsgnjn.s f20, f20, f15
csrrs x16, fflags, x0
fcvt.s.w f13, x13, rtz
csrrs x15, fflags, x0
li x11, 2415919045
lb x14, 0(x11)
div x15, x19, x20
li x10, 2415919058
c.sw x15, 4(x10)
mulh x14, x19, x19
fmadd.s f15, f18, f16, f18, rup
csrrs x17, fflags, x0
c.andi x14, 2
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x19, fflags, x0
csrrci x20, fcsr, 18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x20
c.add x20, x20
li x2, 2415919061
c.swsp x18, 12(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x18
rem x17, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6698502508267524822 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5945529511937813241 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x15, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032
c.sd x13, 0(x10)
li x11, 2415919058
sh x14, 13(x11)
fltq.d x17, f20, f16
csrrs x13, fflags, x0
li x12, 2415919060
lwu x20, 8(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x19, x14, 11
c.subw x14, x14
and x20, x20, x20
fence.i
fmaxm.s f14, f14, f16
csrrs x16, fflags, x0
fence.i
div x19, x16, x13
fence.i
fcvt.l.s x17, f18, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 7(x9)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f16, 8.0
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x16, fflags, 20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x17
xor x17, x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x19
c.sub x15, x14
mul x18, x20, x20
fence.i
li x17, 2091496394594375327
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 9
fence.i
fmul.s f20, f19, f19, dyn
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 5703918753011605488
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, dpc, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f16, f20, f13
csrrs x20, fflags, x0
li x12, 2415919066
c.sd x14, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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