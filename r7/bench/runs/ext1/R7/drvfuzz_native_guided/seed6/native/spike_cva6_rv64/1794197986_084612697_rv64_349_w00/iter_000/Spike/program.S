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
li x13, 0xceecaa72ea26c185
li x14, 0x96153d7f41c2e6b6
li x15, 0x9eea637ac1baafc
li x16, 0x83ddc4699f57fb17
li x17, 0x55ce41f54854bf73
li x18, 0xe93649b6a68d49a8
li x19, 0x7a3f6ea84e95b96a
li x20, 0x3275083e42a7dfc7
li x8, 0xe87db46958125856
fmv.d.x f13, x8
li x8, 0x857ca170e57aa231
fmv.d.x f14, x8
li x8, 0xd0165f53ee99b68b
fmv.d.x f15, x8
li x8, 0xb8026f24efdd04c9
fmv.d.x f16, x8
li x8, 0x8be8e753f2b567ee
fmv.d.x f17, x8
li x8, 0xc11b358ae1413fde
fmv.d.x f18, x8
li x8, 0xbf7fe6ddc479f9c8
fmv.d.x f19, x8
li x8, 0x1e82c52a263bad76
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x968834c96c60dff8
sd x10, 0(x9)
li x10, 0xfecad9193980d03e
sd x10, 8(x9)
li x10, 0xc76ba099abd33e37
sd x10, 16(x9)
li x10, 0xc0b6065b6e237443
sd x10, 24(x9)
li x10, 0xba65b8e536415093
sd x10, 32(x9)
li x10, 0x8f6bc4d263e5e39f
sd x10, 40(x9)
li x10, 0x96a0bf4cd3b79d2f
sd x10, 48(x9)
li x10, 0xdcf97b51520c0608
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
fence.i
li x9, 2415919033
c.sd x14, 8(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x16, f17, f17
csrrs x13, fflags, x0
fleq.s x16, f17, f17
csrrs x17, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 30
fclass.s x18, f16
csrrs x15, fflags, x0
divw x18, x20, x18
froundnx.d f20, f19, dyn
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x16, x16, 8
fence.i
li x14, -5758714884124621300
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x14
fnmsub.d f17, f16, f18, f14, rup
csrrs x16, fflags, x0
addiw x19, x13, 971
remu x20, x14, x18
mulhu x13, x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x14, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x13, x14
fence.i
c.lui x13, 0x1
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 12(x10)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 12(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x20, x14, 1238
fence.i
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x15
fcvt.lu.s x16, f20, dyn
csrrs x13, fflags, x0
fnmadd.d f19, f20, f20, f16, rne
csrrs x15, fflags, x0
li x14, 137
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrw x20, fcsr, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
fcvt.d.s f19, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x14, f20, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f14, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
fdiv.s f20, f14, f14, rup
csrrs x13, fflags, x0
fround.s f13, f15, rdn
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 29
fmax.d f15, f13, f20
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x14, -1275
fnmsub.d f15, f15, f16, f19, rne
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x16, x19, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fmadd.d f17, f15, f14, f17, rne
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x8, 2415919047
lhu x15, 4(x8)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x17
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x17
fence.i
fadd.s f13, f13, f13, rne
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f14, f16, f16, rup
csrrs x18, fflags, x0
divu x20, x16, x13
fence.i
fmaxm.d f14, f13, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x19, x16, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x13, x20, -2041
mul x16, x18, x14
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x12)
csrrs x15, fflags, x0
slliw x20, x19, 31
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 8
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x12)
fcvt.lu.s x16, f17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rdn
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x17, x14
addw x15, x13, x16
li x8, 2415919065
lw x18, 14(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x18, fflags, x0
remuw x18, x14, x17
fmv.w.x f16, x16
csrrs x13, fflags, x0
fence.i
fround.s f18, f16, dyn
csrrs x16, fflags, x0
fcvt.lu.d x20, f14, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x15, 13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0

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