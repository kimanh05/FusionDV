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
li x13, 0x2d3ca6997cf9bda7
li x14, 0x39f4eb728492ef88
li x15, 0xf9c2dfad9aacb8f4
li x16, 0x4d1ae19e291f8e5
li x17, 0xd1e060b454a6cea6
li x18, 0xb9112f027de1e12
li x19, 0xd54197c228d17201
li x20, 0x61e003befef41954
li x8, 0xf7d3a53319e819c2
fmv.d.x f13, x8
li x8, 0xdb27cbf1a9be4641
fmv.d.x f14, x8
li x8, 0xfbcc19dbc814cadb
fmv.d.x f15, x8
li x8, 0xb1db92a3377045f
fmv.d.x f16, x8
li x8, 0x6c5ec6d9f41256f
fmv.d.x f17, x8
li x8, 0xfc23870d72f51120
fmv.d.x f18, x8
li x8, 0x4e82622ecb7314f9
fmv.d.x f19, x8
li x8, 0x9416e13b8fe4bd17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22fef2bec1a2acb1
sd x10, 0(x9)
li x10, 0xccaddd949eb0afed
sd x10, 8(x9)
li x10, 0xe6de6cba6c00604a
sd x10, 16(x9)
li x10, 0x5d753720caef670e
sd x10, 24(x9)
li x10, 0x80b04ba909d8e6e3
sd x10, 32(x9)
li x10, 0xedb3a6a7b2fe70a7
sd x10, 40(x9)
li x10, 0x9c9494ba063f4e54
sd x10, 48(x9)
li x10, 0x58eacb388aa1b02e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f16, f15, rup
csrrs x14, fflags, x0
remu x20, x14, x18
li x14, 124
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x14
li x2, 2415919032
c.ldsp x16, 16(sp)
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x13
fcvt.w.d x15, f19, rmm
csrrs x17, fflags, x0
fsgnjx.s f15, f19, f18
csrrs x16, fflags, x0
fsgnjx.d f17, f15, f16
csrrs x13, fflags, x0
c.li x15, -6
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x20
li x2, 2415919037
c.lwsp x13, 16(sp)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x19
fnmadd.s f19, f13, f13, f17, rup
csrrs x13, fflags, x0
feq.s x15, f19, f18
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x19, fflags, x0
divw x17, x17, x20
li x17, -6896214248213908394
csrrc x19, mtval, x17
fence.i
mulh x17, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 785
slliw x20, x16, 21
li x2, 2415919035
c.sdsp x19, 8(sp)
fence.i
srli x16, x13, 1
li x16, -849587325345632426
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 53
mulh x19, x13, x15
c.ebreak
fnmadd.s f20, f19, f13, f14, dyn
csrrs x14, fflags, x0
c.xor x14, x13
mul x13, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x20, x13
feq.s x17, f15, f15
csrrs x16, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 15(x9)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x14, 0x1e
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x18, x15, x14
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 9(x11)
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x13, f18, f15
csrrs x19, fflags, x0
fence.i
li x2, 2415919061
c.lwsp x15, 8(sp)
fmadd.d f14, f13, f18, f18, rne
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
c.lui x17, 0xffff1
fmv.x.d x19, f20
csrrs x16, fflags, x0
fmax.s f14, f16, f16
csrrs x14, fflags, x0
fcvt.l.d x13, f14, rtz
csrrs x19, fflags, x0
fli.s f13, 0.25
csrrs x19, fflags, x0
fcvt.s.d f20, f20, rne
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x14
sltu x19, x16, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x13, x20
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x20
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919054
c.sw x15, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x20, x16, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.d.wu f15, x17
csrrs x14, fflags, x0
fence.i
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x13
sll x13, x18, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x13, x20
c.ebreak
addw x16, x17, x13
sllw x13, x14, x17
c.srli x14, 14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x16, fflags, x0
li x12, 2415919050
fld f19, 6(x12)
csrrs x17, fflags, x0
fmaxm.d f20, f17, f19
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x19
li x17, 1786880698324522330
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x17
fsqrt.s f14, f19, rdn
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
fli.s f15, 4.0
csrrs x17, fflags, x0
add x20, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x15, x15, 1882
li x2, 2415919043
c.swsp x18, 16(sp)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, rne
csrrs x18, fflags, x0
c.li x17, -21
froundnx.d f18, f17, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f18, f20, f16
csrrs x14, fflags, x0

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