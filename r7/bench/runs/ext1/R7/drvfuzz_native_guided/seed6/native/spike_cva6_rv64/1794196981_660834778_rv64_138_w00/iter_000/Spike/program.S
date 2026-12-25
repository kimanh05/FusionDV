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
li x13, 0x6322699df423547d
li x14, 0xe6f83d0be7a24487
li x15, 0x74738a8b13592afe
li x16, 0x786de014f41c1181
li x17, 0x1b1ce3bd2306a11c
li x18, 0xa9114b07a44cb925
li x19, 0x496ddaadf54617a3
li x20, 0x863c21106c70e6ff
li x8, 0xaec920a845675dc9
fmv.d.x f13, x8
li x8, 0xbe2c17388500fb1d
fmv.d.x f14, x8
li x8, 0xb60aa0714f27f0d3
fmv.d.x f15, x8
li x8, 0xbb26e035186b277b
fmv.d.x f16, x8
li x8, 0xb41f32e168d57ecd
fmv.d.x f17, x8
li x8, 0x52a0a5872e821e3d
fmv.d.x f18, x8
li x8, 0x184deb0bc46126fe
fmv.d.x f19, x8
li x8, 0xf3ac33cfa9ddb9c4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b46ac6106af3a81
sd x10, 0(x9)
li x10, 0xfd9d91883cccca94
sd x10, 8(x9)
li x10, 0xf22b1d126bb3716c
sd x10, 16(x9)
li x10, 0xa3e78ce3b10948f6
sd x10, 24(x9)
li x10, 0xfcf0f7a29ea2c9a2
sd x10, 32(x9)
li x10, 0xd73277d8ba62e35a
sd x10, 40(x9)
li x10, 0xff9b6c9642133b00
sd x10, 48(x9)
li x10, 0x1d04e1fa32ff837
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
fence.i
c.addi x14, -27
c.and x14, x15
div x16, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033
fld f19, 5(x9)
csrrs x15, fflags, x0
mulhu x14, x13, x17
c.addw x13, x13
mulh x18, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919067
fsd f18, 7(x11)
csrrs x15, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 11(x10)
fsgnjx.s f20, f19, f19
csrrs x18, fflags, x0
fclass.s x16, f18
csrrs x19, fflags, x0
mul x13, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
slti x17, x19, 1566
c.nop
fle.d x13, f14, f14
csrrs x17, fflags, x0
sub x18, x13, x13
c.srli x14, 24
feq.s x17, f20, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
c.nop
li x11, 2415919043
sb x19, 11(x11)
fclass.s x15, f13
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.lu f18, x18, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, dyn
csrrs x15, fflags, x0
li x12, 2415919048
lh x19, 4(x12)
remw x20, x16, x19
feq.s x17, f19, f15
csrrs x17, fflags, x0
remuw x18, x15, x19
c.addiw x16, 12
fence.i
fround.d f16, f17, rmm
csrrs x20, fflags, x0
fnmadd.s f13, f17, f18, f18, rtz
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
fence.i
fence.i
fmul.d f16, f19, f19, dyn
csrrs x18, fflags, x0
fence.i
slti x18, x15, 1228
fence.i
mulh x16, x17, x13
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x19
fence w, i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x13, fflags, x0
fence.i
srl x16, x16, x14
fence.i
fli.d f14, min
csrrs x20, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x14, x13
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 13(x11)
fnmsub.d f17, f17, f15, f19, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x14, 4
fsgnj.s f20, f13, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x20, f15, f14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f13, f19, f19
csrrs x20, fflags, x0
srliw x19, x14, 8
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 6(x12)
fmaxm.s f14, f15, f17
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fcvt.wu.d x13, f19, rtz
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1647114394 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x17, x13, 4
div x14, x19, x18
fsgnj.s f20, f19, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f16, f17, f14
csrrs x13, fflags, x0
li x12, 2415919033
lbu x14, 1(x12)
fmul.d f19, f17, f17, dyn
csrrs x13, fflags, x0
mul x17, x15, x15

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