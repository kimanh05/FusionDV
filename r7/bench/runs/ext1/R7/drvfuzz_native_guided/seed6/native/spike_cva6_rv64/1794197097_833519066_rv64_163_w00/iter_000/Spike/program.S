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
li x13, 0x8c5b3b56695416df
li x14, 0x7df96b1c5fc31d8e
li x15, 0x7f61edb89405c4b3
li x16, 0x6123bf6c968448af
li x17, 0x5998ab73e55883b5
li x18, 0x1542227a2827488
li x19, 0x44d444f2cbdc1b57
li x20, 0x88629c823769171a
li x8, 0x97687c2543c8dab3
fmv.d.x f13, x8
li x8, 0x1ca926c1aede684c
fmv.d.x f14, x8
li x8, 0xaf1fe17f84a6742
fmv.d.x f15, x8
li x8, 0x479954ac88c1269e
fmv.d.x f16, x8
li x8, 0x4245f87fbe1d8e0d
fmv.d.x f17, x8
li x8, 0x77cca20631ece802
fmv.d.x f18, x8
li x8, 0x5389b326d2d0178
fmv.d.x f19, x8
li x8, 0xc818d26f4483cc1d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6c1fb9f8a10a2273
sd x10, 0(x9)
li x10, 0xa5c42d06a965fce5
sd x10, 8(x9)
li x10, 0x3df42af09989b513
sd x10, 16(x9)
li x10, 0x1af504dae4ecad6b
sd x10, 24(x9)
li x10, 0xaf947011fde6c12c
sd x10, 32(x9)
li x10, 0x14a77d08ca4f14e4
sd x10, 40(x9)
li x10, 0x852f3823d0d6998c
sd x10, 48(x9)
li x10, 0x2c9e2ec447233b75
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sll x20, x19, x19
fcvt.s.l f15, x19, rne
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 21
remu x18, x20, x16
flt.d x15, f16, f19
csrrs x16, fflags, x0
fence.i
fcvt.l.d x13, f19, rdn
csrrs x13, fflags, x0
srli x14, x15, 27
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x19
fence.i
li x12, 2415919040
lb x16, 0(x12)
c.addi x15, -16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rmm
csrrs x20, fflags, x0
fnmsub.s f15, f13, f13, f19, dyn
csrrs x16, fflags, x0
fence.i
fadd.d f20, f19, f13, dyn
csrrs x19, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
and x19, x19, x20
fle.s x19, f13, f18
csrrs x18, fflags, x0
csrrsi x14, instret, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.s x14, f16, rtz
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
mulhsu x15, x17, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x20, 17
fminm.s f17, f17, f17
csrrs x16, fflags, x0
li x10, 2415919069
c.sd x15, 16(x10)
c.or x14, x13
c.addi x15, -21
li x16, 1 # SDModel boundary_value: integer boundary operand
and x20, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rtz
csrrs x15, fflags, x0
li x13, -2482520103014753205
csrrs x18, mtval2, x13
fcvt.d.w f13, x18
csrrs x18, fflags, x0
mulhsu x17, x19, x18
c.srai x15, 61
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 1412
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x18
li x20, 3
csrrs x20, frm, x20
li x9, 2415919062
c.sw x15, 8(x9)
fence.i
li x18, -5524672024182306826
csrrc x17, dscratch1, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f15, f16, f15
csrrs x15, fflags, x0
fsgnjn.s f20, f19, f19
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 6(x12)
csrrs x18, fflags, x0
li x10, 2415919046
lh x15, 13(x10)
li x2, 2415919069
c.ldsp x20, 0(sp)
fence.tso
divu x13, x18, x17
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x13
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x20
froundnx.s f15, f15, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 25
fmul.s f18, f16, f15, rup
csrrs x15, fflags, x0
mulhu x14, x15, x18
fleq.d x14, f16, f13
csrrs x14, fflags, x0
sra x19, x13, x19
fminm.d f20, f19, f13
csrrs x14, fflags, x0
fence.i
div x14, x13, x20
csrrwi x20, fflags, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919066
c.sd x13, 8(x9)
li x2, 2415919072
c.swsp x15, 4(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fle.d x15, f14, f17
csrrs x13, fflags, x0
fence.i
fmadd.d f16, f18, f18, f16, rup
csrrs x20, fflags, x0
fsgnj.s f19, f15, f19
csrrs x19, fflags, x0
fcvt.wu.d x18, f14, rtz
csrrs x13, fflags, x0
fmaxm.d f16, f19, f13
csrrs x19, fflags, x0
fsqrt.d f17, f19, dyn
csrrs x13, fflags, x0
fminm.d f13, f17, f18
csrrs x17, fflags, x0
ori x17, x14, -1989
fmaxm.d f18, f17, f18
csrrs x19, fflags, x0
li x14, -1612570747953998584
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x14
fdiv.d f18, f18, f19, dyn
csrrs x19, fflags, x0
fence.i
fmv.x.w x13, f19
csrrs x13, fflags, x0
fleq.s x15, f13, f16
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 8
li x17, -2147483648 # SDModel boundary_value: integer boundary operand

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