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
li x13, 0x9120c252f9d43d39
li x14, 0x1246fecd5aeebf02
li x15, 0xbada4b662d9497e8
li x16, 0x119cb2ab9f19b7b3
li x17, 0x975bdc61c717279c
li x18, 0xc81780b37a2e084c
li x19, 0x256ade4c6063eb7a
li x20, 0xa5837ed7f7446748
li x8, 0xbe466ed4012ef798
fmv.d.x f13, x8
li x8, 0x337d895ffdd9fc30
fmv.d.x f14, x8
li x8, 0x5db2481a9196f41e
fmv.d.x f15, x8
li x8, 0x172acc8293841123
fmv.d.x f16, x8
li x8, 0x6bab4b5c8adbd573
fmv.d.x f17, x8
li x8, 0xbfec618e2998670
fmv.d.x f18, x8
li x8, 0x936885bb8fc02838
fmv.d.x f19, x8
li x8, 0xd687d65116e00275
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x39a117d34266ab2e
sd x10, 0(x9)
li x10, 0x479316c91c0f99cd
sd x10, 8(x9)
li x10, 0xb29fa9c990048fd6
sd x10, 16(x9)
li x10, 0xa958a6c5b90a3322
sd x10, 24(x9)
li x10, 0x90fb3815168eec25
sd x10, 32(x9)
li x10, 0x46f36120d95b8528
sd x10, 40(x9)
li x10, 0xed09117e4493af32
sd x10, 48(x9)
li x10, 0xc5ce09b46e4659f1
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
addiw x19, x13, 100
fcvt.lu.s x19, f15, dyn
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x13, fflags, x0
fmin.s f16, f19, f13
csrrs x15, fflags, x0
csrrwi x14, dpc, 25
fround.s f19, f20, dyn
csrrs x18, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 3(x8)
fdiv.s f14, f17, f18, rmm
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 12
c.lui x13, 0xffff3
fence.i
li x11, 2415919038
ld x15, 10(x11)
fence.i
srliw x13, x19, 25
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x18, x16
divw x18, x17, x19
mul x19, x15, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 21
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x16, fflags, x0
fsub.d f18, f13, f17, dyn
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x17
fltq.d x17, f15, f20
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
srliw x14, x16, 20
fdiv.d f18, f15, f18, rtz
csrrs x19, fflags, x0
feq.d x14, f16, f16
csrrs x20, fflags, x0
sra x13, x19, x17
li x11, 2415919035
fsd f19, 2(x11)
csrrs x20, fflags, x0
slti x15, x13, -532
mul x15, x20, x15
li x15, 8855237877095994020
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch0, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x13, f16, rdn
csrrs x17, fflags, x0
c.nop
fsub.s f18, f14, f20, dyn
csrrs x20, fflags, x0
mulw x16, x16, x15
fsgnjx.s f19, f13, f17
csrrs x15, fflags, x0
fli.s f20, 1.75
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 22
fmaxm.s f18, f20, f20
csrrs x15, fflags, x0
csrrsi x18, mscratch, 25
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
sub x16, x17, x17
froundnx.s f19, f17, rmm
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x15, 5
feq.d x19, f13, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x18, f18, f20
csrrs x17, fflags, x0
divuw x15, x14, x17
fleq.d x17, f13, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1502099491 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2973368246 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x13, 25
c.addiw x15, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x19, x13, x15
fminm.d f19, f17, f19
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 2047
fence.i
fminm.s f17, f15, f14
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 15(x12)
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x20, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x16
sraw x14, x14, x14
remuw x14, x20, x17
fence.i
li x9, 2415919066
fsd f13, 14(x9)
csrrs x14, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 16(x8)
fsub.s f20, f18, f14, dyn
csrrs x19, fflags, x0
fclass.d x15, f18
csrrs x15, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 6(x8)
csrrs x18, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
sllw x18, x17, x20
fsgnjx.s f14, f15, f20
csrrs x17, fflags, x0
c.slli x18, 11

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