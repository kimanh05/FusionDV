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
li x13, 0x5218ac7b3e19560b
li x14, 0x7fb2d51836e1763a
li x15, 0xcdff806ddaf99ebf
li x16, 0x1fbf96ba41cc486a
li x17, 0x60a5589df3b67e91
li x18, 0x76f4a8bb67fefecc
li x19, 0xa427387819099150
li x20, 0xc008fd541ab40e42
li x8, 0x5ad1bc6145e6b593
fmv.d.x f13, x8
li x8, 0x3f6df120e8d53f97
fmv.d.x f14, x8
li x8, 0x13b5c83f970f7c7f
fmv.d.x f15, x8
li x8, 0x217163a7dd606ae4
fmv.d.x f16, x8
li x8, 0x969c6cdad22951c3
fmv.d.x f17, x8
li x8, 0x48b515d2ba40567c
fmv.d.x f18, x8
li x8, 0x585bfdfa8ef5d3cd
fmv.d.x f19, x8
li x8, 0x4a801b37dd8c80db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x10806ab8a62d23d6
sd x10, 0(x9)
li x10, 0x7d6501b904bee2bf
sd x10, 8(x9)
li x10, 0xa7b5aff035e0e765
sd x10, 16(x9)
li x10, 0x8712d79c8ecb93f3
sd x10, 24(x9)
li x10, 0xa7e0d7baea004660
sd x10, 32(x9)
li x10, 0x41c6a5f0f9a32ff4
sd x10, 40(x9)
li x10, 0x415178b121e7d8ad
sd x10, 48(x9)
li x10, 0x8eb2dfe0638c8ce4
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3536026535 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2055429540 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add x16, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.subw x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x15
fcvt.d.lu f15, x15, rtz
csrrs x20, fflags, x0
fdiv.d f13, f19, f18, rtz
csrrs x17, fflags, x0
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x8)
fminm.d f20, f13, f15
csrrs x17, fflags, x0
remu x18, x13, x20
mulhu x17, x19, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rne
csrrs x17, fflags, x0
froundnx.s f15, f15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
remw x17, x16, x19
c.subw x13, x13
li x2, 2415919042
c.swsp x19, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, -2
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x18
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 10(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 11(x10)
sllw x18, x20, x17
c.lui x16, 0xffff1
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x9)
csrrs x20, fflags, x0
fadd.s f15, f19, f13, rup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fminm.d f17, f15, f17
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 5(x10)
fmin.s f18, f18, f17
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x14, x16, 55
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -1314
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f13, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x19, fflags, 4
mulh x18, x19, x16
c.slli x15, 39
li x9, 2415919057
lwu x17, 12(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1140863188
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, dcsr, x19
fnmadd.s f19, f20, f14, f16, rmm
csrrs x13, fflags, x0
fsgnj.s f17, f16, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
remw x20, x18, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x15
fmsub.d f16, f18, f18, f16, rmm
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
addw x20, x14, x18
fltq.s x18, f14, f14
csrrs x15, fflags, x0
csrrci x19, cycle, 9
fence iw, i
fnmsub.d f20, f20, f13, f13, dyn
csrrs x20, fflags, x0
c.sub x13, x14
fence.i
c.sub x14, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1390693770 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2691855456 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f13, x17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f14, f13, f16, rdn
csrrs x14, fflags, x0
fence.i
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 15(x9)
fround.s f14, f14, dyn
csrrs x13, fflags, x0
fcvt.s.l f17, x19, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919068
lwu x20, 14(x9)
addi x17, x15, -1419
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x19, 706
c.slli x16, 63
fence.i
div x20, x18, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
li x10, 2415919051
sb x15, 3(x10)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x14
fence.i
li x9, 2415919062
c.lw x13, 4(x9)
csrrwi x19, time, 9
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7648002849228091739 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8832928175379818572 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15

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