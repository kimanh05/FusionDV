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
li x13, 0x31ca8a1d4b828a7b
li x14, 0xb0df3452a974cf17
li x15, 0xee2afa166421824d
li x16, 0x1ea9a297c9e1c669
li x17, 0x5a8873177010592d
li x18, 0xea9a13e929532db7
li x19, 0xc4586698772fec8a
li x20, 0x7f5f9dcb10ab027c
li x8, 0x22803988863fc5f1
fmv.d.x f13, x8
li x8, 0x87fe20752d60dc75
fmv.d.x f14, x8
li x8, 0x8de2afa38d5e000a
fmv.d.x f15, x8
li x8, 0xc66f6d30fb1b01b7
fmv.d.x f16, x8
li x8, 0x7c37b4036db48d1e
fmv.d.x f17, x8
li x8, 0xd316b1ecb5267eba
fmv.d.x f18, x8
li x8, 0x9d8a69f0f00b000
fmv.d.x f19, x8
li x8, 0x9ab8b5bf650ce65c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf487a5e14944d
sd x10, 0(x9)
li x10, 0x184a929976f883f6
sd x10, 8(x9)
li x10, 0x1491761d6dd740bb
sd x10, 16(x9)
li x10, 0x88f247fb2677d2e7
sd x10, 24(x9)
li x10, 0x8bebca177936226
sd x10, 32(x9)
li x10, 0x3b16701da053af39
sd x10, 40(x9)
li x10, 0x144628b27e513fdc
sd x10, 48(x9)
li x10, 0x46d2001976ef1fb9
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
fcvt.l.d x13, f18, dyn
csrrs x18, fflags, x0
mulh x18, x14, x19
fence.i
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 6(x9)
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x18, x17, 489
divuw x16, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x13, x20, x17
c.and x14, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f16, 1.75
csrrs x15, fflags, x0
remu x18, x20, x18
c.srai x13, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x13
li x2, 2415919060
c.sdsp x16, 16(sp)
c.andi x14, -5
li x9, 2415919064
c.sd x13, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x12)
li x15, -4987552806776225170
csrrc x14, mtval, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3013089840 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2679107142 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f14, f16, f17
csrrs x14, fflags, x0
li x2, 2415919067
c.lwsp x20, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3448255593 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3467967189 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f19, f16, f14, f19, rne
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x16
froundnx.s f13, f16, rup
csrrs x14, fflags, x0
flt.d x17, f14, f15
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x17
fence.i
fmax.s f19, f20, f20
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x14
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 13(x9)
csrrs x16, fflags, x0
fmax.s f14, f14, f20
csrrs x19, fflags, x0
fltq.s x17, f19, f19
csrrs x16, fflags, x0
remuw x18, x13, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x16, fflags, x0
addiw x15, x14, 1088
fnmadd.s f15, f18, f18, f15, rtz
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x18, x14
fence.i
li x8, 2415919050
fld f20, 3(x8)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f17, f19, rmm
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x16, -5228404459923767143
csrrs x17, cycle, x16
fminm.d f13, f13, f15
csrrs x19, fflags, x0
fence.i
li x2, 2415919036
c.ldsp x15, 0(sp)
c.nop
fcvt.d.l f17, x19, rup
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 13(x11)
fsgnjn.d f17, f18, f13
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x18, 57
fence.i
div x18, x19, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x13
fmadd.d f19, f17, f17, f18, dyn
csrrs x19, fflags, x0
fence.tso
c.nop
fsgnj.s f18, f20, f13
csrrs x15, fflags, x0
sllw x20, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x18, fflags, x0
fence.i
addiw x13, x15, 1270
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x14, 1597
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x16
li x20, -6527371700632412571
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, time, x20
fnmadd.s f18, f14, f16, f19, dyn
csrrs x13, fflags, x0
fcvt.s.l f13, x16, rdn
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x19, x15, x18
fadd.d f18, f16, f15, dyn
csrrs x18, fflags, x0
srli x19, x18, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x19, x14, x13
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
fmv.w.x f13, x15
csrrs x20, fflags, x0
fence.i
li x11, 2415919054
c.ld x13, 16(x11)
flt.d x16, f14, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x13, x20, x13
div x15, x13, x19
fence.i
fdiv.s f20, f15, f15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup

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