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
li x13, 0xb77dd6c4edd96785
li x14, 0xd2d712a50d9b648d
li x15, 0x4e5880c38a1556f
li x16, 0x67210dbe6e830d21
li x17, 0x36fccbd4068e229b
li x18, 0x3c3ed1c873dd322c
li x19, 0x5d9ed0336a5505ee
li x20, 0x191de2a75f7c5817
li x8, 0xf3df6771b4ecaac6
fmv.d.x f13, x8
li x8, 0xc0c8517c82d2829
fmv.d.x f14, x8
li x8, 0x66636b8c37e12b96
fmv.d.x f15, x8
li x8, 0x8b92d67ac613319
fmv.d.x f16, x8
li x8, 0x4b6670f8663a29f
fmv.d.x f17, x8
li x8, 0x4be6b7f48a191b68
fmv.d.x f18, x8
li x8, 0xa2e6c45b7cef4df6
fmv.d.x f19, x8
li x8, 0xceb1ef77a871ad6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x426a93754f34914
sd x10, 0(x9)
li x10, 0x478c05b970276ce6
sd x10, 8(x9)
li x10, 0x7e4b5e3230c5f24f
sd x10, 16(x9)
li x10, 0xdcb1280d664d1446
sd x10, 24(x9)
li x10, 0x3a2d75bb4325852f
sd x10, 32(x9)
li x10, 0x2bfe7a5a271d56e1
sd x10, 40(x9)
li x10, 0x9d8d256bb26eabd4
sd x10, 48(x9)
li x10, 0x81562b42fc458f93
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
li x12, 2415919067
c.sw x14, 0(x12)
fle.s x14, f15, f19
csrrs x20, fflags, x0
li x11, 2415919042
flw f15, 11(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x16, x13
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x12)
csrrs x13, fflags, x0
csrrwi x20, mcause, 16
fminm.s f19, f15, f19
csrrs x14, fflags, x0
div x13, x16, x13
li x2, 2415919070
c.lwsp x20, 12(sp)
fence.i
flt.d x15, f13, f20
csrrs x18, fflags, x0
mulh x16, x18, x17
fnmsub.d f20, f15, f14, f16, rdn
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x20
fmaxm.s f19, f19, f13
csrrs x14, fflags, x0
fmaxm.d f18, f16, f14
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x17
subw x19, x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x15, 2037
li x2, 2415919066
c.lwsp x13, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 5
fmsub.d f17, f13, f15, f17, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 10(x8)
xor x16, x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x14, f19
csrrs x20, fflags, x0
fence.i
fleq.s x14, f18, f16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4154506432 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2116438554 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x15
sraw x15, x17, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x19, 715
divuw x18, x14, x14
fence.i
csrrsi x19, mtval, 24
li x13, 138
csrrs x13, fcsr, x13
fli.s f20, 0x1.0p-4
csrrs x15, fflags, x0
fcvt.w.d x17, f20, rup
csrrs x13, fflags, x0
andi x14, x17, -1735
flt.s x15, f20, f17
csrrs x16, fflags, x0
fence.i
fcvt.d.s f15, f19
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x9)
fence.i
fmv.w.x f20, x16
csrrs x20, fflags, x0
c.lui x16, 0xffffd
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x17, x19
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x19, x15, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, -21
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
divw x14, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 3(x10)
c.mv x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919038
flw f18, 10(x12)
csrrs x18, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 3(x9)
divu x18, x19, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x17, -869
fence.i
c.or x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsgnjx.d f16, f19, f19
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 10
li x9, 2415919072
c.sd x13, 16(x9)
li x9, 2415919046
c.ld x13, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f17, f16, f13, rmm
csrrs x16, fflags, x0
remu x13, x18, x13
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x13
li x2, 2415919038
c.lwsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fsub.s f17, f20, f15, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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