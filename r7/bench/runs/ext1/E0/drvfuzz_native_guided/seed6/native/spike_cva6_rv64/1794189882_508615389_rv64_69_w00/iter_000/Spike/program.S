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
li x13, 0xe7efdfc4d7456a19
li x14, 0xf15ce22e7077f3e0
li x15, 0xd42ee111ea43b326
li x16, 0xaa58b4852d134ec5
li x17, 0xc9fd5695567a4bc7
li x18, 0x7e9d063ff88e6250
li x19, 0xf7a8b56e5f10bbd9
li x20, 0xca2c15449f6b4619
li x8, 0x8f4b71304c56025d
fmv.d.x f13, x8
li x8, 0xf0d040fcfea4bced
fmv.d.x f14, x8
li x8, 0xd0066dca4d573d7c
fmv.d.x f15, x8
li x8, 0xd00e5d56cb547dc5
fmv.d.x f16, x8
li x8, 0xbad940e5cb42c734
fmv.d.x f17, x8
li x8, 0xa7c6b56dbf24baf8
fmv.d.x f18, x8
li x8, 0xc6b4e88749eaffb
fmv.d.x f19, x8
li x8, 0x232391ca39182ed0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x21f25d01e11090f6
sd x10, 0(x9)
li x10, 0x9796b44f7baeb359
sd x10, 8(x9)
li x10, 0xd058085b8452b3e7
sd x10, 16(x9)
li x10, 0x11cc39b00dcb13f2
sd x10, 24(x9)
li x10, 0xb2408c3dc65e68e5
sd x10, 32(x9)
li x10, 0xd74efe54c725a5da
sd x10, 40(x9)
li x10, 0x46956cffe179726d
sd x10, 48(x9)
li x10, 0x263b5fd2729a69b5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fcvt.s.l f14, x16, rdn
csrrs x19, fflags, x0
fcvt.l.s x18, f13, dyn
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 56
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
sltu x16, x17, x14
fmaxm.s f19, f16, f16
csrrs x14, fflags, x0
fdiv.d f13, f19, f19, rne
csrrs x18, fflags, x0
fli.s f20, 0.875
csrrs x14, fflags, x0
li x18, 91
csrrc x18, fcsr, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x19, x15, x15
c.lui x19, 0xfffe2
fmax.s f14, f17, f17
csrrs x13, fflags, x0
c.or x14, x13
csrrwi x14, cycle, 1
fence.i
fence.tso
subw x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x18, f20, f13
csrrs x14, fflags, x0
c.addi x18, -3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f16, x18, rtz
csrrs x16, fflags, x0
li x11, 2415919039
flw f18, 0(x11)
csrrs x17, fflags, x0
li x18, -8087959282405248159
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x15, cycle, x18
fsqrt.s f16, f19, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x18, x20, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x17, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.w.x f14, x14
csrrs x18, fflags, x0
li x19, -1400363518645922894
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, time, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rtz
csrrs x15, fflags, x0
fence.i
li x2, 2415919045
c.swsp x15, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x15
c.nop
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 4(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 36
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x20, x15, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 15
remu x14, x18, x15
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x15
li x2, 2415919065
c.swsp x19, 16(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x20
fnmadd.d f15, f20, f19, f14, rtz
csrrs x19, fflags, x0
fcvt.s.wu f17, x16, rmm
csrrs x14, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 15(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x13, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x19
fence.i
fsgnj.d f18, f15, f15
csrrs x16, fflags, x0
c.and x15, x15
fence.i
subw x19, x19, x19
fminm.d f13, f14, f16
csrrs x18, fflags, x0
li x11, 2415919060
c.sw x15, 4(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x9, 2415919042
flw f18, 7(x9)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, dyn
csrrs x19, fflags, x0
li x8, 2415919059
sd x15, 4(x8)
fli.s f15, 0x1.0p-15
csrrs x19, fflags, x0
fli.s f20, inf
csrrs x16, fflags, x0
rem x19, x20, x13
li x11, 2415919056
c.lw x15, 4(x11)
divuw x16, x17, x13
li x11, 2415919070
lh x18, 7(x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 4(x9)
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x20
fsub.d f13, f13, f18, rtz
csrrs x18, fflags, x0
slliw x18, x13, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8415752267568796348 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x20, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.wu f16, x14, dyn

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