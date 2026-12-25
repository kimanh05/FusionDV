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
li x13, 0xfca24674de9390cb
li x14, 0xd986b98087ee243d
li x15, 0xb64c72f8f9d19652
li x16, 0x24b14af9cd02c510
li x17, 0xdf80f340e42e50fd
li x18, 0x870a9f3a990ec076
li x19, 0xee60b0737368523b
li x20, 0x20a8b62da6e4ba31
li x8, 0x177196b54790d322
fmv.d.x f13, x8
li x8, 0x1416d4e8b35b6193
fmv.d.x f14, x8
li x8, 0x2ded0e2f83c84ff3
fmv.d.x f15, x8
li x8, 0x5785967d439e8614
fmv.d.x f16, x8
li x8, 0xe25a2f88ea538596
fmv.d.x f17, x8
li x8, 0x2d8b9fdc4db94d12
fmv.d.x f18, x8
li x8, 0x94ba3003173ef9ed
fmv.d.x f19, x8
li x8, 0x1d2d7034b3f8ec47
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab2cd96f20eb039a
sd x10, 0(x9)
li x10, 0x58c347e4a2fb305
sd x10, 8(x9)
li x10, 0x71dd247734220142
sd x10, 16(x9)
li x10, 0xe922a0098138bf68
sd x10, 24(x9)
li x10, 0xa94309e145cc1475
sd x10, 32(x9)
li x10, 0x80e7a68d4c7a13a9
sd x10, 40(x9)
li x10, 0xf5ec73789d4ab55b
sd x10, 48(x9)
li x10, 0xe3fbf261c8209621
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x9, 2415919068
c.sd x13, 16(x9)
csrrci x15, frm, 5
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
fence.i
fence.i
li x8, 2415919072
sd x20, 1(x8)
fence.i
froundnx.d f13, f19, dyn
csrrs x18, fflags, x0
fmadd.d f13, f14, f14, f16, rdn
csrrs x17, fflags, x0
fcvt.d.l f18, x15, dyn
csrrs x18, fflags, x0
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 6(x9)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x12)
mul x14, x17, x13
remw x19, x19, x19
fmv.w.x f19, x18
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f19, f20, f19
csrrs x20, fflags, x0
fnmsub.s f20, f14, f18, f18, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f16, f19, rtz
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 16
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rtz
csrrs x19, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 1(x9)
mulw x19, x16, x14
rem x13, x14, x18
flt.s x19, f14, f16
csrrs x18, fflags, x0
fclass.s x17, f17
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.or x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x14, 2044
addi x19, x18, 995
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919035
c.ld x13, 8(x8)
fltq.d x13, f16, f13
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
fsgnjx.d f19, f20, f20
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x17, x15
mulhsu x19, x16, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x18
fnmsub.d f13, f19, f18, f19, dyn
csrrs x20, fflags, x0
li x8, 2415919035
c.lw x15, 4(x8)
fmaxm.s f18, f17, f14
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.d x14, f13, rmm
csrrs x14, fflags, x0
fltq.d x19, f20, f14
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f15, f16, f20
csrrs x15, fflags, x0
divw x17, x17, x19
fsgnj.d f20, f14, f14
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x18, x17
feq.s x18, f15, f19
csrrs x16, fflags, x0
fcvt.d.w f15, x17
csrrs x20, fflags, x0
mulw x17, x18, x18
fence.i
fcvt.l.d x15, f14, rup
csrrs x15, fflags, x0
fnmadd.s f18, f19, f16, f16, rmm
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 15(x9)
csrrs x14, fflags, x0
c.xor x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
xori x20, x14, 878
lui x14, 28672
fcvt.d.lu f19, x20, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x14, x15
addi x14, x17, -1417
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fsqrt.d f15, f17, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.or x15, x14
li x10, 2415919071
sh x15, 4(x10)
fence.i
fence.tso
mulw x14, x18, x13
c.and x13, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 16(x9)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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