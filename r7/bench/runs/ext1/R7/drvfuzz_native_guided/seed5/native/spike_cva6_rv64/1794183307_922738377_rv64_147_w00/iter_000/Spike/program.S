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
li x13, 0x132551810b9303d0
li x14, 0xa2f213e6603ed6cd
li x15, 0x1b33748046379098
li x16, 0x6097ec1122f4aace
li x17, 0x85d5cd702a513cb2
li x18, 0x53dbf8d26e71127
li x19, 0x93450a8e836e7aa2
li x20, 0xf75715ca743e5674
li x8, 0x15d6d2dee2d9e133
fmv.d.x f13, x8
li x8, 0x196f7845c0a3a5aa
fmv.d.x f14, x8
li x8, 0x193f4e6376f71653
fmv.d.x f15, x8
li x8, 0xb6a06931424139a0
fmv.d.x f16, x8
li x8, 0xd409bf09aa4e131c
fmv.d.x f17, x8
li x8, 0x93bcecb756ca6e7e
fmv.d.x f18, x8
li x8, 0x805e097fb4950576
fmv.d.x f19, x8
li x8, 0x3139f24997a8a963
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44922130eb9a8441
sd x10, 0(x9)
li x10, 0x82e3bb41837cca9f
sd x10, 8(x9)
li x10, 0xbd1dba834e885717
sd x10, 16(x9)
li x10, 0x39dc24bb9cb58074
sd x10, 24(x9)
li x10, 0xcacdccac184d3043
sd x10, 32(x9)
li x10, 0x240845ed9ec83d65
sd x10, 40(x9)
li x10, 0xffc6c11ca38d7be
sd x10, 48(x9)
li x10, 0xd6fa8cd164db2432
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
srai x18, x15, 41
divu x13, x14, x16
fcvtmod.w.d x17, f13, rtz
csrrs x15, fflags, x0
li x15, 1108025420
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, dcsr, x15
fsgnj.d f14, f13, f15
csrrs x15, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
fltq.d x19, f19, f19
csrrs x19, fflags, x0
sraw x16, x18, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fleq.d x18, f18, f20
csrrs x14, fflags, x0
li x9, 2415919064
c.sd x15, 8(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x15
fcvt.w.s x16, f19, rup
csrrs x14, fflags, x0
fround.d f17, f16, rdn
csrrs x18, fflags, x0
fence.i
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 3(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
c.nop
fence.i
fcvt.d.w f19, x19
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
sltu x19, x19, x17
fence iow, ow
fmaxm.s f16, f18, f19
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x17, x18, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x18
mulhsu x16, x16, x18
fsub.s f20, f13, f14, rdn
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x8)
remu x15, x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 30
fence.tso
fmul.d f19, f18, f14, rne
csrrs x14, fflags, x0
fence.i
c.and x15, x13
fcvt.d.wu f20, x13
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x16, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
fence.i
fmul.s f16, f20, f18, rmm
csrrs x15, fflags, x0
li x8, 2415919040
lh x13, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f16, f16, f13
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 15(x10)
li x10, 2415919064
fld f15, 4(x10)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x19, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x19, x14, x18
fcvt.s.w f13, x15, dyn
csrrs x14, fflags, x0
fmaxm.s f19, f13, f15
csrrs x18, fflags, x0
ori x19, x14, 35
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x17
fadd.d f19, f18, f17, rmm
csrrs x17, fflags, x0
fnmsub.d f18, f19, f15, f15, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsgnj.d f18, f15, f19
csrrs x18, fflags, x0
remw x15, x14, x16
c.lui x17, 0xffffe
mulh x20, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x19, -18
srai x19, x15, 27
mulhu x13, x19, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f17, f13, f13, f17, rmm
csrrs x20, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x16
fle.s x18, f19, f19
csrrs x18, fflags, x0
mulw x19, x15, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f17, f14
csrrs x19, fflags, x0
fence.i
fence.i
feq.d x13, f18, f19
csrrs x19, fflags, x0
csrrsi x20, frm, 16
c.ebreak
fsgnj.s f18, f14, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f20, f17, f13, f13, rmm
csrrs x20, fflags, x0
fdiv.s f13, f19, f16, rtz
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
fleq.s x13, f13, f14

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