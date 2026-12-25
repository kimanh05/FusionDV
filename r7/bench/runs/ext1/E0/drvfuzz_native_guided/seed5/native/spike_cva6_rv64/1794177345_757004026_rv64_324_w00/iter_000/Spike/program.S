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
li x13, 0x79bd183ae2d9242c
li x14, 0xe9a1e4faa9be6cad
li x15, 0x1bd5930ed133613a
li x16, 0xbff375102aad1724
li x17, 0xea29bffe2beef4aa
li x18, 0xfe1bb3014ca05147
li x19, 0x4807a8a662c14963
li x20, 0xf23be16c8f70c7ba
li x8, 0x1e974df33be830cc
fmv.d.x f13, x8
li x8, 0x83a1ab31ada42247
fmv.d.x f14, x8
li x8, 0x6ab8c422b251ffe5
fmv.d.x f15, x8
li x8, 0x4f95117473b38ea5
fmv.d.x f16, x8
li x8, 0xbf275af0701b95bd
fmv.d.x f17, x8
li x8, 0xb9c581689e47a3ec
fmv.d.x f18, x8
li x8, 0xd7168d773c55de9a
fmv.d.x f19, x8
li x8, 0x6b2e3030e06a82d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x42bbb6487aefbf28
sd x10, 0(x9)
li x10, 0xa5954e8c9dfd98f0
sd x10, 8(x9)
li x10, 0x17cd1bcff30f627d
sd x10, 16(x9)
li x10, 0xb16f0a7af9b9adc0
sd x10, 24(x9)
li x10, 0xb15ab8cac28219f1
sd x10, 32(x9)
li x10, 0x7f859765e2a008b1
sd x10, 40(x9)
li x10, 0xa6eae9b9d55ebc29
sd x10, 48(x9)
li x10, 0x348227eabd0da1b8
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
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f19, f18, f14
csrrs x16, fflags, x0
fence.i
fence.i
fminm.d f15, f13, f15
csrrs x18, fflags, x0
fsgnjn.s f14, f16, f20
csrrs x17, fflags, x0
fmv.x.d x13, f19
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x15
remw x14, x18, x16
fsgnjx.s f19, f15, f17
csrrs x20, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
addw x15, x19, x16
c.addi x15, -21
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 21
div x14, x15, x15
fli.d f18, 0.75
csrrs x13, fflags, x0
fmv.w.x f18, x19
csrrs x17, fflags, x0
sra x16, x20, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x17
fcvt.lu.d x15, f17, rdn
csrrs x13, fflags, x0
li x14, 2668628339398438622
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, time, x14
c.nop
fence.i
fle.s x15, f19, f20
csrrs x17, fflags, x0
fcvt.s.lu f14, x17, rtz
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x15, 1623
li x9, 2415919048
sb x18, 1(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
fcvt.d.w f18, x19
csrrs x18, fflags, x0
fadd.s f18, f17, f13, dyn
csrrs x13, fflags, x0
fsgnjx.d f18, f15, f14
csrrs x18, fflags, x0
or x16, x20, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 20
fcvt.w.d x13, f15, dyn
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 16(x12)
fmaxm.s f16, f13, f14
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x20
li x10, 2415919048
sb x19, 1(x10)
li x10, 2415919041
flw f19, 11(x10)
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 629
csrrsi x19, dscratch0, 13
csrrci x19, mscratch, 18
fence.i
c.addw x13, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x13, x18, x16
mulhu x14, x18, x16
fltq.s x13, f15, f16
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2802746600 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3850046958 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
div x16, x14, x19
fli.d f15, 128.0
csrrs x18, fflags, x0
li x8, 2415919045
lhu x15, 11(x8)
fmv.x.d x20, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x14
fcvt.l.d x16, f13, rup
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
fcvt.d.lu f15, x17, rtz
csrrs x17, fflags, x0
srai x19, x17, 19
div x19, x13, x18
c.srli x14, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f19, f14, f14
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 1(x9)
fsgnjx.s f20, f14, f13
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x15
fmul.d f14, f18, f14, dyn
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x15
fence.tso
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x15, -15
li x2, 2415919040
c.swsp x15, 12(sp)
or x16, x13, x18
fsub.d f17, f19, f20, rdn
csrrs x17, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fnmsub.d f19, f18, f18, f16, dyn
csrrs x15, fflags, x0
flt.d x17, f17, f13
csrrs x16, fflags, x0
fence.i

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