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
li x13, 0x171d60000ec8358f
li x14, 0x674d9ba96e65420b
li x15, 0x86299ed870001e9c
li x16, 0xc894dbd17dac6ae0
li x17, 0x18695d88fd26c76a
li x18, 0xdd50cf390062894f
li x19, 0x90ad933bb7a9c6b1
li x20, 0x5f14888d2e407c57
li x8, 0xa5698506a3f20bb4
fmv.d.x f13, x8
li x8, 0xd433c14a26645146
fmv.d.x f14, x8
li x8, 0x2987da03faffc383
fmv.d.x f15, x8
li x8, 0x5f2e75e498d5abe6
fmv.d.x f16, x8
li x8, 0xf7a5470450f07147
fmv.d.x f17, x8
li x8, 0xe53e24c9e1c075f6
fmv.d.x f18, x8
li x8, 0x61927a0cd54e5ba7
fmv.d.x f19, x8
li x8, 0x77e1df9a05dc1dd6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfbdcb5244af65df
sd x10, 0(x9)
li x10, 0x484c8141fbb71977
sd x10, 8(x9)
li x10, 0x8419e54e8197616b
sd x10, 16(x9)
li x10, 0x7b3d882fcee9f123
sd x10, 24(x9)
li x10, 0x702e910d05d3585b
sd x10, 32(x9)
li x10, 0x42ee0434a4ebace3
sd x10, 40(x9)
li x10, 0x36e3d8d064d46426
sd x10, 48(x9)
li x10, 0xe51289fc0368ca5e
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
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fcvt.s.w f18, x15, dyn
csrrs x16, fflags, x0
c.subw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, -8
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 13
li x12, 2415919043
fsd f19, 1(x12)
csrrs x14, fflags, x0
andi x14, x19, -141
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919071
fld f13, 10(x9)
csrrs x15, fflags, x0
fli.d f18, 0.4375
csrrs x14, fflags, x0
fmul.d f16, f18, f16, dyn
csrrs x13, fflags, x0
fnmadd.s f18, f13, f13, f16, rdn
csrrs x15, fflags, x0
fmaxm.s f16, f13, f14
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x18, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x14, x17, x18
li x13, 3382507094839192111
csrrc x17, mtval2, x13
c.addi16sp sp, 16
mulhsu x19, x13, x13
fmsub.s f13, f19, f20, f16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x19
li x10, 2415919055
lb x15, 4(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x13
li x16, -7746403546089749867
csrrs x14, instret, x16
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x17, -320
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x18, fflags, x0
fmin.d f17, f20, f20
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f16, x15, rmm
csrrs x19, fflags, x0
fcvt.w.s x13, f17, rup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x20
xor x17, x14, x16
fsqrt.s f16, f17, rup
csrrs x18, fflags, x0
li x2, 2415919044
c.sdsp x13, 16(sp)
c.nop
li x11, 2415919062
sb x18, 0(x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 16(x10)
feq.d x16, f20, f15
csrrs x18, fflags, x0
li x11, 2415919047
fsw f16, 6(x11)
csrrs x16, fflags, x0
fcvt.w.s x14, f14, rtz
csrrs x15, fflags, x0
li x9, 2415919056
flw f14, 5(x9)
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
sra x19, x13, x17
fence.i
fence.i
c.andi x13, 7
fence.i
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x19
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 2
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x14, fflags, x0
fcvt.d.wu f18, x14
csrrs x15, fflags, x0
li x8, 2415919054
lwu x18, 7(x8)
remw x20, x15, x20
fcvt.s.lu f14, x18, dyn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x13, x19
fence.i
csrrsi x19, dscratch1, 26
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
and x14, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7010474387264308699 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5476189828511019725 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f17, f13
csrrs x19, fflags, x0
feq.d x15, f17, f15
csrrs x19, fflags, x0
remw x16, x19, x20
csrrwi x13, frm, 7
c.mv x17, x18
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x17
c.srai x15, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1775041070918864786
csrrs x20, mscratch, x18
add x16, x15, x15
fdiv.d f17, f15, f15, dyn
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x19, x19
fmax.s f20, f20, f14
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f13, f19, dyn # Post data-sensitive cleanup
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