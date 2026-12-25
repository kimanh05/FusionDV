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
li x13, 0x77874a49d07b0e26
li x14, 0x647bdf6c900c669a
li x15, 0xf402125c68e6a45c
li x16, 0xd372337551b2f63d
li x17, 0xa8fd3c68b70c6e23
li x18, 0xaffd93a22f511c7a
li x19, 0xbe7a3e08c77cebbd
li x20, 0x72da6b1b1d00bbf5
li x8, 0xbc580441e785538
fmv.d.x f13, x8
li x8, 0xe5d1fb0ea9375250
fmv.d.x f14, x8
li x8, 0x1cf55ff0568442b8
fmv.d.x f15, x8
li x8, 0x871c9bc31a37001b
fmv.d.x f16, x8
li x8, 0xfadbc028f7758a24
fmv.d.x f17, x8
li x8, 0xc9b7a07738b8e026
fmv.d.x f18, x8
li x8, 0x56ba2277777a6fb9
fmv.d.x f19, x8
li x8, 0xb5e9d53568cfd035
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe4e8f03cde8da2bc
sd x10, 0(x9)
li x10, 0x70071dfd5c35efa3
sd x10, 8(x9)
li x10, 0x5836c7358b8417fa
sd x10, 16(x9)
li x10, 0x4559eafa7688db8f
sd x10, 24(x9)
li x10, 0x81fa68b04b640bbc
sd x10, 32(x9)
li x10, 0x80ec88cc2a75b5d4
sd x10, 40(x9)
li x10, 0x52dbce6e1e8285cd
sd x10, 48(x9)
li x10, 0x591d779a49bc08d0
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x20, -1
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f20, f18, f16, dyn
csrrs x14, fflags, x0
c.slli x15, 37
fsgnjx.d f15, f15, f15
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, -4
fence.i
c.srai x14, 22
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x19, x20, x17
fence.i
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 10(x11)
csrrs x19, fflags, x0
ori x19, x14, -1270
div x19, x17, x20
c.addw x13, x15
sltiu x14, x18, -261
li x11, 2415919046
fld f13, 8(x11)
csrrs x17, fflags, x0
fleq.s x18, f14, f15
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rtz
csrrs x18, fflags, x0
xori x19, x17, 91
fcvt.l.d x14, f18, rup
csrrs x13, fflags, x0
lui x13, 118784
c.li x15, -20
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x16, x19
sraw x16, x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fleq.d x13, f18, f16
csrrs x14, fflags, x0
div x20, x18, x13
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 10(x11)
csrrs x16, fflags, x0
div x19, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919052
fld f18, 0(x10)
csrrs x18, fflags, x0
fence.i
fcvt.d.s f17, f13
csrrs x13, fflags, x0
mulw x18, x19, x18
li x11, 2415919064
c.sd x14, 16(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x16, x17
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x10)
li x8, 2415919033
lh x18, 14(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919060
c.sdsp x16, 0(sp)
sllw x13, x17, x17
slliw x19, x13, 13
fence.i
fround.s f15, f14, dyn
csrrs x15, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, dyn
csrrs x15, fflags, x0
fcvt.d.l f15, x20, rup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x20, f20, f13
csrrs x16, fflags, x0
lui x16, 741376
c.nop
c.mv x13, x19
li x2, 2415919064
c.sdsp x13, 0(sp)
fence.i
srl x16, x15, x14
fsgnjx.d f18, f14, f14
csrrs x17, fflags, x0
fleq.d x20, f14, f17
csrrs x15, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 13(x8)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x13, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2814155848 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4161699975 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, dyn
csrrs x19, fflags, x0
li x11, 2415919038
lb x15, 0(x11)
fle.d x16, f15, f13
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x16
fminm.s f20, f17, f18
csrrs x14, fflags, x0
feq.s x17, f14, f17
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.xor x15, x13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x15
li x15, -7182394657376848162
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x15
fsgnjx.d f13, f18, f15
csrrs x18, fflags, x0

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