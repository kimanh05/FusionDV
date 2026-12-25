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
li x13, 0x7ad4d721fb6c3ee4
li x14, 0x980f86f31f4ff152
li x15, 0xbb07eafe3c94385f
li x16, 0x2dd20ebe368955fc
li x17, 0x11c55282cefb90b4
li x18, 0xa8936fdf288a8642
li x19, 0xc8b0e93390866244
li x20, 0x60c6c9807a9ba7b6
li x8, 0xd309de9f91f5cf89
fmv.d.x f13, x8
li x8, 0x239a2ffaf0c47ab7
fmv.d.x f14, x8
li x8, 0x8b7a18d70265720d
fmv.d.x f15, x8
li x8, 0xa0ad11548b032c5b
fmv.d.x f16, x8
li x8, 0x1f91f04ca7776bcd
fmv.d.x f17, x8
li x8, 0x821ddf5f4616a3b7
fmv.d.x f18, x8
li x8, 0x202eed53f5315404
fmv.d.x f19, x8
li x8, 0xf6c8305aa670ca55
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x646645c451eb7661
sd x10, 0(x9)
li x10, 0xe100de88e38e174a
sd x10, 8(x9)
li x10, 0xe18e371be103fe9f
sd x10, 16(x9)
li x10, 0x62c19b538a5b6f04
sd x10, 24(x9)
li x10, 0x135d58f85207eb
sd x10, 32(x9)
li x10, 0xeeaeed399494d9d
sd x10, 40(x9)
li x10, 0xd38a0622599a849f
sd x10, 48(x9)
li x10, 0xaebd80f99ed56cf4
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
fcvt.wu.d x14, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f18, f13, f19, dyn
csrrs x13, fflags, x0
srli x14, x20, 39
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x20, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulhu x16, x18, x16
fminm.d f19, f19, f15
csrrs x13, fflags, x0
remuw x16, x19, x17
csrrci x18, mcause, 23
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x15, 1616
li x20, -9223372036854775790
csrrw x16, mcause, x20
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x8)
li x8, 2415919059
sd x15, 4(x8)
sub x14, x18, x15
fleq.s x20, f18, f19
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x13
c.li x17, -32
fle.s x17, f19, f19
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x17
fle.s x14, f20, f19
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, -1046
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x17, x19
fleq.s x19, f16, f14
csrrs x20, fflags, x0
fclass.d x14, f13
csrrs x14, fflags, x0
feq.s x19, f17, f16
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919063
fld f14, 6(x10)
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x18, x17
fence.i
divw x19, x17, x17
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x20
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 11(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 4
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x15
c.andi x13, 8
c.addi x17, 11
fence.i
divw x13, x13, x20
c.addi16sp sp, 16
fadd.s f15, f17, f20, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919040
fsd f17, 16(x9)
csrrs x19, fflags, x0
fence.i
fsub.s f16, f20, f19, dyn
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, -32
fence.i
remw x19, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x9)
fminm.d f15, f20, f15
csrrs x16, fflags, x0
rem x17, x15, x20
fence.i
li x12, 2415919062
c.lw x14, 8(x12)
li x9, 2415919071
sh x16, 15(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rup
csrrs x18, fflags, x0
srlw x15, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1794731227702377196 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 907385660318715139 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 918
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.s x17, f18, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919040
fsw f16, 15(x12)
csrrs x16, fflags, x0
csrrsi x18, fcsr, 18
c.ebreak
c.addw x14, x14
csrrsi x18, dscratch0, 2
divuw x18, x14, x19
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 14(x10)
li x11, 2415919058
lw x15, 2(x11)
csrrwi x18, mtval2, 28
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x16
fsub.d f14, f18, f17, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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