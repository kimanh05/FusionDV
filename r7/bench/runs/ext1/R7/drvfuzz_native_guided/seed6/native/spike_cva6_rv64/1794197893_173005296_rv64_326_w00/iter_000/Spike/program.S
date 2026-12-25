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
li x13, 0x1b0f970e9fc7d41f
li x14, 0x30d631d0a2bcbf16
li x15, 0x19b8bdd8e1c2af0c
li x16, 0xa0dde5b2af4717b
li x17, 0x300b488b67def18
li x18, 0x9421f2dd84a7b923
li x19, 0x58193b290a8031d6
li x20, 0x7c56b9c4dd39671a
li x8, 0x3ef1888239f857f2
fmv.d.x f13, x8
li x8, 0x901fed9579d5e8e5
fmv.d.x f14, x8
li x8, 0x6e0aa67cf7e3c77
fmv.d.x f15, x8
li x8, 0x5fbff7b2b75106fa
fmv.d.x f16, x8
li x8, 0xec634564c8dad03b
fmv.d.x f17, x8
li x8, 0xdaba732319829b98
fmv.d.x f18, x8
li x8, 0x8613ee8c24268cc1
fmv.d.x f19, x8
li x8, 0x7e20b034f18e835c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x120a68a3c5dc792c
sd x10, 0(x9)
li x10, 0xa6517e9fd982f02b
sd x10, 8(x9)
li x10, 0xedeb406798915af9
sd x10, 16(x9)
li x10, 0xf62e72ef40d384ef
sd x10, 24(x9)
li x10, 0xf58760744b6e80d6
sd x10, 32(x9)
li x10, 0xab1c5716c8758208
sd x10, 40(x9)
li x10, 0x1bff1e0fb5813a3
sd x10, 48(x9)
li x10, 0x733af388533afa2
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
csrrsi x14, cycle, 31
fence.i
c.nop
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x14, x13
li x8, 2415919065
fsw f16, 5(x8)
csrrs x18, fflags, x0
fsqrt.d f14, f13, dyn
csrrs x20, fflags, x0
fle.d x18, f17, f15
csrrs x14, fflags, x0
fmin.s f20, f20, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x17, -4
fadd.s f15, f16, f19, rtz
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x14
c.mv x15, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x14, 14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x14, x16
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1109048852621774820 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6990707428513461162 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919047
sw x14, 13(x9)
li x12, 2415919065
lw x17, 6(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 1720
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f14, 0x1.0p-16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x11, 2415919045
c.ld x14, 0(x11)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x14
or x15, x13, x13
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
remw x15, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rdn
csrrs x16, fflags, x0
li x18, 4140462950200094176
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x18
fence.i
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
andi x18, x13, -1324
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrci x13, dpc, 6
li x8, 2415919044
lh x18, 1(x8)
fmv.d.x f19, x20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x19, x16, -1565
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rtz
csrrs x13, fflags, x0
slliw x16, x20, 8
fcvt.lu.s x20, f20, rne
csrrs x13, fflags, x0
li x16, -5056033455218695751
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch1, x16
fence.i
c.srli x15, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x17
fcvt.s.l f13, x14, rup
csrrs x13, fflags, x0
fleq.d x17, f14, f14
csrrs x20, fflags, x0
fcvt.wu.d x15, f13, dyn
csrrs x19, fflags, x0
c.or x13, x14
divw x14, x19, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x13, x19
mulw x19, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -3855029074482480782 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f17, f18, f18
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f18, f16, f17
csrrs x13, fflags, x0
mulhu x16, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7177268710836815063 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5386150624461782504 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919051
lbu x18, 8(x8)
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fcvt.s.l f13, x18, rup
csrrs x20, fflags, x0
srli x14, x14, 30
csrrwi x18, mtval2, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f18, f18, f18, f17, rne
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rdn
csrrs x19, fflags, x0
xor x14, x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 1(x12)
fli.d f15, 8.0
csrrs x16, fflags, x0
c.sub x13, x15
fmadd.s f20, f16, f16, f18, rdn
csrrs x20, fflags, x0
fence.i
fmv.d.x f20, x13
csrrs x16, fflags, x0
fence.i
c.srli x14, 56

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