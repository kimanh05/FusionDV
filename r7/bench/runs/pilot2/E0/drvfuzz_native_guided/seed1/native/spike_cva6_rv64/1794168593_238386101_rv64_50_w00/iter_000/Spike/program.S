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
li x13, 0x638ea42ac4768e6d
li x14, 0x6187cd2af6640171
li x15, 0xbcfc064013c7a993
li x16, 0x20893558df344a6f
li x17, 0xbdc0faf34ea03785
li x18, 0x350b617493e32e1c
li x19, 0x955dbd4f1bc024a4
li x20, 0xe6e6ca1618c873a0
li x8, 0xd92a2989c743aac0
fmv.d.x f13, x8
li x8, 0x9bcb19658fad958f
fmv.d.x f14, x8
li x8, 0x40d0ee23610698e1
fmv.d.x f15, x8
li x8, 0x6f98d4282eed8a82
fmv.d.x f16, x8
li x8, 0x6bae68c6d7432602
fmv.d.x f17, x8
li x8, 0x6cee75b6f79821b6
fmv.d.x f18, x8
li x8, 0xc4097702f7fac2b
fmv.d.x f19, x8
li x8, 0x166b9746e9b3aecc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x87ea970c33e36dc7
sd x10, 0(x9)
li x10, 0xaa625bf5da230f76
sd x10, 8(x9)
li x10, 0x707ab1da41e99751
sd x10, 16(x9)
li x10, 0x7976e3a1d380385e
sd x10, 24(x9)
li x10, 0x3809456426d07fec
sd x10, 32(x9)
li x10, 0x4394ac75a6608f91
sd x10, 40(x9)
li x10, 0xc2d5aa7682daa399
sd x10, 48(x9)
li x10, 0x64174c19e701a22
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x16
fminm.d f20, f15, f15
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 13
c.li x16, -26
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, dyn
csrrs x15, fflags, x0
fli.s f15, 0x1.0p-16
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x13, x15
fence o, ow
fnmadd.s f17, f15, f20, f18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x18, f15, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f16, f18, f15, f15, rne
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 8
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 0(x9)
li x8, 2415919049
lwu x18, 9(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 7400541637013187728
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x16
addw x13, x14, x15
fleq.s x16, f20, f14
csrrs x16, fflags, x0
andi x13, x19, 2046
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f19, f13, f16
csrrs x13, fflags, x0
li x9, 2415919040
flw f20, 7(x9)
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x13
srli x13, x13, 20
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x13, x16
c.ebreak
or x17, x16, x13
fmax.s f17, f20, f15
csrrs x19, fflags, x0
divuw x19, x13, x15
fleq.d x19, f16, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
and x17, x14, x14
li x2, 2415919032
c.sdsp x17, 8(sp)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 10(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 0(x8)
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x20
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x17
c.lui x15, 0xffff6
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x19, x20, -652
fence.i
div x17, x15, x17
fsgnjx.d f15, f15, f16
csrrs x16, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
c.and x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x18, cycle, 12
li x15, 8288563215318624284
csrrc x16, dscratch1, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x20, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x16, -1438
li x2, 2415919067
c.ldsp x19, 0(sp)
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x13, x16, 430
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.s f14, f15
csrrs x13, fflags, x0
divuw x13, x13, x13
c.addi x14, 27
c.lui x18, 0x15
fence.i
fmadd.s f19, f16, f14, f17, rne
csrrs x14, fflags, x0
fence.i
fcvt.wu.d x19, f19, rne
csrrs x18, fflags, x0
fnmsub.d f18, f19, f19, f18, rmm
csrrs x20, fflags, x0
fltq.s x18, f16, f15
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x13, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.mv x16, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x14, x18
fli.s f16, 0.875
csrrs x15, fflags, x0
fleq.s x13, f15, f14
csrrs x18, fflags, x0
fmsub.s f13, f18, f15, f14, dyn
csrrs x14, fflags, x0
li x13, 65156730252200899
csrrc x15, time, x13
fsgnjx.s f13, f19, f13
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x18, x16
c.add x17, x19
fence.i
fltq.d x18, f20, f15
csrrs x18, fflags, x0
divw x15, x16, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
fcvt.d.s f15, f16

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