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
li x13, 0x3ca3da6ed3c35a01
li x14, 0x5b2c2c43f01cd77c
li x15, 0x37e04bdb1f4deb5c
li x16, 0x32119d30342bee60
li x17, 0x651b083c4a85ec58
li x18, 0xf6f3f5baffb62b0e
li x19, 0xb8987f078a43e9f7
li x20, 0xacae91db8d214e97
li x8, 0xd0733bff6e01bc82
fmv.d.x f13, x8
li x8, 0x9dee41a5dfa9780f
fmv.d.x f14, x8
li x8, 0x36d8b73873fd7ac8
fmv.d.x f15, x8
li x8, 0x51f4d2c4bd244558
fmv.d.x f16, x8
li x8, 0xfbf05c690e7df612
fmv.d.x f17, x8
li x8, 0xa6a0af5c161eb5ac
fmv.d.x f18, x8
li x8, 0xf0fa09f9667ecdba
fmv.d.x f19, x8
li x8, 0x52292628980d0210
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x709839424fe20e
sd x10, 0(x9)
li x10, 0x77450dfc08da81
sd x10, 8(x9)
li x10, 0xd296c74bc8203167
sd x10, 16(x9)
li x10, 0x982ca7f321233677
sd x10, 24(x9)
li x10, 0x6bf0c125b82bb272
sd x10, 32(x9)
li x10, 0x8cf21a4d5b64f038
sd x10, 40(x9)
li x10, 0x56f49de8af6a2947
sd x10, 48(x9)
li x10, 0x54025efca8d82a85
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
fsgnj.d f14, f16, f13
csrrs x16, fflags, x0
fminm.s f16, f19, f20
csrrs x15, fflags, x0
fence.i
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x15
or x16, x16, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 23
sltu x14, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6443704072186674774
csrrc x13, dscratch0, x14
fleq.d x18, f18, f18
csrrs x18, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x18, x15, 50
fcvt.s.lu f13, x17, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x20, x14, -1384
divw x18, x16, x14
fsgnj.d f14, f17, f16
csrrs x16, fflags, x0
li x13, 3719283461194132568
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch0, x13
li x11, 2415919056
lw x15, 14(x11)
fmv.w.x f15, x13
csrrs x13, fflags, x0
fence.i
div x14, x19, x15
li x9, 2415919064
lbu x13, 16(x9)
c.add x19, x14
div x13, x14, x14
c.and x13, x14
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x14, x19, x15
fclass.s x19, f18
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 4443699064141472780
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x15
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
or x19, x13, x15
slti x20, x13, -1509
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1067185413 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2549448579 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x16
fltq.d x18, f17, f18
csrrs x19, fflags, x0
mulhsu x15, x18, x17
fcvt.wu.s x17, f20, rtz
csrrs x16, fflags, x0
lui x17, 552960
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x16, x15, 10
flt.d x20, f17, f15
csrrs x14, fflags, x0
sraw x19, x13, x18
fmadd.d f17, f16, f16, f17, rne
csrrs x14, fflags, x0
fli.d f16, 0x1.0p-3
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rtz
csrrs x17, fflags, x0
c.li x18, 28
fcvt.d.wu f15, x16
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rne
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x17
lui x18, 438272
li x9, 2415919060
c.lw x14, 0(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x15, 39
fsgnjx.d f19, f14, f13
csrrs x17, fflags, x0
fmsub.s f16, f20, f17, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x18, fcsr, 13
li x2, 2415919048
c.swsp x15, 4(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x9, 2415919052
lbu x19, 3(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x13, x18, x16
csrrsi x18, mscratch, 17
fence.i
fmv.w.x f16, x17
csrrs x19, fflags, x0
fmsub.s f14, f13, f17, f13, rmm
csrrs x19, fflags, x0
fence.i
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x19
c.andi x14, -22
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x18, fflags, x0
fleq.s x14, f16, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.mv x18, x20
fcvt.wu.d x16, f17, rmm
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
fcvt.wu.d x20, f16, rup
csrrs x14, fflags, x0
csrrwi x15, dcsr, 5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 6(x11)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x12)
csrrs x19, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 6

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