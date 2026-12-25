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
li x13, 0x6b67915e5f9b82c4
li x14, 0x2ffa4524ccb04b47
li x15, 0xb6d3b36b8de6b68f
li x16, 0x675efaa92d35df74
li x17, 0x58b26b555e900cdf
li x18, 0xb74a2d44e1dae325
li x19, 0x7c0ede2504547dc8
li x20, 0x598d9de6f28f24ea
li x8, 0xd77a888d251f90f2
fmv.d.x f13, x8
li x8, 0xd49ef6ff7fbcf55a
fmv.d.x f14, x8
li x8, 0xd5e0350ffff0b8fd
fmv.d.x f15, x8
li x8, 0x35a430ec08e57542
fmv.d.x f16, x8
li x8, 0xbc5ab4776a30a6ab
fmv.d.x f17, x8
li x8, 0x991022cac2e55892
fmv.d.x f18, x8
li x8, 0xe8ca4d7b0208950
fmv.d.x f19, x8
li x8, 0xbda3c434b965dd49
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb29ca33832ec662
sd x10, 0(x9)
li x10, 0xf874287292a7108c
sd x10, 8(x9)
li x10, 0xf6524767b96fb29e
sd x10, 16(x9)
li x10, 0x2dcc5eff2306c0f8
sd x10, 24(x9)
li x10, 0x24fa1a5b10b9bd1c
sd x10, 32(x9)
li x10, 0x50b4008c52c46b7f
sd x10, 40(x9)
li x10, 0x840508d113b231c2
sd x10, 48(x9)
li x10, 0xdf30a8c7f76cf4c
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
flt.d x19, f13, f16
csrrs x17, fflags, x0
c.srli x15, 17
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 10(x11)
fence.i
fmsub.d f20, f16, f13, f13, rtz
csrrs x17, fflags, x0
and x14, x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, -3
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x18, x20, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fsqrt.d f15, f15, rtz
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x12)
fence.i
remw x14, x18, x19
li x11, 2415919046
lh x15, 0(x11)
rem x20, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x17
slli x19, x15, 15
csrrwi x18, mtval, 19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f13, f18, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f20, f18, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x18, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x20, f17, rdn
csrrs x19, fflags, x0
fcvt.s.l f13, x13, rdn
csrrs x20, fflags, x0
fnmadd.d f14, f14, f20, f16, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrsi x18, mtval, 18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x16, -7188749717100983643
csrrc x17, dscratch0, x16
li x10, 2415919037
sh x14, 13(x10)
srai x20, x18, 17
fcvt.s.d f17, f15, rmm
csrrs x18, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919067
c.lwsp x15, 0(sp)
fcvt.lu.s x17, f20, rtz
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x14, x20
fmaxm.s f15, f20, f13
csrrs x14, fflags, x0
c.ebreak
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x11)
c.ebreak
fence.i
fence.i
fdiv.d f16, f17, f13, rne
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, rtz
csrrs x15, fflags, x0
sllw x19, x15, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x20
fence iorw, ior
fcvt.l.d x16, f13, rup
csrrs x19, fflags, x0
fcvt.w.d x17, f13, rmm
csrrs x16, fflags, x0
remu x16, x20, x17
fmul.d f16, f16, f19, rmm
csrrs x16, fflags, x0
froundnx.s f19, f16, rdn
csrrs x17, fflags, x0
addiw x18, x20, -1487
divw x18, x19, x17
fle.d x14, f13, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fnmadd.s f15, f13, f13, f17, dyn
csrrs x14, fflags, x0
fminm.d f18, f18, f13
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 32
csrrw x14, fcsr, x18
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x19, -184
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x13
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 13(x8)
addiw x13, x18, 1531
fnmadd.s f18, f15, f19, f15, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x19, dscratch0, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6280850051824163090 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4811295491046243295 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f13, rdn # Post data-sensitive cleanup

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