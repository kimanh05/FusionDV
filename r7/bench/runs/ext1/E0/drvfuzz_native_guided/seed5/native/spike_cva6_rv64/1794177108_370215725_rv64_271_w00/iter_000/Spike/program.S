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
li x13, 0xbec6694fce43364d
li x14, 0x10781077ed923dfc
li x15, 0x4fe38f1c8132486e
li x16, 0xe812a845233160da
li x17, 0x6fac5b051e9a850
li x18, 0xfb0a12269b6ac08a
li x19, 0xaa42c596bf598547
li x20, 0x3458c44fb9aa0444
li x8, 0xef82a50fd5bf2523
fmv.d.x f13, x8
li x8, 0x809cef646032d809
fmv.d.x f14, x8
li x8, 0xa01664b618a77813
fmv.d.x f15, x8
li x8, 0xfbb1915144979f7
fmv.d.x f16, x8
li x8, 0x5fae92c2dc3ddde4
fmv.d.x f17, x8
li x8, 0xc2a66a5ecbe323f6
fmv.d.x f18, x8
li x8, 0x5051f46fff3d3218
fmv.d.x f19, x8
li x8, 0xa773860dd9e72347
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb37b70168b67c469
sd x10, 0(x9)
li x10, 0x722b78ca390573ac
sd x10, 8(x9)
li x10, 0x996ea6e145674375
sd x10, 16(x9)
li x10, 0x6d5c973712fd416a
sd x10, 24(x9)
li x10, 0x8a92517a90b2c38
sd x10, 32(x9)
li x10, 0x5bcf9ecfa0cadf91
sd x10, 40(x9)
li x10, 0xddbe5a6d9aa9c93f
sd x10, 48(x9)
li x10, 0x3b354567ab7de59a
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
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
rem x20, x18, x19
li x11, 2415919032
lb x13, 11(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 31
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x18
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
rem x13, x15, x13
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 1(x11)
c.mv x20, x15
add x19, x15, x16
fmsub.s f13, f13, f15, f16, rdn
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x17, x13, x14
fminm.d f20, f13, f17
csrrs x14, fflags, x0
fleq.d x17, f18, f17
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x20, f19, f19
csrrs x18, fflags, x0
mulw x17, x14, x17
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x10)
csrrs x20, fflags, x0
fence.i
fround.s f20, f13, dyn
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x17, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x15
li x10, 2415919053
fld f17, 8(x10)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f14, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x17, f14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3589134996 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f15, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rtz
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -24
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence iorw, io
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x12, 2415919059
c.sd x15, 16(x12)
fence.i
fnmsub.s f17, f16, f20, f14, rdn
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x18, 1736
fsgnjn.d f15, f18, f13
csrrs x15, fflags, x0
c.srli x15, 40
li x8, 2415919063
sw x19, 9(x8)
c.li x20, 14
mulhu x15, x14, x16
mulw x20, x16, x19
li x8, 2415919068
fld f20, 16(x8)
csrrs x14, fflags, x0
li x17, 1
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x9)
csrrs x17, fflags, x0
fence.i
feq.d x14, f17, f17
csrrs x16, fflags, x0
fround.s f16, f20, rup
csrrs x17, fflags, x0
fcvt.s.l f20, x14, rmm
csrrs x19, fflags, x0
remu x18, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x12)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 4(x10)
fminm.d f19, f20, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919044
sw x16, 10(x12)
feq.d x15, f13, f20
csrrs x14, fflags, x0
li x9, 2415919068
lw x16, 4(x9)
csrrsi x18, mtval, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -29
fleq.d x13, f18, f17
csrrs x16, fflags, x0
fence.i
fence.i
flt.d x16, f15, f15
csrrs x13, fflags, x0
divw x18, x20, x14
remw x20, x14, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 14
fcvt.d.lu f15, x20, rup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x18, 44
fcvt.wu.d x15, f14, dyn
csrrs x18, fflags, x0
feq.d x16, f19, f15
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x17
mulhu x18, x13, x20
srl x15, x20, x18
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x18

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