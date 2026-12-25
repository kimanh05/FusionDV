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
li x13, 0xae90ab894d7c5563
li x14, 0x2c2780b86134625e
li x15, 0xe9d30156ee57e65b
li x16, 0x7622b3cbb7c4793f
li x17, 0xe41f409d51367943
li x18, 0xfdc57d021515a61e
li x19, 0xbe89c4116e6a4161
li x20, 0xfb49382956413cb5
li x8, 0x90d1f3f3572cc670
fmv.d.x f13, x8
li x8, 0xc99d76ff82fde8fb
fmv.d.x f14, x8
li x8, 0xe2e8cd9456a56690
fmv.d.x f15, x8
li x8, 0x9d989c117a918202
fmv.d.x f16, x8
li x8, 0xdb8e74670c73dfc8
fmv.d.x f17, x8
li x8, 0x79655df3b8d776e1
fmv.d.x f18, x8
li x8, 0x68fae3731dcd49d8
fmv.d.x f19, x8
li x8, 0x690c4dba9ce31011
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x988cb057e1477e8
sd x10, 0(x9)
li x10, 0x840a202cea4fb0
sd x10, 8(x9)
li x10, 0xc5879cd8e1b09776
sd x10, 16(x9)
li x10, 0xcae65dc86a05edaa
sd x10, 24(x9)
li x10, 0x3bda4bc578f2c012
sd x10, 32(x9)
li x10, 0xa24a211443d0c607
sd x10, 40(x9)
li x10, 0xf51304e421938700
sd x10, 48(x9)
li x10, 0xe429e71214bf26b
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
fround.s f19, f18, rne
csrrs x19, fflags, x0
fcvt.l.s x13, f18, rtz
csrrs x17, fflags, x0
c.xor x15, x13
fadd.d f13, f18, f20, rmm
csrrs x16, fflags, x0
mulw x19, x16, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fcvt.w.s x18, f15, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x17, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919062
lb x20, 15(x8)
fence.i
c.addiw x18, 10
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 16(x11)
fcvt.s.lu f19, x16, rup
csrrs x20, fflags, x0
fcvt.w.d x19, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 12(x12)
fcvt.d.wu f17, x19
csrrs x13, fflags, x0
addi x17, x16, 626
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x18, x13, x16
fsgnjn.s f15, f18, f18
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x20, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x20
remw x18, x17, x15
sltu x20, x17, x19
c.lui x15, 0x3
fence.i
fmaxm.s f18, f20, f20
csrrs x13, fflags, x0
li x12, 2415919063
lwu x16, 6(x12)
remw x14, x20, x14
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 13(x8)
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x15
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
flt.s x17, f14, f18
csrrs x17, fflags, x0
c.andi x14, 29
fcvt.lu.d x15, f14, rne
csrrs x18, fflags, x0
c.addi16sp sp, 16
fleq.s x17, f19, f20
csrrs x16, fflags, x0
li x2, 2415919033
c.swsp x17, 0(sp)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
fcvt.s.w f18, x19, rne
csrrs x17, fflags, x0
li x2, 2415919055
c.swsp x16, 16(sp)
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
fcvt.l.d x13, f13, rne
csrrs x15, fflags, x0
mulh x20, x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 0
feq.d x20, f16, f16
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x20, x13, x18
c.lui x19, 0x4
slliw x16, x16, 16
fmsub.s f13, f20, f20, f20, rdn
csrrs x14, fflags, x0
li x12, 2415919072
lh x14, 7(x12)
li x18, 994293602904731133
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rtz
csrrs x18, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x16, fflags, x0
fcvt.d.wu f18, x13
csrrs x14, fflags, x0
sltiu x15, x18, -986
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x13
fence.i
fence.i
fminm.d f17, f19, f18
csrrs x20, fflags, x0
flt.d x18, f17, f19
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f14, f13, f16, rup
csrrs x18, fflags, x0
fclass.d x15, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1025
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 5
fence.i
remuw x20, x20, x14
fmv.w.x f16, x16
csrrs x15, fflags, x0
c.srai x14, 41
sltiu x17, x15, -1248
fence.i
c.addw x13, x14
csrrci x16, fcsr, 28
srai x18, x13, 48
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 8(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 3
fmsub.s f15, f19, f15, f14, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x13
li x9, 2415919067
ld x16, 14(x9)
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x19
fltq.d x15, f17, f15
csrrs x16, fflags, x0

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