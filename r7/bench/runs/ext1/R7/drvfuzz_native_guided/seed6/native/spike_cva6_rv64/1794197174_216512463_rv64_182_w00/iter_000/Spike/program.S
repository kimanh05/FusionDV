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
li x13, 0x5d7bf1654cdcd9f2
li x14, 0x1eb3daeb74847a96
li x15, 0x5a012e97ee0961e
li x16, 0x23230f8fae772ca6
li x17, 0x7a94dab9e571c057
li x18, 0xa71f737fdeef0594
li x19, 0xd877bb750c166d0
li x20, 0x9449624249f1527f
li x8, 0x2fe751641068c412
fmv.d.x f13, x8
li x8, 0x1970361f09eac63
fmv.d.x f14, x8
li x8, 0x8c9996cdc5f105f6
fmv.d.x f15, x8
li x8, 0xc568bffdd1839023
fmv.d.x f16, x8
li x8, 0xeff731826bb0e228
fmv.d.x f17, x8
li x8, 0x987372bd5c6ca394
fmv.d.x f18, x8
li x8, 0x8414f0e3042002c8
fmv.d.x f19, x8
li x8, 0x1a8254acdd3c5037
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2f74e9e22ba15f60
sd x10, 0(x9)
li x10, 0x73e1b2099259c14a
sd x10, 8(x9)
li x10, 0x8144e14271d6c4f2
sd x10, 16(x9)
li x10, 0x51724b9919fcb037
sd x10, 24(x9)
li x10, 0xd7b98c5b44c89107
sd x10, 32(x9)
li x10, 0x6394df380f6c17ae
sd x10, 40(x9)
li x10, 0xff24d42566cb48d9
sd x10, 48(x9)
li x10, 0x3985fced013ea2c1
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
froundnx.s f17, f15, dyn
csrrs x13, fflags, x0
div x18, x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x19
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x10, 2415919047
c.sw x15, 4(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x16
fclass.s x15, f13
csrrs x17, fflags, x0
fmaxm.s f14, f19, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x14, 3
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x20, x15
li x8, 2415919072
c.lw x14, 16(x8)
fdiv.d f20, f20, f15, dyn
csrrs x18, fflags, x0
fence.i
fcvt.s.d f17, f17, rtz
csrrs x17, fflags, x0
c.or x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x10)
fcvt.s.d f14, f13, dyn
csrrs x17, fflags, x0
c.subw x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x20, x20, 5
csrrsi x15, dpc, 24
fcvt.s.lu f17, x14, rup
csrrs x20, fflags, x0
c.ebreak
fdiv.s f13, f13, f17, dyn
csrrs x15, fflags, x0
remw x15, x18, x14
divuw x15, x15, x20
rem x13, x14, x13
c.ebreak
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x18
li x19, 7855640367995800593
csrrc x16, instret, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
lui x18, 565248
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f18, f17, f19, f19, rne
csrrs x16, fflags, x0
fadd.d f16, f20, f14, rne
csrrs x20, fflags, x0
fmsub.d f18, f17, f17, f19, rmm
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x19, x16, 46
fli.s f16, 128.0
csrrs x15, fflags, x0
c.addiw x14, 12
c.lui x18, 0xf
xor x13, x16, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
csrrsi x18, dscratch0, 7
divuw x18, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919068
lwu x19, 6(x8)
fcvt.wu.d x19, f14, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f19, x18, rup
csrrs x16, fflags, x0
fence.i
fence.i
srai x15, x19, 22
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x17, 1032
flt.s x15, f20, f20
csrrs x14, fflags, x0
fli.s f14, min
csrrs x15, fflags, x0
fnmadd.d f16, f17, f20, f16, rne
csrrs x16, fflags, x0
c.srli x13, 16
fnmsub.s f13, f15, f15, f14, rne
csrrs x20, fflags, x0
fmsub.d f17, f19, f19, f15, rne
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919039
sw x16, 4(x10)
c.add x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f20, f13, f19
csrrs x16, fflags, x0
sub x20, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f20, f18, f19, dyn
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x18, 1066
csrrsi x13, cycle, 13
fsgnjn.d f14, f20, f14
csrrs x13, fflags, x0
fround.d f18, f20, rdn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919070
fsw f16, 2(x8)
csrrs x16, fflags, x0
c.xor x14, x14
remuw x15, x16, x20
fence.i
fround.s f17, f15, rtz
csrrs x18, fflags, x0
fround.s f13, f14, rne
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x13
c.add x16, x20
li x10, 2415919046
c.sw x13, 0(x10)
mulh x17, x15, x18
fmaxm.d f16, f14, f14
csrrs x16, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x20, x17
c.addi x13, -15
fcvt.d.l f19, x19, dyn
csrrs x14, fflags, x0
xor x17, x20, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x13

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