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
li x13, 0x7ae9b659245939f6
li x14, 0xfc0b049297996e8b
li x15, 0xf36e5ad882d07f31
li x16, 0x8ed8f5e8d05774f1
li x17, 0x39896d4654fe83b2
li x18, 0x32713089130d20f5
li x19, 0x80115fdf14be0463
li x20, 0x639cf736f4224e21
li x8, 0xec7cde5195b9cf03
fmv.d.x f13, x8
li x8, 0x3006d858b7bf1dac
fmv.d.x f14, x8
li x8, 0x1effabeff9ade1c0
fmv.d.x f15, x8
li x8, 0x6a2427d157f0db51
fmv.d.x f16, x8
li x8, 0x55dcdc1578706957
fmv.d.x f17, x8
li x8, 0x15685f4e0765ba0
fmv.d.x f18, x8
li x8, 0x9144eb71c5df007c
fmv.d.x f19, x8
li x8, 0x8a6f9258846ea360
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfa03450facaf781
sd x10, 0(x9)
li x10, 0x61d06839ce86f675
sd x10, 8(x9)
li x10, 0xeda59dd9648a93af
sd x10, 16(x9)
li x10, 0xef9e6b558e74422d
sd x10, 24(x9)
li x10, 0x4842ae647bab155d
sd x10, 32(x9)
li x10, 0x6dd51278471e58e6
sd x10, 40(x9)
li x10, 0x302b3521252b3ee7
sd x10, 48(x9)
li x10, 0x8557e6fef2601111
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x13, x14, x14
remw x14, x18, x14
c.srai x15, 21
divw x13, x19, x15
fsgnj.s f15, f14, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f18, x16
csrrs x13, fflags, x0
c.addiw x20, -10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x18, x20, x13
li x2, 2415919042
c.ldsp x17, 0(sp)
fltq.s x16, f18, f20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x18, f17, f18
csrrs x19, fflags, x0
or x20, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x15, x17, x18
addiw x17, x19, 1093
fmin.d f17, f19, f16
csrrs x13, fflags, x0
fmul.d f16, f18, f14, rup
csrrs x16, fflags, x0
c.lui x16, 0xffff6
fmul.s f16, f14, f16, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
sltu x14, x16, x18
fence.i
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x16, x14
fcvt.l.s x15, f16, rtz
csrrs x20, fflags, x0
csrrwi x18, mtval2, 20
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x16, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -515629809735587516 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775800
csrrs x15, mcause, x13
fcvtmod.w.d x19, f13, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f13, x20
csrrs x20, fflags, x0
add x14, x20, x20
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 9(x10)
fli.s f14, 0x1.0p-4
csrrs x16, fflags, x0
fence.i
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f20, f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x14, x18, x18
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x19
c.addw x14, x13
c.li x17, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x13, 18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x16
fmax.d f20, f20, f19
csrrs x15, fflags, x0
fle.s x14, f19, f19
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x18
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x18, x18
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 6(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 13(x9)
fence.i
li x8, 2415919046
sh x14, 0(x8)
rem x15, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x13
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 7(x11)
fmin.d f17, f19, f19
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 26
fsub.d f14, f17, f14, dyn
csrrs x14, fflags, x0
fmax.d f18, f18, f20
csrrs x17, fflags, x0
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 12(sp)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 11(x12)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 18
li x11, 2415919064
fsw f20, 13(x11)
csrrs x16, fflags, x0
srliw x20, x13, 17
fcvt.lu.s x19, f19, rdn
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x15, -4
c.lui x18, 0x1f
andi x19, x14, -39
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, 16
fle.s x13, f18, f13
csrrs x19, fflags, x0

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