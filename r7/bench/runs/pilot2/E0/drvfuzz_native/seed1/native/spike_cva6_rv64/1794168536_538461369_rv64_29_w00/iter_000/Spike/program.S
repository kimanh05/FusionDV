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
li x13, 0x137f74d14892a0d0
li x14, 0x87796d380f94b792
li x15, 0xe7cef0b116587db0
li x16, 0xe4bb4b5c903d2f41
li x17, 0x71a8ab5ee9763c13
li x18, 0x493272faf7c0f936
li x19, 0xd21d9dd87984ab2
li x20, 0x5e856ea8099dc43f
li x8, 0x667969b4be1ad318
fmv.d.x f13, x8
li x8, 0x9437acd738f0eb79
fmv.d.x f14, x8
li x8, 0x9700ed7f7edc5ea6
fmv.d.x f15, x8
li x8, 0x13ece6bc0ee0b952
fmv.d.x f16, x8
li x8, 0x1ed2d163e386c49
fmv.d.x f17, x8
li x8, 0x94bdce7b07dfc7ac
fmv.d.x f18, x8
li x8, 0xbef67b683a020c96
fmv.d.x f19, x8
li x8, 0x5da8414bc24e074c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x84a14897cd754271
sd x10, 0(x9)
li x10, 0xf6996dbd532dcce6
sd x10, 8(x9)
li x10, 0xc45dcd6a7ff35930
sd x10, 16(x9)
li x10, 0x16a250fc1574e0dd
sd x10, 24(x9)
li x10, 0x8da24bc6906a64d7
sd x10, 32(x9)
li x10, 0x72549d56ea87cb6a
sd x10, 40(x9)
li x10, 0x5c28355613015000
sd x10, 48(x9)
li x10, 0xa9f8d5d7e478643b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.xor x14, x15
fmaxm.d f16, f18, f17
csrrs x16, fflags, x0
mul x17, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f17, f14, f19
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8655543493518596125 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6200925600566896779 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fdiv.s f14, f19, f13, dyn
csrrs x19, fflags, x0
c.xor x13, x14
div x20, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x13
li x18, -1945240395624492600
csrrs x15, dscratch0, x18
li x12, 2415919065
lhu x18, 9(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
addiw x18, x20, -1628
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.s x17, f16, dyn
csrrs x16, fflags, x0
csrrci x17, time, 8
fadd.d f19, f19, f20, rmm
csrrs x17, fflags, x0
fcvt.wu.d x20, f14, rmm
csrrs x16, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 14(x9)
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x20, x20
addiw x13, x17, -1214
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
mulhsu x17, x16, x16
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x20, x17, 29
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x13, x17, 698
li x18, 1091088344
csrrc x16, dcsr, x18
fcvt.d.lu f16, x13, rtz
csrrs x20, fflags, x0
fence.i
csrrci x17, mscratch, 3
mulhsu x18, x13, x14
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x12)
li x11, 2415919037
fld f15, 13(x11)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 6
li x14, 6503672578645060953
csrrs x18, cycle, x14
fence.i
fmax.s f17, f18, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f20, f15, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x19
feq.s x16, f15, f20
csrrs x15, fflags, x0
c.and x15, x14
li x13, 1107506240
csrrc x16, dcsr, x13
fcvt.d.l f13, x19, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x18, f15, rup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rne
csrrs x17, fflags, x0
li x15, -3210068235824410619
csrrw x20, instret, x15
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x19
flt.s x13, f16, f16
csrrs x18, fflags, x0
fence.tso
fence.i
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x14
fence.i
froundnx.s f13, f14, rne
csrrs x20, fflags, x0
li x12, 2415919051
lhu x14, 14(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x13
li x19, 4673473472997665685
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, time, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x18
fcvt.d.s f16, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919058
c.sw x14, 16(x10)
li x14, -6502737429273439250
csrrc x13, instret, x14
fsqrt.d f17, f15, rdn
csrrs x17, fflags, x0
li x8, 2415919062
c.sw x15, 8(x8)
fltq.d x14, f19, f15
csrrs x15, fflags, x0
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
flt.d x14, f16, f13
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x18, x20, 22
rem x14, x13, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x17
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x8)
fli.s f16, 0.625
csrrs x15, fflags, x0
mulhsu x18, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x13, 1512
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 9(x9)
csrrs x13, fflags, x0
slli x20, x19, 49
c.lui x17, 0xffff7
fence.i
fcvt.d.w f19, x19
csrrs x20, fflags, x0
c.or x13, x14
fsgnjn.s f20, f18, f20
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