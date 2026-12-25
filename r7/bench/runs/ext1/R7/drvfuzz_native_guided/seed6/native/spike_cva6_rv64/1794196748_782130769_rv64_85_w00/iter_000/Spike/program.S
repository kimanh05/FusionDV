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
li x13, 0x1f31fbb73468cb26
li x14, 0x2192c70537c668d4
li x15, 0x292abaeede6b3278
li x16, 0xae8cd0829c58698d
li x17, 0x1058201218fb3453
li x18, 0x60725a074b22ed27
li x19, 0x7e3507476099f391
li x20, 0x7ed0d3fc4338f10f
li x8, 0xe7a1cee1605c53b6
fmv.d.x f13, x8
li x8, 0x9c6966f107adb356
fmv.d.x f14, x8
li x8, 0x83134db4ef6698ea
fmv.d.x f15, x8
li x8, 0x579a81d9ef14d273
fmv.d.x f16, x8
li x8, 0xbbdf60532dc68db7
fmv.d.x f17, x8
li x8, 0x2d5df5b404683b98
fmv.d.x f18, x8
li x8, 0xcd878edcde3227c9
fmv.d.x f19, x8
li x8, 0x49fcf9d9bcd87662
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef6cd9539a4b784a
sd x10, 0(x9)
li x10, 0xecccab5e64a3d598
sd x10, 8(x9)
li x10, 0xb7ec3c6c818d8719
sd x10, 16(x9)
li x10, 0x55471d409ab5b9b5
sd x10, 24(x9)
li x10, 0x2dc3b3095b1c1de5
sd x10, 32(x9)
li x10, 0x65193d46ab457243
sd x10, 40(x9)
li x10, 0x79247571a96ddd9d
sd x10, 48(x9)
li x10, 0xe1d4c3b09513498c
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
li x12, 2415919067
flw f15, 13(x12)
csrrs x15, fflags, x0
fmul.s f18, f20, f14, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -26
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 14
fcvt.s.w f16, x18, rmm
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x16, fflags, x0
xori x18, x20, -507
rem x14, x16, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x14, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x14
fence.i
feq.d x15, f19, f16
csrrs x18, fflags, x0
li x19, -2234340110425375206
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch1, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x14, x13, x14
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 11(x10)
remuw x16, x17, x13
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fli.d f20, 1.75
csrrs x14, fflags, x0
fltq.d x13, f20, f16
csrrs x15, fflags, x0
or x14, x14, x19
fcvt.d.lu f18, x13, dyn
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x14, x17, x20
fmadd.s f19, f17, f15, f15, dyn
csrrs x17, fflags, x0
c.li x19, -32
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
slt x13, x14, x17
flt.s x20, f13, f14
csrrs x19, fflags, x0
li x2, 2415919051
c.sdsp x19, 0(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f19, f20, f20, dyn
csrrs x13, fflags, x0
fnmadd.d f18, f18, f20, f13, rtz
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 5(x10)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f16, 0.25
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
fsqrt.s f15, f13, rup
csrrs x18, fflags, x0
mul x19, x16, x15
fence.i
fsqrt.d f19, f13, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x13, x16
c.lui x13, 0x16
li x12, 2415919071
lbu x18, 3(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
fle.s x17, f15, f17
csrrs x16, fflags, x0
csrrci x13, fcsr, 31
c.nop
mul x18, x19, x13
fence.i
fence.tso
rem x18, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x15, x16, x14
fmaxm.d f18, f14, f18
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x13, x20
slliw x17, x14, 19
fleq.s x14, f18, f17
csrrs x20, fflags, x0
csrrwi x17, mcause, 29
fence.i
fround.s f15, f18, rup
csrrs x18, fflags, x0
addiw x20, x20, 292
feq.d x13, f17, f15
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sraw x16, x14, x20
c.ebreak
mulh x17, x15, x18
fmul.d f18, f15, f18, dyn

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