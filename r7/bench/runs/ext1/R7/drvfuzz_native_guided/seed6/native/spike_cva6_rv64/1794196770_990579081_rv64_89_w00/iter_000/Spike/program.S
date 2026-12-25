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
li x13, 0xd53ebd82f8b8b07e
li x14, 0xc034b6fef642b12b
li x15, 0x8ac00590d096cefc
li x16, 0xcf84fc194f4ac131
li x17, 0xdc7c3058730435a7
li x18, 0xebf0377b926eb3a5
li x19, 0x55ae0a57b4eac4a0
li x20, 0xb1dc0c1392c6b26f
li x8, 0xd07fdc34198f9acc
fmv.d.x f13, x8
li x8, 0x901a9b03c3ccf1cb
fmv.d.x f14, x8
li x8, 0x59ec514a8bed3678
fmv.d.x f15, x8
li x8, 0xde04712dfc80160f
fmv.d.x f16, x8
li x8, 0xd8b2920a52e5b1e1
fmv.d.x f17, x8
li x8, 0x59b023b4f96fab96
fmv.d.x f18, x8
li x8, 0xa595b65abfeba9e1
fmv.d.x f19, x8
li x8, 0xf9160955e01c3ca9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe5e37526576a4725
sd x10, 0(x9)
li x10, 0x133e255e1d6ccb78
sd x10, 8(x9)
li x10, 0xd2a0fea5fda990d9
sd x10, 16(x9)
li x10, 0x199e28864bfe7321
sd x10, 24(x9)
li x10, 0x8e3d748217f7e9dc
sd x10, 32(x9)
li x10, 0x6a767b69a89f7fe7
sd x10, 40(x9)
li x10, 0xb25d60889248a6b0
sd x10, 48(x9)
li x10, 0x487beb82b56480a9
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
li x9, 2415919067
c.ld x13, 0(x9)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x16
csrrwi x20, mcause, 19
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sll x16, x14, x14
fmadd.s f16, f16, f16, f16, dyn
csrrs x14, fflags, x0
fence.i
fltq.d x14, f13, f17
csrrs x19, fflags, x0
c.or x14, x14
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 3(x8)
csrrs x19, fflags, x0
fminm.s f13, f16, f20
csrrs x20, fflags, x0
fcvt.s.l f16, x13, rtz
csrrs x13, fflags, x0
remu x15, x13, x18
fleq.d x16, f13, f14
csrrs x15, fflags, x0
li x12, 2415919056
sb x19, 14(x12)
or x14, x13, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x20
c.addw x14, x13
fminm.s f19, f18, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f14, f17, f15
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x16, -634
fsqrt.s f20, f18, rtz
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -28
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f16, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x14
li x9, 2415919053
c.lw x15, 12(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fli.s f18, 0x1.0p-4
csrrs x20, fflags, x0
rem x19, x19, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rdn
csrrs x20, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3077404224447011250 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x16
c.ebreak
fmin.d f14, f18, f15
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x19
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x13
fmaxm.d f18, f14, f13
csrrs x18, fflags, x0
c.addiw x20, 26
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 3(x9)
flt.s x13, f17, f13
csrrs x13, fflags, x0
fcvt.w.s x20, f19, dyn
csrrs x18, fflags, x0
fnmsub.d f17, f13, f15, f18, rup
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x13, x14, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x14, x16
fence.i
mulh x14, x17, x18
fcvt.l.d x13, f14, rmm
csrrs x15, fflags, x0
fnmsub.d f19, f17, f14, f18, rup
csrrs x17, fflags, x0
fence.tso
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x19, x18, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f14, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fdiv.s f20, f15, f15, dyn
csrrs x19, fflags, x0
fle.s x19, f20, f13
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
c.nop
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x18
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x19, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fsgnjx.d f13, f19, f16
csrrs x19, fflags, x0
fmsub.d f20, f17, f16, f16, dyn
csrrs x17, fflags, x0
fmsub.s f13, f19, f19, f19, rup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x13, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, dyn
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rdn
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rup
csrrs x16, fflags, x0
c.addi x18, 30
fmsub.s f19, f16, f16, f20, dyn
csrrs x17, fflags, x0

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