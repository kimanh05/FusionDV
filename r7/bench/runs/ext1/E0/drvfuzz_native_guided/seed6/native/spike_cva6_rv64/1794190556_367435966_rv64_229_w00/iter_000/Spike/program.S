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
li x13, 0x5f0ec2034b571ab3
li x14, 0x603a09a1030e30d4
li x15, 0xcb27fe05c21426c
li x16, 0xe1bc99fc13e2c8bf
li x17, 0x8410a03e418c04cc
li x18, 0xbb520d6e86ab1de5
li x19, 0xb46733511378e4f3
li x20, 0x2cf365c2c1bb4ab5
li x8, 0x6ec3dce0b1282b18
fmv.d.x f13, x8
li x8, 0xf92b0ab4d4b1d0f0
fmv.d.x f14, x8
li x8, 0xc5a88c53d4045f5c
fmv.d.x f15, x8
li x8, 0x434fa6163e71092
fmv.d.x f16, x8
li x8, 0x311794c281e2618c
fmv.d.x f17, x8
li x8, 0xa6961f48704088fc
fmv.d.x f18, x8
li x8, 0xb6be82949a19868e
fmv.d.x f19, x8
li x8, 0x8e9694fc4c04d3e9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a376e504ef2bc6c
sd x10, 0(x9)
li x10, 0x25f4eb9d195a69fd
sd x10, 8(x9)
li x10, 0xacc4f82989e2f85d
sd x10, 16(x9)
li x10, 0x5488bdbfd9be39fb
sd x10, 24(x9)
li x10, 0x3105035921173ed5
sd x10, 32(x9)
li x10, 0x73b5ceb9a7176187
sd x10, 40(x9)
li x10, 0xfe17cafd2b99ce47
sd x10, 48(x9)
li x10, 0x815b0e095928f22d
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
slti x16, x18, -726
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rtz
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x16, f16, dyn
csrrs x18, fflags, x0
li x10, 2415919040
fsd f20, 16(x10)
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x13
feq.d x15, f17, f18
csrrs x17, fflags, x0
fence.i
fmin.d f14, f16, f14
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919035
flw f14, 6(x8)
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 34
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x19, x18, x15
fminm.d f18, f14, f13
csrrs x16, fflags, x0
fmax.s f13, f18, f13
csrrs x20, fflags, x0
fsgnjx.s f18, f20, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 2(x11)
fence.i
c.xor x14, x15
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, rup
csrrs x13, fflags, x0
fmv.x.w x20, f15
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x17
feq.s x13, f18, f19
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 14(x9)
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x16
li x13, 8561483548396100327
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, cycle, x13
fcvt.wu.s x16, f17, dyn
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x16
c.lui x20, 0xf
sltiu x13, x15, -788
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x16, x15, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x17, x16
li x11, 2415919069
sw x17, 6(x11)
li x20, 7872750407256175678
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch0, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x17, -1562
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 28
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x11)
fcvt.d.w f17, x14
csrrs x17, fflags, x0
fmv.x.d x19, f15
csrrs x15, fflags, x0
fence.i
fsgnjn.d f17, f17, f20
csrrs x17, fflags, x0
c.slli x13, 24
divw x15, x17, x19
feq.s x15, f18, f18
csrrs x20, fflags, x0
fcvt.lu.d x19, f15, rtz
csrrs x17, fflags, x0
fadd.d f15, f14, f13, rne
csrrs x19, fflags, x0
fence.i
froundnx.d f19, f14, rup
csrrs x20, fflags, x0
slliw x18, x17, 30
fence.tso
li x9, 2415919068
sw x19, 0(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fsgnjn.d f13, f18, f18
csrrs x19, fflags, x0
ori x18, x15, -363
div x18, x19, x16
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x17, x13
fmaxm.s f14, f20, f19
csrrs x13, fflags, x0
fmin.d f18, f17, f16
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 136948788044288385 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2411576046558380043 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f17, f19, f15
csrrs x16, fflags, x0
li x10, 2415919050
c.sw x15, 12(x10)
fsgnj.s f18, f13, f20
csrrs x14, fflags, x0
fcvt.s.wu f15, x15, dyn
csrrs x16, fflags, x0
sub x20, x15, x20
addiw x20, x18, -627
divu x17, x13, x14
divu x15, x16, x13
mulh x18, x20, x20
fadd.s f13, f17, f15, rne
csrrs x13, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919057
c.ldsp x17, 16(sp)
li x9, 2415919067
c.sw x13, 8(x9)
li x16, -7383743188392407916
csrrs x14, mtval, x16
li x9, 2415919050
c.sw x15, 4(x9)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 15(x11)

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