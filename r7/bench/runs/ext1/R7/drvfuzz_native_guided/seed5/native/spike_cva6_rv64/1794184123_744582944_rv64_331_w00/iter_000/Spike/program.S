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
li x13, 0xf8092277b917a8d2
li x14, 0xd8914d2bf9f21f7c
li x15, 0x7ffb94294440fcce
li x16, 0xe7f026e4bcbd47c
li x17, 0x16562c2c79622b5b
li x18, 0x779f74dcc95dc713
li x19, 0x541d9904f42a535b
li x20, 0x9d724e655b01e75f
li x8, 0xd70f37d5dd267c8d
fmv.d.x f13, x8
li x8, 0x6022294e5a0332ff
fmv.d.x f14, x8
li x8, 0x8072f7ffb88540c8
fmv.d.x f15, x8
li x8, 0x3eb7d2fcbb6a05c1
fmv.d.x f16, x8
li x8, 0xd93d3a3b6c34c3d6
fmv.d.x f17, x8
li x8, 0x3111e06a6032fb1c
fmv.d.x f18, x8
li x8, 0x48f0cd790f40b948
fmv.d.x f19, x8
li x8, 0x8209c4d9bfb77cb7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x925ab9d1748d8575
sd x10, 0(x9)
li x10, 0x36a710f4fe0c682c
sd x10, 8(x9)
li x10, 0x69919b7cd67f0f53
sd x10, 16(x9)
li x10, 0x544673f10550511e
sd x10, 24(x9)
li x10, 0x964a3db7551d63ff
sd x10, 32(x9)
li x10, 0xa2414a471978b00e
sd x10, 40(x9)
li x10, 0x2534ed1339cb3bf7
sd x10, 48(x9)
li x10, 0x354ceb8669d9f114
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
fcvt.lu.s x15, f16, rup
csrrs x14, fflags, x0
fnmadd.s f14, f15, f17, f20, rup
csrrs x19, fflags, x0
remw x13, x16, x13
c.nop
fence.i
sraiw x13, x17, 4
remuw x18, x19, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x15, x20
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 12(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 28
fcvt.wu.d x19, f20, rup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x19
c.or x13, x15
fence.i
fli.s f19, 0x1.0p-3
csrrs x15, fflags, x0
addiw x14, x13, -881
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fsgnj.d f16, f17, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f13, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2519942482928362887
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x17
fcvt.s.l f20, x17, dyn
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919050
c.sdsp x15, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x14
fence.i
fminm.s f13, f19, f17
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x9, 2415919053
lw x14, 4(x9)
fmaxm.s f20, f16, f16
csrrs x13, fflags, x0
fence rw, irw
li x9, 2415919037
lh x20, 8(x9)
fmaxm.d f20, f15, f19
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x19
fle.s x20, f14, f15
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x13, f20, f20
csrrs x20, fflags, x0
fcvt.d.s f19, f13
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 1(x11)
remuw x14, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fsgnjx.d f15, f17, f18
csrrs x13, fflags, x0
li x16, 7621348769740709395
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, cycle, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x15
fcvt.d.wu f17, x15
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 5(x8)
fcvt.d.lu f20, x13, rmm
csrrs x13, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
fltq.d x14, f15, f14
csrrs x16, fflags, x0
remuw x15, x15, x16
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 15(x11)
csrrs x20, fflags, x0
fdiv.s f14, f16, f14, rne
csrrs x14, fflags, x0
fle.s x17, f17, f15
csrrs x20, fflags, x0
li x12, 2415919056
lbu x19, 15(x12)
fmv.d.x f18, x15
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x19, x18, 1996
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x16, 32
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x15, 6
fltq.s x15, f13, f15
csrrs x19, fflags, x0
add x14, x19, x17
fence.i
slliw x13, x17, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -3867569730268029345 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4365689242544861554 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f16, f14, f17, f18, rtz
csrrs x18, fflags, x0
fence.i
csrrwi x16, mtval2, 16
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x19
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 6(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f19, f16, f19, f14, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x18, x14, 61
fence.i
li x8, 2415919065
c.sd x15, 0(x8)
fcvt.s.l f18, x17, rmm
csrrs x14, fflags, x0
fmsub.d f16, f14, f18, f18, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x19, f18
csrrs x15, fflags, x0
fsgnjx.s f18, f14, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0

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