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
li x13, 0x7bcc02ee91bc1659
li x14, 0x18d2d25f6790c033
li x15, 0x72d6ebb6f7208cd8
li x16, 0xf72571ecdef07655
li x17, 0xb2e29775b9245e60
li x18, 0x552b460b635e90bf
li x19, 0x17e54204f2285d34
li x20, 0xae5651de81b1c2b
li x8, 0x5810c379c0194111
fmv.d.x f13, x8
li x8, 0x1e61e902385b4912
fmv.d.x f14, x8
li x8, 0xefc604039eae903b
fmv.d.x f15, x8
li x8, 0x28ed1d9364605d14
fmv.d.x f16, x8
li x8, 0x3c8f270363131cc0
fmv.d.x f17, x8
li x8, 0x47de39ccd0f09902
fmv.d.x f18, x8
li x8, 0x52b4abb8f84ea376
fmv.d.x f19, x8
li x8, 0xbe89e8881efeaa23
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x66362686c14242dd
sd x10, 0(x9)
li x10, 0xd17ebd5c7ce894cf
sd x10, 8(x9)
li x10, 0xa10d14a671566a2f
sd x10, 16(x9)
li x10, 0x5fa7090543b3dd7d
sd x10, 24(x9)
li x10, 0x411f6cffa177eb23
sd x10, 32(x9)
li x10, 0x2df2236d4c450ef0
sd x10, 40(x9)
li x10, 0xf54495209ce1db7c
sd x10, 48(x9)
li x10, 0x883240a0b5c83975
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
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x16
fnmsub.s f15, f16, f16, f19, rtz
csrrs x13, fflags, x0
c.srli x14, 43
c.li x20, -28
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919070
c.ldsp x19, 8(sp)
div x14, x13, x13
li x10, 2415919041
c.lw x14, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f17, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x16, x17, 1733
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x14, f14, f14
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x16, fflags, x0
fmul.s f16, f17, f19, rmm
csrrs x17, fflags, x0
divu x17, x18, x19
fcvt.w.s x17, f15, rtz
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, 18
fence.i
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x16
csrrwi x20, mtval, 17
mulhu x13, x19, x16
li x8, 2415919059
ld x18, 8(x8)
li x10, 2415919037
c.lw x13, 8(x10)
divuw x15, x15, x20
fle.s x13, f18, f16
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 13(x8)
li x9, 2415919072
c.sw x14, 0(x9)
fdiv.s f20, f14, f16, dyn
csrrs x17, fflags, x0
fence.tso
fence.i
li x2, 2415919035
c.sdsp x17, 8(sp)
sraw x18, x15, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 6
fltq.d x20, f16, f16
csrrs x14, fflags, x0
csrrsi x14, mtval2, 9
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rup
csrrs x20, fflags, x0
fle.d x16, f19, f19
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x16
mulw x16, x19, x17
fmv.x.d x18, f13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x14, fflags, x0
fence.i
fminm.s f17, f19, f19
csrrs x17, fflags, x0
mulhsu x18, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x9, 2415919068
sb x17, 10(x9)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f18, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 3730169698064720653
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval2, x16
sllw x15, x19, x20
fmsub.d f18, f13, f18, f19, dyn
csrrs x17, fflags, x0
sra x18, x15, x17
csrrsi x13, dpc, 29
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3626011592 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3816628880 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x15
c.sub x14, x14
c.addiw x19, -4
addw x16, x13, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919036
c.sw x13, 12(x10)
fnmsub.d f13, f17, f16, f18, dyn
csrrs x13, fflags, x0
fence.i
fmin.s f19, f13, f17
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x15
fminm.d f18, f18, f16
csrrs x15, fflags, x0
divu x16, x13, x15
fnmadd.s f20, f20, f16, f19, rtz
csrrs x20, fflags, x0
fcvt.l.s x15, f14, dyn
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x18, f14, f19
csrrs x16, fflags, x0
fcvt.wu.d x15, f14, dyn
csrrs x19, fflags, x0
fmin.s f18, f16, f16
csrrs x14, fflags, x0
li x2, 2415919036
c.ldsp x20, 8(sp)
c.addw x15, x14
c.nop
fle.d x20, f19, f19
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 12(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7709819687608324617 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3182325822480760772 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -7277382675111885286
csrrw x18, time, x20
fmaxm.s f19, f15, f18
csrrs x13, fflags, x0
fmaxm.s f18, f13, f13
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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