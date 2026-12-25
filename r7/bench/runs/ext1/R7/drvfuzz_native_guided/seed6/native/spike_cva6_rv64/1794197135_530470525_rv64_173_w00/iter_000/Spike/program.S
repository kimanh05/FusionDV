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
li x13, 0x65a963b92b81b0b7
li x14, 0x65f01c4e05129c57
li x15, 0x1f2bf02ccff51988
li x16, 0x896357053e9d825d
li x17, 0xdc8ee77f1c5954fc
li x18, 0x2c93e097b3983587
li x19, 0x685263bbcec7c8f2
li x20, 0x56524841bf151df4
li x8, 0x1aaead5b88abbd37
fmv.d.x f13, x8
li x8, 0x59799a72faf5d400
fmv.d.x f14, x8
li x8, 0xb1804ae8f6a19bc7
fmv.d.x f15, x8
li x8, 0x8782596e7933a43
fmv.d.x f16, x8
li x8, 0x939163ad7bb71f34
fmv.d.x f17, x8
li x8, 0xdeb8ab1c823ebe5
fmv.d.x f18, x8
li x8, 0x2fae347de8495e66
fmv.d.x f19, x8
li x8, 0x78330ff9574b912
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3063122fe15ba382
sd x10, 0(x9)
li x10, 0x5cbdc9cd5d7ea83e
sd x10, 8(x9)
li x10, 0x3a8b1c31e59f5bd4
sd x10, 16(x9)
li x10, 0xf503ea5065b3f557
sd x10, 24(x9)
li x10, 0xe6a82bc3217d70ac
sd x10, 32(x9)
li x10, 0x49cead83914bdbf7
sd x10, 40(x9)
li x10, 0xa2a43fa8986de482
sd x10, 48(x9)
li x10, 0xc1cd9c3f48ec62e8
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
remu x20, x13, x20
remw x14, x18, x14
fmv.w.x f19, x13
csrrs x19, fflags, x0
fence.i
c.add x17, x19
slti x13, x18, 596
fltq.s x19, f16, f19
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x17
fmax.s f17, f18, f17
csrrs x20, fflags, x0
fcvt.lu.d x19, f19, rup
csrrs x18, fflags, x0
fminm.d f17, f15, f18
csrrs x13, fflags, x0
mulhsu x20, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
srai x16, x19, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x13, x15, x18
fleq.s x19, f14, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x20, f20, dyn
csrrs x18, fflags, x0
c.srai x15, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x15, -926
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x17, x14, x20
fcvt.l.s x15, f17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2411809941 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139294535 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 89
csrrs x15, fcsr, x19
fmax.d f16, f19, f19
csrrs x15, fflags, x0
fence.i
li x8, 2415919047
sh x17, 11(x8)
li x2, 2415919037
c.lwsp x15, 0(sp)
mul x19, x19, x16
fmin.s f15, f20, f15
csrrs x20, fflags, x0
srli x15, x20, 54
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7456715865299179427 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8157290860664175964 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f14, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 4(x10)
fmax.d f14, f15, f14
csrrs x16, fflags, x0
c.mv x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 11
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -26
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x17, fflags, x0
fleq.s x16, f13, f20
csrrs x15, fflags, x0
fle.s x17, f19, f16
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x15
fcvt.d.wu f14, x13
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x17
c.addi x15, -19
fence.i
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x16, x15
mulhsu x17, x17, x17
fnmadd.d f15, f16, f18, f15, dyn
csrrs x14, fflags, x0
fence.i
fcvt.wu.s x13, f13, rup
csrrs x19, fflags, x0
fcvt.d.wu f17, x16
csrrs x15, fflags, x0
fence orw, iw
li x13, 1091273860
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, dcsr, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x19, f19, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1017584556 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
ori x19, x13, -491
li x17, -6834033521670580279
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, cycle, x17
c.mv x14, x18
c.nop
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, -18
li x9, 2415919070
fsw f15, 15(x9)
csrrs x18, fflags, x0
c.addiw x16, 26
fdiv.d f13, f13, f17, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.mv x20, x16
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f16, f16, dyn
csrrs x13, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, -653
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x15, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x19, x17, x16
fminm.d f17, f19, f17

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