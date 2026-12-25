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
li x13, 0x9170db84dd804bb8
li x14, 0xfe377ccd3659e57f
li x15, 0xd2fbec801d30777a
li x16, 0xa4a3cde7a0a7cfce
li x17, 0x95b448ef52dd323c
li x18, 0xf933952e9117d09c
li x19, 0x9d2f9031c01827e8
li x20, 0x53a6bc22248b8dd7
li x8, 0x483e17039defb944
fmv.d.x f13, x8
li x8, 0x6498dea1dd720879
fmv.d.x f14, x8
li x8, 0xd63fbfb7758aa9b3
fmv.d.x f15, x8
li x8, 0xf810c54953dff0e2
fmv.d.x f16, x8
li x8, 0xae5507a077d8fce5
fmv.d.x f17, x8
li x8, 0x97f9de41ea360dd5
fmv.d.x f18, x8
li x8, 0xa2339d55a0a960df
fmv.d.x f19, x8
li x8, 0x62e0913d3357b399
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7fab21e904eaffe5
sd x10, 0(x9)
li x10, 0x5e41b8b794a37084
sd x10, 8(x9)
li x10, 0xd37cabf7172e7bda
sd x10, 16(x9)
li x10, 0xa00e1ba087d2754f
sd x10, 24(x9)
li x10, 0x4022d0f44f67b1a9
sd x10, 32(x9)
li x10, 0xe13e42dbbeae6a97
sd x10, 40(x9)
li x10, 0xd26f4d3ba1dc01bc
sd x10, 48(x9)
li x10, 0xbf34e8f3a232e5c2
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
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x17
fcvt.d.s f17, f18
csrrs x13, fflags, x0
li x20, -4461143535008955742
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, instret, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x13, x18
sllw x18, x19, x15
c.sub x15, x13
fmv.x.w x20, f20
csrrs x17, fflags, x0
fleq.d x19, f17, f17
csrrs x20, fflags, x0
fence.tso
div x19, x16, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x12, 2415919037
sb x16, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
mul x15, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 2(x12)
lui x13, 421888
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x16
fminm.s f18, f15, f14
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rne
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x18
c.nop
lui x17, 77824
sll x20, x20, x13
fmaxm.d f17, f20, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f13, f20, f19, f20, dyn
csrrs x17, fflags, x0
c.lui x19, 0x15
csrrwi x15, dpc, 28
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x13
fmaxm.d f14, f14, f15
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x17
fleq.d x14, f14, f13
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
c.ebreak
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x20
fsgnjx.s f17, f20, f18
csrrs x13, fflags, x0
feq.s x13, f15, f16
csrrs x13, fflags, x0
fsub.d f19, f20, f18, rmm
csrrs x16, fflags, x0
fmaxm.s f20, f15, f14
csrrs x18, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x10)
c.srli x14, 59
fcvt.lu.s x16, f14, dyn
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x17
mulhsu x18, x19, x15
fence.i
c.mv x19, x18
addi x19, x18, -1344
li x12, 2415919043
lh x18, 2(x12)
fence.i
fcvt.d.wu f13, x18
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
froundnx.d f17, f15, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
fminm.s f18, f19, f13
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, -22
li x2, 2415919051
c.swsp x19, 12(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
fclass.s x14, f15
csrrs x18, fflags, x0
srliw x18, x16, 21
li x8, 2415919061
ld x16, 15(x8)
fnmadd.s f17, f18, f14, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x16, x19, x18
fnmsub.d f19, f19, f14, f14, rtz
csrrs x20, fflags, x0
fminm.s f15, f14, f13
csrrs x19, fflags, x0
addi x17, x14, -813
c.mv x13, x17
fence.i
fsgnj.d f13, f17, f16
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rup
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 4(x11)
fence.i
subw x20, x19, x17
fnmadd.d f20, f17, f17, f20, dyn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rup
csrrs x14, fflags, x0
fence.i
fdiv.s f17, f17, f20, dyn
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fmaxm.d f15, f18, f17
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 43
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x17
fltq.d x15, f14, f15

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