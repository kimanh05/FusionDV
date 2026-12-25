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
li x13, 0xac756372b375a32f
li x14, 0xbab03fde977163e5
li x15, 0x5ed6b9c2d57ed806
li x16, 0x5f8e39c99502ecbd
li x17, 0x9582e80a77e30581
li x18, 0x6d6e8436600795df
li x19, 0x99f5193ad4c3636e
li x20, 0x7f69f715b6ca2e3d
li x8, 0x927c0efd313904d7
fmv.d.x f13, x8
li x8, 0x927a8b6ccdebbd73
fmv.d.x f14, x8
li x8, 0x1789ad8726779beb
fmv.d.x f15, x8
li x8, 0x91e0987f0557750d
fmv.d.x f16, x8
li x8, 0x76b65b3b55ef56c2
fmv.d.x f17, x8
li x8, 0x6e109a3a8ba4e086
fmv.d.x f18, x8
li x8, 0x88d914c4f6641a80
fmv.d.x f19, x8
li x8, 0x33df6ee08e89f85b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf46fc8fa1ea6ab0
sd x10, 0(x9)
li x10, 0xbccceefec3d5c28f
sd x10, 8(x9)
li x10, 0x2283857e9635f6e4
sd x10, 16(x9)
li x10, 0x7df9341677fd724e
sd x10, 24(x9)
li x10, 0xa5098224f4150f34
sd x10, 32(x9)
li x10, 0xb67ffb9be6111e8a
sd x10, 40(x9)
li x10, 0x6c23248cfdf1015d
sd x10, 48(x9)
li x10, 0x1e9b64fda71886d0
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
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919069
c.lw x14, 12(x12)
fence.i
c.li x19, -2
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x13, x20, 1155
sltiu x15, x18, 1207
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x13
sraw x13, x15, x15
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 16(x9)
csrrs x14, fflags, x0
fsub.s f18, f18, f20, rdn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.l f13, x17, rdn
csrrs x20, fflags, x0
fli.s f18, 1.75
csrrs x15, fflags, x0
li x9, 2415919072
c.lw x13, 0(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x17, -164
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 56170622711343975 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 475712234342112493 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x15, f13, f14
csrrs x20, fflags, x0
fmul.s f17, f20, f20, rdn
csrrs x18, fflags, x0
fmadd.d f16, f17, f17, f13, rtz
csrrs x18, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fsub.d f13, f18, f16, dyn
csrrs x17, fflags, x0
sraw x13, x16, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x20
csrrwi x16, mtval, 13
div x17, x17, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x20
fence.tso
fence.i
fmax.d f16, f20, f17
csrrs x15, fflags, x0
remu x17, x15, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
and x13, x15, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
mulh x14, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x13, x16, x20
c.sub x14, x15
c.li x18, -17
mulhu x20, x17, x15
c.li x20, 18
remuw x19, x16, x16
fence.i
fadd.s f15, f20, f13, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f13, f16, f14, f18, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x11)
divw x20, x17, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x20, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x13, x14, -1587
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fnmadd.d f17, f18, f19, f16, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
fround.s f13, f15, rne
csrrs x15, fflags, x0
fsgnjn.s f14, f14, f14
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4612639634079076596 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2476942896363619302 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x15, f14, f20
csrrs x20, fflags, x0
fsqrt.d f18, f15, rdn
csrrs x18, fflags, x0
fcvt.s.l f13, x18, dyn
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x13
fcvt.lu.s x20, f14, rne
csrrs x18, fflags, x0
add x16, x16, x17
fmul.d f19, f17, f15, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
c.and x15, x14
rem x17, x20, x14
fcvt.lu.s x17, f15, rdn
csrrs x13, fflags, x0
fcvt.s.lu f15, x14, rdn
csrrs x19, fflags, x0
sllw x13, x16, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
fsgnjx.s f15, f16, f14
csrrs x15, fflags, x0
fcvt.d.wu f17, x18
csrrs x13, fflags, x0
divw x20, x13, x13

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