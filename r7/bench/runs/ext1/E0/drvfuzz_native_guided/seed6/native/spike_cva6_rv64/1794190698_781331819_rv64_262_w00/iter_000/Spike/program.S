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
li x13, 0xae94232efd90c6e9
li x14, 0xf31ad5a0958e1eeb
li x15, 0xa981ad58bef01c9e
li x16, 0x49da3dcb6c2c2be1
li x17, 0x843c2f29ca083a6f
li x18, 0x30037b76a819f219
li x19, 0xed6f3888edefb269
li x20, 0x7ae433b0ec5cc512
li x8, 0x2905308bb3476bc4
fmv.d.x f13, x8
li x8, 0x37beece227daba1
fmv.d.x f14, x8
li x8, 0x5b416e6afb5f3f6d
fmv.d.x f15, x8
li x8, 0x57360f85374fe785
fmv.d.x f16, x8
li x8, 0xa16788aec50b713c
fmv.d.x f17, x8
li x8, 0xbb322421c5a6deb9
fmv.d.x f18, x8
li x8, 0x724f9c3a9ef9c457
fmv.d.x f19, x8
li x8, 0x89d6ca870074d01d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf3d2e61f87173a2
sd x10, 0(x9)
li x10, 0xbbc67147360f7c7
sd x10, 8(x9)
li x10, 0xcb98d7d2df41a9de
sd x10, 16(x9)
li x10, 0x1839ebda37c6bf33
sd x10, 24(x9)
li x10, 0x94904b26f6659da7
sd x10, 32(x9)
li x10, 0x1745f77079230014
sd x10, 40(x9)
li x10, 0x49a05f3cec8ef1d1
sd x10, 48(x9)
li x10, 0x7ff19fefc76cbf54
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
fsgnj.s f18, f18, f20
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x15
c.lui x17, 0xfffe9
fcvt.l.d x14, f16, dyn
csrrs x19, fflags, x0
fcvt.s.wu f17, x19, rup
csrrs x18, fflags, x0
fsqrt.d f17, f17, rmm
csrrs x17, fflags, x0
fmadd.s f14, f14, f16, f17, dyn
csrrs x20, fflags, x0
fminm.s f13, f20, f14
csrrs x17, fflags, x0
sllw x18, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x18, x13
mulhu x19, x17, x14
divu x20, x15, x18
fnmadd.s f19, f19, f17, f19, dyn
csrrs x14, fflags, x0
fmaxm.d f15, f14, f20
csrrs x17, fflags, x0
fence.i
li x17, 7632635180876143488
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, dpc, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 12(x10)
csrrs x15, fflags, x0
froundnx.d f17, f16, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2216158872395090993 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1028320960935174367 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x16, fflags, x0
fnmsub.d f16, f13, f18, f14, rtz
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x14, -691
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x19, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 16(x12)
fminm.d f13, f17, f15
csrrs x13, fflags, x0
c.li x18, 5
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x11)
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 1(x10)
csrrs x17, fflags, x0
fmin.s f13, f15, f15
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
fli.s f13, 4.0
csrrs x16, fflags, x0
fence.i
fcvt.lu.d x20, f20, rup
csrrs x15, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
fnmadd.s f15, f16, f19, f14, rmm
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x17, x20, x14
fcvt.s.d f13, f14, dyn
csrrs x13, fflags, x0
fltq.d x20, f18, f17
csrrs x16, fflags, x0
fminm.s f16, f16, f16
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x17
li x20, -7931607250602874688
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x16, x20
and x18, x16, x18
csrrwi x14, cycle, 11
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -355
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
mul x14, x14, x13
li x2, 2415919064
c.sdsp x18, 0(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, dyn
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x18
fence.i
fence w, ior
li x12, 2415919070
lw x20, 16(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x18
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x14
fcvt.s.lu f16, x13, dyn
csrrs x15, fflags, x0
c.li x17, 24
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x15, fflags, x0
fmax.s f19, f19, f16
csrrs x14, fflags, x0
fcvt.d.s f19, f19
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8613934463201218922 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5178277280198357024 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x18
addi x16, x16, -1297
fmadd.d f17, f17, f19, f18, rdn
csrrs x20, fflags, x0
li x2, 2415919054
c.ldsp x13, 0(sp)
srli x18, x15, 19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, rtz # Post data-sensitive cleanup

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