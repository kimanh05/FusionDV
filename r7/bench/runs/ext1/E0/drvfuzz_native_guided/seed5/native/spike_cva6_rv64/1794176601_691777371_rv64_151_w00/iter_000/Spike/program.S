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
li x13, 0x90e8ded57eb2d4fe
li x14, 0x55c26760099e8364
li x15, 0x90d3f16882096af2
li x16, 0xe378d8b4f6cbb1f3
li x17, 0x20beaf693afa1a9
li x18, 0x3fce693a05fa6cea
li x19, 0xf9df7774387c6134
li x20, 0xe3dbd71c2c8199a2
li x8, 0x214529151d5e4465
fmv.d.x f13, x8
li x8, 0xe3de04e0a44ec263
fmv.d.x f14, x8
li x8, 0x7f9eb2402c5f3ad8
fmv.d.x f15, x8
li x8, 0x81424c68ec40028d
fmv.d.x f16, x8
li x8, 0x39e35382ccd85a00
fmv.d.x f17, x8
li x8, 0x52acda91ab03a2d8
fmv.d.x f18, x8
li x8, 0xc4800b06c4db87f0
fmv.d.x f19, x8
li x8, 0x9e6cf17d987e2cc7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf6455e19add7e69
sd x10, 0(x9)
li x10, 0xf48a708305d1fa00
sd x10, 8(x9)
li x10, 0xaa4c83c1ecb2daad
sd x10, 16(x9)
li x10, 0xeb2ebfd1e64d1280
sd x10, 24(x9)
li x10, 0x6a34f6b78fea50bf
sd x10, 32(x9)
li x10, 0x9e69f997befe9a51
sd x10, 40(x9)
li x10, 0x87fcf9ecfd510dbd
sd x10, 48(x9)
li x10, 0xf1dbac3a6235e154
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
divw x20, x16, x17
mulhu x16, x17, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x20
li x14, -6467384504727021432
csrrc x17, instret, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x14, x15
fence.i
ori x20, x18, 1158
fminm.s f15, f17, f14
csrrs x14, fflags, x0
fminm.s f14, f17, f18
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, 19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f18, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, -9
fcvt.d.l f18, x13, dyn
csrrs x16, fflags, x0
fmv.w.x f17, x16
csrrs x19, fflags, x0
li x12, 2415919062
lw x20, 13(x12)
fltq.d x17, f18, f18
csrrs x16, fflags, x0
fcvt.w.d x15, f15, rne
csrrs x18, fflags, x0
subw x16, x19, x13
fleq.s x14, f14, f19
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x16, fflags, x0
rem x13, x20, x13
fmadd.s f15, f17, f17, f16, rne
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x14
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remu x20, x13, x20
csrrwi x16, time, 19
andi x17, x14, -820
fence o, iow
ori x17, x14, -1742
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x19, x14, x15
mulw x19, x16, x15
mulw x14, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x15, x13, x15
fcvt.d.wu f15, x19
csrrs x16, fflags, x0
fsgnjn.s f14, f13, f17
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rup
csrrs x20, fflags, x0
li x19, 11
csrrw x13, fflags, x19
csrrwi x20, fflags, 5
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraw x13, x13, x16
fcvt.l.d x17, f19, rtz
csrrs x13, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 2(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f14, f15, f16
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x18
xori x18, x17, 970
flt.s x18, f20, f17
csrrs x17, fflags, x0
li x18, -8456369707931856729
csrrw x20, time, x18
c.subw x15, x13
flt.s x19, f20, f16
csrrs x17, fflags, x0
fence.i
fence.i
c.subw x14, x14
c.nop
li x9, 2415919061
lwu x13, 4(x9)
lui x14, 897024
fence.i
csrrsi x13, mscratch, 12
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 26
fmin.d f17, f16, f18
csrrs x14, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
fence.i
fence.i
fence.i
c.andi x14, -6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x13, f16, f14
csrrs x18, fflags, x0
li x8, 2415919047
lw x13, 14(x8)
fdiv.d f19, f14, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 9(x10)
csrrs x14, fflags, x0
fminm.d f13, f15, f15
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x17, x13
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x8)
fcvt.wu.d x19, f20, dyn
csrrs x15, fflags, x0
fcvt.s.w f14, x20, dyn
csrrs x20, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f15, f16, f18
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x19
c.lui x19, 0x1e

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