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
li x13, 0x58473a604bcb536c
li x14, 0x77b11f25a2e0eef5
li x15, 0x3ceafdff0176eb97
li x16, 0x99d08fcc2635f85e
li x17, 0x584882d76ae391e7
li x18, 0xfd7d61faff37d35e
li x19, 0x496c9b5b93243f7a
li x20, 0x98e4ce62684f7007
li x8, 0x7b3fceea94b9dce6
fmv.d.x f13, x8
li x8, 0x827b0f93edbb2608
fmv.d.x f14, x8
li x8, 0xc307dec47d6681d0
fmv.d.x f15, x8
li x8, 0x61f364754fefa9f2
fmv.d.x f16, x8
li x8, 0x984a025e4b2c31d9
fmv.d.x f17, x8
li x8, 0xfa9a50fb7b5decd8
fmv.d.x f18, x8
li x8, 0xa475eabe544242c9
fmv.d.x f19, x8
li x8, 0xc8a3ea6f5a1bf9fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1d557d335224fe0
sd x10, 0(x9)
li x10, 0xdc3f04892ffe65c2
sd x10, 8(x9)
li x10, 0x943b42f68c91752d
sd x10, 16(x9)
li x10, 0x31865b075bd433ab
sd x10, 24(x9)
li x10, 0x39797b5c31ac1f14
sd x10, 32(x9)
li x10, 0xdfb03d15283fa20c
sd x10, 40(x9)
li x10, 0xc1b77d1a6fc9a301
sd x10, 48(x9)
li x10, 0xe1337e1aedd9dbff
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
divuw x16, x18, x17
and x17, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x9)
remu x19, x20, x15
li x10, 2415919060
c.sd x14, 0(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fnmadd.s f20, f13, f20, f15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f14, f15, f13, dyn
csrrs x14, fflags, x0
fmv.x.w x13, f15
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x19
mulhsu x18, x18, x20
li x10, 2415919067
c.ld x13, 16(x10)
fleq.d x15, f14, f16
csrrs x15, fflags, x0
fnmsub.d f14, f13, f13, f13, dyn
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x16
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x13, f14, f16
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f13, f17, f20
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x14, x15, 1260
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 2(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
add x15, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4225959402 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 732160418 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 12(x10)
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x17, x19
fence iorw, rw
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 37
c.and x15, x15
fence.i
c.andi x14, -25
li x10, 2415919055
lb x20, 14(x10)
csrrsi x20, dscratch0, 4
fence.i
mul x16, x15, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rdn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, dyn
csrrs x15, fflags, x0
fltq.s x14, f19, f13
csrrs x16, fflags, x0
fmaxm.d f19, f15, f20
csrrs x19, fflags, x0
flt.s x16, f17, f18
csrrs x15, fflags, x0
li x10, 2415919072
ld x17, 8(x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
c.nop
li x20, 434310623144906789
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x20
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
mulhu x13, x19, x15
fle.s x14, f13, f15
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x16, f17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
remw x14, x19, x19
li x11, 2415919035
sw x20, 2(x11)
li x12, 2415919046
c.sd x13, 16(x12)
fminm.s f19, f18, f18
csrrs x16, fflags, x0
flt.d x18, f17, f15
csrrs x15, fflags, x0
fli.s f17, 32768.0
csrrs x18, fflags, x0
fmadd.s f15, f20, f16, f16, rtz
csrrs x13, fflags, x0
c.slli x13, 52
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x17, x13, x14
fround.d f14, f19, rne
csrrs x15, fflags, x0
divuw x17, x19, x19
li x13, -5530339851696382700
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval2, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 7(x10)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 14(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x20, x13, x14
remw x13, x13, x15
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x13
fence.i
c.addw x14, x13
fence.i
li x16, 1381275799202697695
csrrc x14, mtval2, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 28
fle.d x15, f16, f18
csrrs x18, fflags, x0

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