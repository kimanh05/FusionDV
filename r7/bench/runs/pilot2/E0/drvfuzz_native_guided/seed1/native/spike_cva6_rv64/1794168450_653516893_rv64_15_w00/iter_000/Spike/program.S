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
li x13, 0x6956bcaa12fa00e4
li x14, 0x3e2568158de87815
li x15, 0x7e37a997fb8ae94d
li x16, 0x35b5a27d4c320662
li x17, 0xd4318cae88d42ef5
li x18, 0xc037df98443614eb
li x19, 0xe8b102a2d81ae7d2
li x20, 0xefb1297c312f4398
li x8, 0xec5a364849c8c46d
fmv.d.x f13, x8
li x8, 0x818f04ca1bfbc050
fmv.d.x f14, x8
li x8, 0xbcbea9b5d93fecda
fmv.d.x f15, x8
li x8, 0x403d0a515f01d12a
fmv.d.x f16, x8
li x8, 0x44e4c5480d42e00c
fmv.d.x f17, x8
li x8, 0x44543e348167b0f0
fmv.d.x f18, x8
li x8, 0xb397cd6b53ef287e
fmv.d.x f19, x8
li x8, 0xaf3a3377f12efcd4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x49f07c3d8e270027
sd x10, 0(x9)
li x10, 0x8299fcacdd6222
sd x10, 8(x9)
li x10, 0x8c60eb7426ae7e4e
sd x10, 16(x9)
li x10, 0x685737ff7dfe4396
sd x10, 24(x9)
li x10, 0x793663c17753c8cf
sd x10, 32(x9)
li x10, 0x6acb5d20deaea
sd x10, 40(x9)
li x10, 0x5b07fa6a254f3784
sd x10, 48(x9)
li x10, 0xba03b8c17afbcba5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x12, 2415919056
lw x14, 0(x12)
flt.d x15, f16, f14
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fmsub.s f20, f13, f13, f17, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sll x14, x16, x15
lui x20, 417792
c.addi x18, -3
fminm.d f20, f15, f14
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fnmadd.d f17, f16, f18, f15, dyn
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x15, x20, -81
mulw x17, x15, x18
mul x18, x14, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x13, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x13, 32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f14, f16, f19
csrrs x13, fflags, x0
divuw x17, x17, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -3809379606286115563
csrrc x14, mtval2, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f20, -1.0
csrrs x14, fflags, x0
fnmadd.s f18, f17, f20, f14, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x13, x15, x16
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x15
fence.i
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
add x13, x13, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -6
fleq.d x20, f13, f14
csrrs x18, fflags, x0
fmadd.s f17, f13, f18, f19, rdn
csrrs x17, fflags, x0
divu x19, x17, x20
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 16(x11)
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x20, 13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x20
fence.i
fmadd.s f17, f19, f15, f14, dyn
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x19
fmin.d f18, f15, f15
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x15, x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x13, fflags, x0
c.and x15, x15
srl x14, x17, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x18, -14
fmaxm.s f19, f18, f13
csrrs x19, fflags, x0
fcvt.w.d x15, f17, rne
csrrs x13, fflags, x0
fmaxm.s f15, f14, f16
csrrs x20, fflags, x0
c.nop
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1058178098 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2378382308 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
fminm.d f19, f16, f18
csrrs x20, fflags, x0
li x20, 2
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, frm, x20
fmax.d f17, f14, f20
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919040
lbu x14, 16(x8)
fence.i
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x13, 368
c.add x16, x20
fround.s f14, f14, rtz
csrrs x19, fflags, x0
fmul.d f14, f20, f16, rup
csrrs x17, fflags, x0
c.add x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x14, x15
fcvt.wu.d x18, f17, rup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x19, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fle.s x18, f20, f13
csrrs x17, fflags, x0
fcvt.wu.d x19, f20, rdn
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand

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