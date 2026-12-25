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
li x13, 0xacc5c7cfcf9d905a
li x14, 0x4fc227c79854bf53
li x15, 0x811c92381ac34e24
li x16, 0x88896e9f4d366f4b
li x17, 0x8c875b327e99ddd8
li x18, 0x9327fa6c5c9aa73
li x19, 0x42f790fb8e7af7df
li x20, 0xf63247990a857266
li x8, 0x7f0ba10b6e3fb255
fmv.d.x f13, x8
li x8, 0x51891eed064393b4
fmv.d.x f14, x8
li x8, 0xf2b2abf5bb755aea
fmv.d.x f15, x8
li x8, 0x2633f40a5f6a03ec
fmv.d.x f16, x8
li x8, 0x8b2965d3794686b9
fmv.d.x f17, x8
li x8, 0x8bc2aadef298a183
fmv.d.x f18, x8
li x8, 0x6a10198af4f8ebab
fmv.d.x f19, x8
li x8, 0x6f226e36556ee62f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6bb77ddebb79a7b3
sd x10, 0(x9)
li x10, 0x3a6aaf5dd8a7474b
sd x10, 8(x9)
li x10, 0x46625bb61e67267b
sd x10, 16(x9)
li x10, 0xf702086b6e0c0af7
sd x10, 24(x9)
li x10, 0x108bf01f41b1c5a9
sd x10, 32(x9)
li x10, 0xba4467910d86e440
sd x10, 40(x9)
li x10, 0x1568bd1c6bb0cd61
sd x10, 48(x9)
li x10, 0xb6971b704bcb373b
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
c.lui x17, 0xfffee
remu x14, x16, x13
li x10, 2415919050
c.lw x14, 12(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
sll x17, x19, x13
fcvt.d.wu f16, x14
csrrs x18, fflags, x0
mulh x15, x13, x20
c.xor x14, x15
c.nop
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 12
fsgnj.s f19, f19, f14
csrrs x17, fflags, x0
c.subw x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x18
froundnx.d f14, f17, rdn
csrrs x18, fflags, x0
c.and x13, x13
li x12, 2415919041
flw f20, 11(x12)
csrrs x19, fflags, x0
slti x13, x14, -1757
fcvt.s.wu f14, x20, rup
csrrs x15, fflags, x0
fmsub.s f20, f17, f14, f20, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.d f20, f14, f20
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x13, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x17, 27
fltq.s x20, f14, f15
csrrs x18, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x18
fence ow, or
slli x18, x13, 33
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, rmm
csrrs x15, fflags, x0
fence.i
fcvt.w.d x19, f14, rtz
csrrs x16, fflags, x0
fence.i
fence.i
c.and x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x17, x13, x14
fcvt.lu.d x19, f18, rne
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
fence.tso
slti x19, x20, -687
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x17
fsqrt.d f13, f17, rtz
csrrs x14, fflags, x0
xor x15, x17, x15
srli x18, x17, 29
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 9(x11)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
li x11, 2415919042
lwu x18, 5(x11)
fsub.d f13, f19, f15, rne
csrrs x13, fflags, x0
csrrsi x20, dscratch0, 0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f13, f17, f13
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x18
li x20, 6406575909778708308
csrrs x18, time, x20
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x19, x15, x18
fence ir, r
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x16
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 11(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 26
fminm.s f19, f17, f14
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x13, x16
fcvt.d.s f16, f18
csrrs x19, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
fdiv.d f13, f20, f16, rdn
csrrs x15, fflags, x0
li x11, 2415919050
c.lw x13, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f13, f20, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f18, f13, f19, f19, rne
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6746004961618406333
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 7
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand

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