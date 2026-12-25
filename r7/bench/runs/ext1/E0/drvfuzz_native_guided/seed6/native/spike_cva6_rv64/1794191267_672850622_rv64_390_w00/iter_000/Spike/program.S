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
li x13, 0x2ddfe2d108885165
li x14, 0xa88177548af49e8d
li x15, 0x300bdf7923ef0b3a
li x16, 0x919e496a392e0b37
li x17, 0xdcceaafa2e69d7d1
li x18, 0xa43738ddc5749034
li x19, 0xd55da7e626236323
li x20, 0xa54f9af3ed7b2ec6
li x8, 0x4eccdfec97063154
fmv.d.x f13, x8
li x8, 0x6f2dd958c0fe5da3
fmv.d.x f14, x8
li x8, 0xd4abc675dabda02f
fmv.d.x f15, x8
li x8, 0x3b6d4b3cd67df947
fmv.d.x f16, x8
li x8, 0xac0047ab16864dbb
fmv.d.x f17, x8
li x8, 0x32ce40c6497c21b5
fmv.d.x f18, x8
li x8, 0x5f37db19c7ab6905
fmv.d.x f19, x8
li x8, 0x7a7f20ba431e72e5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x41c26c8b8b4415dc
sd x10, 0(x9)
li x10, 0x3bb95107bbd66486
sd x10, 8(x9)
li x10, 0x78ec50922857d5b6
sd x10, 16(x9)
li x10, 0xf9c2ebae371882d2
sd x10, 24(x9)
li x10, 0xfa6db0f242f0e3ef
sd x10, 32(x9)
li x10, 0x8a49f93ab20d63e7
sd x10, 40(x9)
li x10, 0x8e1703ae5bc702a5
sd x10, 48(x9)
li x10, 0xbc0c523f1ec59164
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
fence.i
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 20
fence.i
srlw x14, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x17, 19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x15, x14, x14
li x13, -4309433341123017572
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919058
flw f15, 6(x12)
csrrs x14, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 11(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x11, 2415919041
c.ld x15, 16(x11)
fle.s x16, f20, f19
csrrs x18, fflags, x0
fmul.s f17, f16, f19, rne
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x16, x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, 23
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919060
fld f13, 12(x8)
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x11)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x15, x14, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x20
fcvt.l.s x13, f17, rup
csrrs x19, fflags, x0
li x8, 2415919046
sb x19, 11(x8)
fltq.d x20, f18, f19
csrrs x16, fflags, x0
feq.s x13, f16, f18
csrrs x16, fflags, x0
fsqrt.d f18, f20, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmul.d f16, f13, f19, dyn
csrrs x19, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rmm
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fnmsub.s f13, f16, f20, f18, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x18
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
srliw x17, x16, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x15, f18, f19
csrrs x20, fflags, x0
fleq.s x15, f16, f17
csrrs x18, fflags, x0
fence.tso
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 23
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -2
csrrwi x17, mtval2, 19
fminm.s f19, f14, f17
csrrs x17, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 0(x11)
csrrs x17, fflags, x0
remuw x13, x17, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x18, -1792
fcvtmod.w.d x20, f16, rtz
csrrs x17, fflags, x0
li x10, 2415919037
sw x13, 12(x10)
mulh x18, x15, x17
andi x13, x14, -1026
fmv.d.x f18, x18
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 16(x9)
mul x14, x15, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x14, x17, x14
li x2, 2415919050
c.swsp x16, 0(sp)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.addi x19, -21
c.sub x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x18, f14, f17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1947156321 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2947146428 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rmm
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x11, 2415919038
c.lw x15, 4(x11)
remu x16, x18, x15
fsgnjn.d f19, f18, f15
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x17
csrrwi x18, frm, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x13, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x19
fsgnj.d f15, f17, f15
csrrs x16, fflags, x0
fle.d x19, f15, f19
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, mcause, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919035
lbu x16, 8(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
fmax.d f19, f20, f15
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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