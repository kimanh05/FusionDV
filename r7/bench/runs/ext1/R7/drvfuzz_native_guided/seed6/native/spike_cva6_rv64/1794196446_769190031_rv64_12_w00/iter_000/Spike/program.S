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
li x13, 0x8bbd96845f6ca1ad
li x14, 0x693f473826694fed
li x15, 0xae4558a147bc39db
li x16, 0x260065db2d6b1bbf
li x17, 0x34939b78f17cba5b
li x18, 0xa84b65d6ce2fda3f
li x19, 0x600bba7bc7987945
li x20, 0xb9698152b4bededb
li x8, 0x1a0933d388747020
fmv.d.x f13, x8
li x8, 0x1c3a68aeaf2d855c
fmv.d.x f14, x8
li x8, 0x3319c10eccbf3df5
fmv.d.x f15, x8
li x8, 0xbd936fb6a7405a33
fmv.d.x f16, x8
li x8, 0x5e32ead777c9272d
fmv.d.x f17, x8
li x8, 0x8320d6f64728879f
fmv.d.x f18, x8
li x8, 0x604e1d2a59669dd
fmv.d.x f19, x8
li x8, 0x644b770f3b2bc156
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4c140f69a35016ea
sd x10, 0(x9)
li x10, 0x3522d8851de57c2f
sd x10, 8(x9)
li x10, 0xf699394d04915cd3
sd x10, 16(x9)
li x10, 0x606fb2878c4cc7b4
sd x10, 24(x9)
li x10, 0xdfaf7b6b0cbb7f6b
sd x10, 32(x9)
li x10, 0x3214ede610f3742a
sd x10, 40(x9)
li x10, 0xd6a54f691fcd867b
sd x10, 48(x9)
li x10, 0x6bbf8629a2e297d3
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
li x2, 2415919057
c.sdsp x15, 0(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x18
remw x15, x20, x17
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
fle.s x16, f13, f16
csrrs x18, fflags, x0
fcvt.wu.d x14, f15, dyn
csrrs x14, fflags, x0
mul x15, x18, x20
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -11
c.andi x15, -12
fence.i
mulh x18, x18, x20
csrrci x16, fflags, 26
li x11, 2415919059
fsw f19, 14(x11)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrci x19, mtval, 11
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x12)
csrrs x19, fflags, x0
fence.i
fsgnj.d f14, f18, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919067
fsw f13, 15(x9)
csrrs x15, fflags, x0
li x18, -2922713562490830438
csrrc x20, mscratch, x18
c.li x14, -23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f18, f18, dyn
csrrs x13, fflags, x0
flt.d x19, f15, f18
csrrs x17, fflags, x0
lui x20, 122880
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvtmod.w.d x17, f17, rtz
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
fence.i
li x8, 2415919063
lwu x14, 9(x8)
c.subw x13, x14
csrrsi x18, mcause, 1
fli.s f19, 65536.0
csrrs x20, fflags, x0
lui x19, 286720
fround.s f14, f20, rup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x17
fleq.s x16, f15, f13
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x17
sltu x14, x14, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x19, x14, x13
and x20, x14, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f14, f16, f19, f20, rtz
csrrs x13, fflags, x0
fcvt.lu.d x14, f16, rdn
csrrs x14, fflags, x0
c.subw x15, x15
c.addi x17, -32
fcvt.d.l f16, x20, rne
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x16, x19, x20
c.subw x14, x15
fnmadd.s f16, f15, f14, f15, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 393216
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fltq.d x17, f13, f15
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x20
li x9, 2415919041
lh x20, 10(x9)
fnmsub.s f19, f20, f13, f18, rmm
csrrs x13, fflags, x0
lui x20, 380928
fmin.d f17, f13, f16
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 4
csrrs x15, frm, x18
fmaxm.d f19, f20, f15
csrrs x14, fflags, x0
fclass.d x18, f20
csrrs x16, fflags, x0
fence.i
c.addiw x16, 22
li x8, 2415919039
ld x15, 12(x8)
fence.i
fmaxm.s f17, f14, f16
csrrs x15, fflags, x0
mulw x16, x19, x20
xor x14, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919061
flw f13, 1(x11)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x10)
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
lui x17, 548864
fmax.s f19, f17, f19
csrrs x17, fflags, x0
li x2, 2415919044
c.sdsp x14, 0(sp)
mul x17, x14, x18
li x2, 2415919069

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