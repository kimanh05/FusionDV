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
li x13, 0x5e270824333b25bd
li x14, 0xd13e50de9a07f008
li x15, 0x23416c40704baf01
li x16, 0x2927fb7cf725fd41
li x17, 0x653f0263137fa22b
li x18, 0xb73fbec9ae691b16
li x19, 0x2f0c45a5dce4ee6a
li x20, 0xf21cfd572a4c0cab
li x8, 0xf8297b7939830069
fmv.d.x f13, x8
li x8, 0xe799832eb998be6f
fmv.d.x f14, x8
li x8, 0xed99e1abf477f19e
fmv.d.x f15, x8
li x8, 0xf29a282fc755341a
fmv.d.x f16, x8
li x8, 0xe9130fcd071827e7
fmv.d.x f17, x8
li x8, 0xad4baac4b4a37956
fmv.d.x f18, x8
li x8, 0x9f372bb62f09ddaa
fmv.d.x f19, x8
li x8, 0x850187c926f486a2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4ad2beeab90aceea
sd x10, 0(x9)
li x10, 0xaced5d577c1d6dfd
sd x10, 8(x9)
li x10, 0xdd1f13b5c99b0436
sd x10, 16(x9)
li x10, 0xe9717aa0342c3bb1
sd x10, 24(x9)
li x10, 0xa9008dcdce1815e4
sd x10, 32(x9)
li x10, 0x3751f1c81d4a8306
sd x10, 40(x9)
li x10, 0xe7d2d6813a3bcbcc
sd x10, 48(x9)
li x10, 0xf7492cf6d87344fd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.nop
sllw x16, x15, x20
fence.tso
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 27
c.mv x17, x13
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1497878817 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4128123499 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x18, 417792
li x2, 2415919049
c.ldsp x15, 16(sp)
fence.i
li x13, 6523712446406254110
csrrc x19, mtval2, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x16, -36
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x17
fsqrt.d f14, f13, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 17
fence.i
mulhu x13, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x18, -2018
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 17
divuw x20, x19, x13
fround.d f19, f17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.wu f19, x15
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x13, dscratch0, 2
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x13, 43
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x15, f13, dyn
csrrs x20, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919050
ld x15, 3(x8)
flt.s x18, f19, f19
csrrs x15, fflags, x0
fnmadd.s f15, f19, f19, f17, rdn
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 6(x12)
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
or x18, x17, x20
fli.s f19, 0.875
csrrs x20, fflags, x0
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
flt.s x18, f14, f20
csrrs x16, fflags, x0
fcvt.d.lu f16, x16, rup
csrrs x14, fflags, x0
fmaxm.d f17, f20, f16
csrrs x18, fflags, x0
fence.i
fli.s f19, 0x1.0p-4
csrrs x19, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x15, x16, 36
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f19, f14, f14
csrrs x14, fflags, x0
c.li x13, -9
fround.d f18, f20, rdn
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x14, fflags, x0
fsub.d f14, f16, f17, rup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x15
mulh x15, x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x13, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x17, x20, x14
fence.i
li x11, 2415919039
sw x13, 7(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5909676363189294796 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4135400051102470745 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x14, x15
sra x18, x15, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x18, fflags, x0
fminm.s f18, f16, f18
csrrs x17, fflags, x0
fcvt.wu.s x18, f16, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919066
c.lw x14, 16(x12)
divw x14, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x20, f17, rtz
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 14
fli.s f17, 0.3125
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3281157657 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x19, f13, f19
csrrs x13, fflags, x0
fsgnjn.s f18, f14, f18
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x16
or x16, x18, x16
flt.s x18, f17, f13
csrrs x20, fflags, x0
remu x14, x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13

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