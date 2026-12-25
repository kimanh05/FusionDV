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
li x13, 0x9c035fc980bf93e1
li x14, 0xc05aa5a73c3e0288
li x15, 0x17d3ca1a92598e2d
li x16, 0x556b47de89ccde9d
li x17, 0xd972dbb82f123f37
li x18, 0x12d5ad3e91416010
li x19, 0x2e79765180782ffc
li x20, 0x365857183aab15b0
li x8, 0xd5422cd18984b07a
fmv.d.x f13, x8
li x8, 0xac4426f7faa31a71
fmv.d.x f14, x8
li x8, 0xfe89b9364a556f5d
fmv.d.x f15, x8
li x8, 0x19f616dd31cbcad0
fmv.d.x f16, x8
li x8, 0x6b71f0a12ea8cd60
fmv.d.x f17, x8
li x8, 0xbe3a28b385654699
fmv.d.x f18, x8
li x8, 0x7bef47890fa0cae2
fmv.d.x f19, x8
li x8, 0x78a9cb85a0509586
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45f3fc97e0cd5a8d
sd x10, 0(x9)
li x10, 0x7b5f294fd8277257
sd x10, 8(x9)
li x10, 0xcb83b1158f43ef65
sd x10, 16(x9)
li x10, 0x33a90de4125f59be
sd x10, 24(x9)
li x10, 0xe95eb76dd88bb449
sd x10, 32(x9)
li x10, 0xa2b62c26ece176e5
sd x10, 40(x9)
li x10, 0x42e0db3d458db096
sd x10, 48(x9)
li x10, 0xe9fdd7a543890440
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
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 54
fsgnjn.s f19, f17, f18
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x17, x15
fcvt.l.s x20, f15, rtz
csrrs x13, fflags, x0
li x8, 2415919052
fld f18, 3(x8)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, rne
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f13, f17, rne
csrrs x15, fflags, x0
and x19, x13, x16
fltq.d x16, f14, f13
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x18, 57
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 2
c.li x15, -13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 7(x9)
fmv.d.x f19, x13
csrrs x14, fflags, x0
fcvt.lu.d x14, f19, dyn
csrrs x16, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 16
c.li x20, 2
sltiu x15, x15, 231
li x11, 2415919048
c.lw x13, 0(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x16, x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rup
csrrs x20, fflags, x0
flt.s x16, f15, f18
csrrs x17, fflags, x0
fence.i
rem x13, x15, x16
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f15, f15, f17
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x13, x14
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -3561939219737388163 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2926324258173347157 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x14, x14, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x17, f18, dyn
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x8)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x17
fmaxm.d f15, f14, f17
csrrs x15, fflags, x0
mulhsu x19, x16, x20
fmaxm.s f17, f18, f14
csrrs x14, fflags, x0
divuw x20, x14, x16
li x14, 48235159538112718
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, time, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x20, x15, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fence.i
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x16
fmax.s f16, f18, f16
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x16
fence.i
li x2, 2415919070
c.sdsp x14, 16(sp)
li x11, 2415919041
fsw f13, 12(x11)
csrrs x18, fflags, x0
li x16, 4853537190691931104
csrrw x19, dpc, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 17
andi x19, x18, 1374
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 2415919060
fld f20, 13(x8)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x14, x13, x14
fmin.d f17, f20, f17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
div x19, x19, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f17, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x18, x13, x13
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919059
lb x15, 13(x9)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
slt x13, x13, x16
subw x19, x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
li x15, 0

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