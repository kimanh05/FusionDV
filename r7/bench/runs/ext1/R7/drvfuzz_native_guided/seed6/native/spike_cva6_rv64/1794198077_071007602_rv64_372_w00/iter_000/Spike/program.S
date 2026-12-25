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
li x13, 0x1750220e2b7a461b
li x14, 0x83fd649ea9072dbe
li x15, 0x4ad9877c2770f377
li x16, 0x3e5ce5d8d886779d
li x17, 0xd4abf35a130309d5
li x18, 0x519351e97e3ec65b
li x19, 0xaf01e4ebe4be6281
li x20, 0xce482872ba47a066
li x8, 0x6acc9de379414323
fmv.d.x f13, x8
li x8, 0xdf1cb9a138397ed3
fmv.d.x f14, x8
li x8, 0xea1136651635b340
fmv.d.x f15, x8
li x8, 0x2340f2c041cd0a4a
fmv.d.x f16, x8
li x8, 0x9d8401d1406bcc62
fmv.d.x f17, x8
li x8, 0x8a42c0111590287
fmv.d.x f18, x8
li x8, 0xffb830e438389c18
fmv.d.x f19, x8
li x8, 0xba0adc55418980
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f7319ee1210cbf6
sd x10, 0(x9)
li x10, 0x7f34836798c80bf5
sd x10, 8(x9)
li x10, 0xe960673240bc581d
sd x10, 16(x9)
li x10, 0x1566a2b684e9998f
sd x10, 24(x9)
li x10, 0xd104963304bbf202
sd x10, 32(x9)
li x10, 0x4c4c35c639330170
sd x10, 40(x9)
li x10, 0x439b54d040e01f63
sd x10, 48(x9)
li x10, 0x303b5f2e93fe5631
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
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2506746353 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1686539504 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x18, f17, f20
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x16
rem x20, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x14, f17, f13
csrrs x19, fflags, x0
fmin.s f19, f17, f15
csrrs x18, fflags, x0
mulw x19, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
fcvt.l.s x17, f13, dyn
csrrs x13, fflags, x0
rem x14, x15, x13
fmadd.s f17, f16, f17, f16, rdn
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srliw x13, x14, 26
divw x17, x17, x17
c.mv x16, x14
li x8, 2415919064
lhu x15, 6(x8)
fence.i
fence.i
fence.i
fence.i
fence.tso
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
srliw x13, x19, 17
feq.s x17, f13, f20
csrrs x18, fflags, x0
c.lui x15, 0x1c
sra x17, x15, x19
feq.d x17, f16, f16
csrrs x16, fflags, x0
remuw x16, x13, x18
andi x18, x19, 1755
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 9(x12)
fcvt.d.wu f19, x13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919071
lw x19, 12(x11)
fmaxm.s f16, f20, f18
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x19, fflags, x0
fmaxm.d f17, f13, f17
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x18, x13
fmin.d f20, f18, f16
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1778
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x18
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x20, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x17
fsgnjx.d f17, f20, f17
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
fence.i
li x11, 2415919046
sd x13, 8(x11)
fminm.s f15, f14, f14
csrrs x20, fflags, x0
c.nop
lui x17, 897024
fdiv.d f20, f15, f17, rtz
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 2(x11)
csrrs x14, fflags, x0
li x18, 6477346134894909112
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x18
li x12, 2415919052
c.lw x15, 16(x12)
srli x17, x20, 36
mulhsu x17, x19, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x15
fnmsub.d f19, f13, f18, f17, dyn
csrrs x17, fflags, x0
fsub.s f13, f17, f16, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919059
c.ldsp x14, 16(sp)
fmaxm.s f17, f18, f17
csrrs x20, fflags, x0
fleq.d x15, f18, f14
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x17
fsqrt.d f16, f16, rup
csrrs x14, fflags, x0
andi x19, x14, 463
fmaxm.s f19, f16, f18
csrrs x13, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x20
fleq.s x19, f19, f17
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f16, x13
csrrs x18, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x16
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x17
fence.i
li x12, 2415919053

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