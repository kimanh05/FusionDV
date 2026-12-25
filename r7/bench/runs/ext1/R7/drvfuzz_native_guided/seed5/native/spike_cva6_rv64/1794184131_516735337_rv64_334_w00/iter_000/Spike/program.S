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
li x13, 0x962db8ffd364fe44
li x14, 0x6fb3509711adc52d
li x15, 0x18813d9905f1a2c0
li x16, 0x7b96f2fcb740a740
li x17, 0x87ddf55b66624ae4
li x18, 0xb168307776bab52f
li x19, 0x81b7d8ea62720c5e
li x20, 0x74ae5961b2571a24
li x8, 0x4c421c40b83c6e5e
fmv.d.x f13, x8
li x8, 0x2460d39764fdd67f
fmv.d.x f14, x8
li x8, 0x54645951499b1a7
fmv.d.x f15, x8
li x8, 0xcd7164248e54d840
fmv.d.x f16, x8
li x8, 0x681debeb6915820d
fmv.d.x f17, x8
li x8, 0x2aab4602430539f1
fmv.d.x f18, x8
li x8, 0xe227a63cedd1d151
fmv.d.x f19, x8
li x8, 0x36c370b93db33db7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x29015ce365bbb13e
sd x10, 0(x9)
li x10, 0x1926f5a8f87c5c6c
sd x10, 8(x9)
li x10, 0x88b889d774f0273b
sd x10, 16(x9)
li x10, 0x536b36068c0fb823
sd x10, 24(x9)
li x10, 0x353edb53a0f41535
sd x10, 32(x9)
li x10, 0xcb79e4e48423f91a
sd x10, 40(x9)
li x10, 0x808f451e840425af
sd x10, 48(x9)
li x10, 0xbcf5dffb911ca2a7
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
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fsgnjx.d f15, f16, f14
csrrs x16, fflags, x0
fence.i
li x9, 2415919034
lh x13, 11(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x20
mul x15, x13, x19
c.lui x20, 0x1a
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x19
fsgnjx.s f20, f16, f20
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 4(x12)
froundnx.d f19, f16, dyn
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 13(x9)
or x20, x16, x20
fence.i
fmaxm.s f15, f16, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x20, 606
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x19
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x15, x19
fclass.s x16, f16
csrrs x20, fflags, x0
fmaxm.d f15, f14, f19
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x17, x19, x16
fltq.d x13, f14, f19
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
csrrsi x17, time, 24
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 16(x12)
csrrs x17, fflags, x0
fsgnjn.d f16, f18, f20
csrrs x13, fflags, x0
fltq.d x20, f18, f17
csrrs x20, fflags, x0
c.addiw x14, -12
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x18, x14
fsgnj.s f14, f16, f16
csrrs x19, fflags, x0
fence.i
c.sub x15, x15
c.ebreak
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x15, x16
fmaxm.d f14, f17, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919044
c.sd x15, 0(x10)
fmaxm.d f20, f16, f14
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f16, x20, rup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
li x12, 2415919039
c.lw x13, 4(x12)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x15
fence.i
slt x20, x16, x17
fcvt.wu.d x17, f13, dyn
csrrs x20, fflags, x0
li x2, 2415919068
c.sdsp x14, 16(sp)
li x11, 2415919053
lb x20, 9(x11)
fclass.s x19, f20
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
fmaxm.s f18, f18, f16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
slliw x17, x16, 31
fence irw, r
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x17
fround.d f19, f13, rmm
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x20, 1338
froundnx.d f20, f18, rtz
csrrs x17, fflags, x0
fmv.d.x f16, x15
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f20, 32768.0
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x19, x17
mulw x15, x18, x16
li x9, 2415919040
fsd f15, 3(x9)
csrrs x17, fflags, x0
li x11, 2415919067
flw f17, 7(x11)
csrrs x18, fflags, x0
fsqrt.s f18, f13, rmm
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fmul.s f17, f18, f18, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x12)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x19
fleq.s x13, f16, f14
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
mul x19, x13, x14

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