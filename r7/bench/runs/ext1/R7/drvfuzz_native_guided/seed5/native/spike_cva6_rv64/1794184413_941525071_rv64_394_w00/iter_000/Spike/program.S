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
li x13, 0xda211d502e7f7ca
li x14, 0xa0cc1a02237188e5
li x15, 0x578d0176cc51a5f4
li x16, 0x6f24a8e246f7ac3f
li x17, 0xa669979f35b30ec8
li x18, 0x34c9066f7eae8b5e
li x19, 0xb7ae56ed5e4d8140
li x20, 0xf2901d7e7cf136ad
li x8, 0xb3c40d1882753306
fmv.d.x f13, x8
li x8, 0xb966ef89936b0f6c
fmv.d.x f14, x8
li x8, 0x77eecb31b8c516b4
fmv.d.x f15, x8
li x8, 0x6e5dd73e2113720a
fmv.d.x f16, x8
li x8, 0xe202463dac8c199
fmv.d.x f17, x8
li x8, 0x1b07e860a8fc4e75
fmv.d.x f18, x8
li x8, 0xc391c6845fabffe2
fmv.d.x f19, x8
li x8, 0x1df5c5a131c5a282
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3e6dcb5d0f4f563b
sd x10, 0(x9)
li x10, 0x62661acacd035a90
sd x10, 8(x9)
li x10, 0x8a7221b547f1e3b3
sd x10, 16(x9)
li x10, 0xcd39e130f4e8b74f
sd x10, 24(x9)
li x10, 0xab4ea475793d9c25
sd x10, 32(x9)
li x10, 0x7441cf732bd3b3cc
sd x10, 40(x9)
li x10, 0x115a6fc5973b1a26
sd x10, 48(x9)
li x10, 0x4b0501a487b612f7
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
fround.s f15, f15, rup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x20, -1387
fence.i
li x11, 2415919056
sw x18, 12(x11)
xor x18, x19, x16
fcvt.d.lu f20, x19, rup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x13
fmin.d f15, f14, f19
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5115749023920927222 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2674506303873621196 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x14, x20, x17
flt.s x18, f17, f17
csrrs x20, fflags, x0
li x9, 2415919043
c.sw x13, 8(x9)
csrrwi x15, mcause, 27
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x17
fltq.d x13, f16, f14
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x13
fnmadd.s f13, f20, f15, f15, dyn
csrrs x13, fflags, x0
li x12, 2415919069
lb x13, 7(x12)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 1(x11)
csrrs x14, fflags, x0
remu x17, x13, x19
fadd.s f18, f18, f20, rtz
csrrs x19, fflags, x0
fcvt.s.l f15, x18, rmm
csrrs x17, fflags, x0
addi x16, x16, -861
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x15
fcvt.d.l f13, x19, dyn
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x20, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, -7
fcvt.wu.s x19, f14, dyn
csrrs x17, fflags, x0
fmin.s f17, f14, f15
csrrs x16, fflags, x0
fsub.s f18, f18, f20, rtz
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x11)
c.li x15, 25
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 3(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f19, x18
csrrs x15, fflags, x0
fleq.s x17, f17, f14
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x11)
fle.s x14, f13, f13
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, 18
li x20, 18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, fflags, x20
fli.d f13, 0x1.0p-3
csrrs x16, fflags, x0
li x14, 4
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x14
fence.i
fmul.d f18, f15, f13, dyn
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x16, fflags, x0
mulhu x20, x20, x16
c.or x14, x15
remu x15, x13, x13
fence.i
c.li x19, -24
c.srli x14, 51
fsgnj.d f16, f15, f18
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x20, x18, x15
fsgnjx.s f18, f18, f16
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x14, x16, x16
c.srli x14, 36
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x13, x15
c.lui x13, 0x10
c.addi x15, 24
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x20
fcvt.s.lu f19, x13, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhu x16, x20, x13
fmv.x.d x19, f18
csrrs x14, fflags, x0
divw x20, x17, x17
fence.i
fmsub.d f18, f17, f17, f19, rup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, dyn
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 16(x8)
c.addw x13, x14
fence.i
fround.s f15, f14, rmm
csrrs x17, fflags, x0
fsgnjx.d f13, f18, f14
csrrs x20, fflags, x0
li x11, 2415919070
c.lw x14, 4(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup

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