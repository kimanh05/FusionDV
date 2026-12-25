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
li x13, 0xa0c974f3e83aeb5
li x14, 0x216056faad72f07b
li x15, 0x5e7c2ff3be99b946
li x16, 0x32f15c6046862322
li x17, 0xc7e3ea7816d85acd
li x18, 0x1889bc1508c952ab
li x19, 0x88a7128bb26b514
li x20, 0x34ce8c8b529768d
li x8, 0x52a2b88a712064e8
fmv.d.x f13, x8
li x8, 0x2dfaf57f7cc34a3d
fmv.d.x f14, x8
li x8, 0x246ff4cd9a53ef8e
fmv.d.x f15, x8
li x8, 0x8e285470217593d3
fmv.d.x f16, x8
li x8, 0xd4f694fa96655365
fmv.d.x f17, x8
li x8, 0x3b07fa2bedad1c6e
fmv.d.x f18, x8
li x8, 0x91ab19918bc410aa
fmv.d.x f19, x8
li x8, 0x75cc389adb8405a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9c356896e9cefa76
sd x10, 0(x9)
li x10, 0x90170373738a613d
sd x10, 8(x9)
li x10, 0x372c558a02f47382
sd x10, 16(x9)
li x10, 0xd71167e98de1d014
sd x10, 24(x9)
li x10, 0x9c69c72c5fb9070a
sd x10, 32(x9)
li x10, 0x72670d430b8d590b
sd x10, 40(x9)
li x10, 0xe117d0b0363b8796
sd x10, 48(x9)
li x10, 0x5b11056754bde63c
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
c.or x14, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
mulhu x14, x17, x19
divw x15, x15, x18
fcvt.s.wu f17, x14, dyn
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
fnmadd.s f20, f20, f15, f14, rup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 1(x12)
fltq.d x15, f17, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4498068273066270201 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 2415919071
sh x20, 0(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x14, x14, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fltq.d x17, f13, f15
csrrs x20, fflags, x0
sraiw x16, x19, 19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x14, x14
fltq.s x20, f19, f18
csrrs x17, fflags, x0
remu x19, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x16, x15, 46
remu x18, x17, x16
li x9, 2415919033
sb x20, 13(x9)
fadd.d f18, f20, f18, rdn
csrrs x14, fflags, x0
li x9, 2415919060
sd x20, 12(x9)
fence.i
fsqrt.s f16, f20, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f14, 256.0
csrrs x18, fflags, x0
fdiv.s f16, f16, f18, rup
csrrs x16, fflags, x0
rem x18, x19, x20
fsgnjn.d f14, f20, f16
csrrs x19, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 5(x8)
fcvt.wu.s x17, f20, rup
csrrs x14, fflags, x0
c.lui x14, 0xffff5
li x18, 3039500595429821123
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x18
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
remu x13, x17, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x11, 2415919065
fsw f15, 11(x11)
csrrs x14, fflags, x0
fnmsub.d f20, f17, f20, f17, rtz
csrrs x15, fflags, x0
sraiw x16, x17, 10
c.add x18, x18
fence.i
fleq.s x14, f17, f18
csrrs x14, fflags, x0
fcvt.d.w f19, x19
csrrs x16, fflags, x0
addi x13, x16, -53
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
fcvt.w.d x14, f18, dyn
csrrs x13, fflags, x0
fsgnj.s f17, f15, f17
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 9(x11)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x13, x13, x14
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x16, x15
c.sub x13, x15
mulw x18, x14, x14
fsgnj.d f20, f20, f20
csrrs x19, fflags, x0
fli.d f14, 128.0
csrrs x16, fflags, x0
fcvt.l.s x20, f15, rne
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 5611120330870218603
csrrw x18, cycle, x20
lui x20, 704512
fmv.d.x f20, x18
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x15
fcvt.w.s x16, f15, dyn
csrrs x14, fflags, x0
c.nop
fmadd.d f20, f17, f20, f20, rne
csrrs x15, fflags, x0
li x12, 2415919038
c.sd x13, 8(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x15, x14
li x8, 2415919060
lwu x16, 11(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x18, x15, 25
c.addw x15, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x14
remw x15, x18, x17
div x17, x19, x20
fleq.s x16, f13, f18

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