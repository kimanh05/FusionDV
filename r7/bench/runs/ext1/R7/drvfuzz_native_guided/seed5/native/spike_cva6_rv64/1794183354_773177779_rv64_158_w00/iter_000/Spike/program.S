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
li x13, 0x806a4cd8f7296322
li x14, 0xb75cefcb9205fa44
li x15, 0xd31c3adddaeaba89
li x16, 0xa0609331bb824f56
li x17, 0x9ada84b7e2dba55e
li x18, 0x1ebd57c6a30335cc
li x19, 0x931f41212994e295
li x20, 0x4e32ef47b215e7c
li x8, 0x4612b79ac923a190
fmv.d.x f13, x8
li x8, 0xb896425dce339d99
fmv.d.x f14, x8
li x8, 0xe8324fe261909c9a
fmv.d.x f15, x8
li x8, 0x2b11a520d0c44147
fmv.d.x f16, x8
li x8, 0x611856f94f81dcde
fmv.d.x f17, x8
li x8, 0x8eaf807cc691a2d8
fmv.d.x f18, x8
li x8, 0x6baf4e15056ed5b7
fmv.d.x f19, x8
li x8, 0x1ad66122c38640d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x933a117be37b9a7d
sd x10, 0(x9)
li x10, 0xccdd851d039e1c69
sd x10, 8(x9)
li x10, 0xfeada7fd59501113
sd x10, 16(x9)
li x10, 0xadac7b0a0bb31efe
sd x10, 24(x9)
li x10, 0x5b5f6523c3aa427
sd x10, 32(x9)
li x10, 0x1afed21021c0e2c9
sd x10, 40(x9)
li x10, 0x5afcad9e1d643e03
sd x10, 48(x9)
li x10, 0x1eb99c635593654
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fdiv.s f16, f19, f19, rtz
csrrs x19, fflags, x0
li x10, 2415919064
lwu x14, 5(x10)
li x9, 2415919064
c.sd x14, 0(x9)
fmin.d f15, f19, f16
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f20, f18, rtz
csrrs x19, fflags, x0
flt.d x17, f15, f15
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
fli.d f19, 1.25
csrrs x15, fflags, x0
fadd.d f18, f14, f16, dyn
csrrs x18, fflags, x0
fence.i
li x12, 2415919065
c.ld x14, 8(x12)
fence.i
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x20
li x10, 2415919042
sw x15, 7(x10)
fcvt.l.s x14, f16, rdn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x17
fsgnj.d f18, f19, f14
csrrs x14, fflags, x0
fence.i
fmax.d f13, f13, f17
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x15, 1039
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x18
li x10, 2415919066
sd x16, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
fence.i
fence.i
flt.s x19, f19, f15
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x15, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x16
mul x20, x13, x15
div x13, x18, x17
c.li x20, 23
li x10, 2415919060
sh x18, 15(x10)
li x12, 2415919064
c.lw x13, 4(x12)
fleq.s x14, f20, f19
csrrs x18, fflags, x0
andi x14, x15, -1454
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 5(x9)
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
divw x18, x18, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
remw x17, x20, x19
fcvt.s.d f14, f13, rne
csrrs x18, fflags, x0
fnmadd.s f14, f15, f15, f14, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.mv x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f20, f14, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
li x8, 2415919032
ld x20, 16(x8)
c.subw x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
or x18, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2738752031349156910
csrrw x18, time, x19
c.slli x17, 38
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919058
lw x17, 13(x8)
fltq.s x19, f16, f15
csrrs x19, fflags, x0
fmv.x.d x19, f16
csrrs x17, fflags, x0
fmaxm.d f17, f19, f16
csrrs x20, fflags, x0
fcvt.w.s x16, f17, dyn
csrrs x14, fflags, x0
fcvt.s.wu f17, x16, rmm
csrrs x17, fflags, x0
fmsub.s f20, f17, f13, f13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x16, f13, f16
csrrs x13, fflags, x0
c.addi x20, -23
fcvt.s.lu f20, x18, rup
csrrs x19, fflags, x0
mul x16, x20, x18
fmadd.s f18, f18, f18, f13, rtz
csrrs x17, fflags, x0
mulh x15, x13, x13
mulhu x20, x19, x14
li x8, 2415919070
c.sw x13, 8(x8)
div x20, x13, x15
flt.s x15, f20, f13
csrrs x18, fflags, x0
c.li x16, 11
sltiu x17, x13, 1121
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x18
fleq.d x18, f14, f19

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