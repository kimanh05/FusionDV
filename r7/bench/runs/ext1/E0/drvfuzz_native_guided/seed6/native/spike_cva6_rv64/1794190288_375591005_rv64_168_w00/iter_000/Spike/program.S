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
li x13, 0x1679ea063c10afa4
li x14, 0x54b0dbc624d5d4c2
li x15, 0x7c0d64ca4e5c568d
li x16, 0x226218ea2983ae66
li x17, 0x4be1f6fc861f53d6
li x18, 0xca85ebdb37c8ab70
li x19, 0xea1df04826032196
li x20, 0x1db384732c14a763
li x8, 0x87fca2c71cadf916
fmv.d.x f13, x8
li x8, 0xa7c565ba2c1abf76
fmv.d.x f14, x8
li x8, 0x22db588b735b1f5d
fmv.d.x f15, x8
li x8, 0x3af5a10cbb75f4c7
fmv.d.x f16, x8
li x8, 0xb4fe74b01e256257
fmv.d.x f17, x8
li x8, 0xce079ac8073cc567
fmv.d.x f18, x8
li x8, 0xb41a213b19beffc0
fmv.d.x f19, x8
li x8, 0x98673ad7c594d5fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb1960d957d9ed6f7
sd x10, 0(x9)
li x10, 0xbad2d3c927176aec
sd x10, 8(x9)
li x10, 0xfe3027c538042b4e
sd x10, 16(x9)
li x10, 0xde7cbfbcabc48c59
sd x10, 24(x9)
li x10, 0x8ae345e64eb4775a
sd x10, 32(x9)
li x10, 0xeb7b59f544d86774
sd x10, 40(x9)
li x10, 0x8aebc171549ccf51
sd x10, 48(x9)
li x10, 0xb7399f7bee76c45f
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
sraiw x16, x13, 3
or x18, x17, x16
fadd.s f16, f20, f20, dyn
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x2, 2415919055
c.lwsp x13, 16(sp)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x17
fsgnjx.s f13, f15, f16
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srl x18, x16, x19
fence.i
fmax.d f15, f14, f16
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f13, x19
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x14, 2033
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x13, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x14, fcsr, 24
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 27
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 9(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
fmaxm.s f18, f14, f15
csrrs x15, fflags, x0
fsgnjx.d f17, f16, f20
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x15, x15, x13
li x2, 2415919072
c.ldsp x16, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x14, x13
c.lui x16, 0x15
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x19, 5
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
fence.i
feq.d x16, f18, f18
csrrs x13, fflags, x0
slt x19, x20, x20
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.mv x14, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x2, 2415919054
c.lwsp x13, 16(sp)
fmv.w.x f16, x15
csrrs x17, fflags, x0
remw x20, x14, x14
fence.i
c.sub x13, x14
remw x13, x14, x20
c.li x14, -3
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x12)
remuw x17, x16, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x14
sub x13, x18, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rdn
csrrs x15, fflags, x0
mulhu x17, x17, x19
fleq.s x20, f15, f18
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 16(x12)
srl x18, x19, x18
fence.i
fli.d f16, 0.3125
csrrs x19, fflags, x0
csrrsi x13, dscratch0, 9
fence.i
divu x17, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f16, f17, f14, f19, rdn
csrrs x20, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 11(x9)
csrrs x17, fflags, x0
fcvt.d.wu f14, x19
csrrs x16, fflags, x0
fcvt.l.d x18, f14, rmm
csrrs x18, fflags, x0
fcvt.s.w f15, x18, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x13, 21
c.or x13, x14
fle.s x16, f15, f20
csrrs x13, fflags, x0
fsqrt.d f20, f15, dyn
csrrs x13, fflags, x0
fnmadd.s f16, f13, f14, f19, dyn
csrrs x16, fflags, x0
fltq.d x14, f16, f16
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x14, x20, x15
li x11, 2415919070
flw f18, 15(x11)
csrrs x16, fflags, x0
sllw x17, x18, x18
li x8, 2415919072
lwu x20, 4(x8)
mulhu x18, x17, x17
fsgnjx.s f18, f16, f16
csrrs x18, fflags, x0
fence.i
remu x13, x13, x15
fsgnjx.d f18, f17, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rmm # Post data-sensitive cleanup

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