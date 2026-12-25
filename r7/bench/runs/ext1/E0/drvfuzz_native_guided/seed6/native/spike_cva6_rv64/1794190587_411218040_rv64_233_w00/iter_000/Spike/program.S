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
li x13, 0xe9ca5a06421a814d
li x14, 0xc7a5e42db2dabc84
li x15, 0xbf3f81869d028b04
li x16, 0xf12422fa573668c1
li x17, 0xc23dd2ca74f680fb
li x18, 0x3c9b80ff2fc146cc
li x19, 0xee0f2bc62a104a66
li x20, 0x117e576b899cfa34
li x8, 0xa79aef7eb9625c68
fmv.d.x f13, x8
li x8, 0x30983c87e741a083
fmv.d.x f14, x8
li x8, 0x91f1516cd301273a
fmv.d.x f15, x8
li x8, 0x6cf08bd6c9436358
fmv.d.x f16, x8
li x8, 0x5a6f46be893356f5
fmv.d.x f17, x8
li x8, 0x71ef95e40e8ea89f
fmv.d.x f18, x8
li x8, 0x31fbfe87b129f73f
fmv.d.x f19, x8
li x8, 0x4d6b99996a5240e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf09591d85f72a058
sd x10, 0(x9)
li x10, 0x4e3a1664da910192
sd x10, 8(x9)
li x10, 0xb1c818ce53b815aa
sd x10, 16(x9)
li x10, 0x518c88e787f3531c
sd x10, 24(x9)
li x10, 0xd3a164ae877bdcb6
sd x10, 32(x9)
li x10, 0xf1f7a36f8080a3e7
sd x10, 40(x9)
li x10, 0xd648698f8ff13e69
sd x10, 48(x9)
li x10, 0xa9264e07780b634b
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
fmsub.d f17, f16, f16, f18, rup
csrrs x13, fflags, x0
c.subw x14, x14
c.sub x15, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
div x20, x13, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 114636267618424900 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4588433596555860424 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence irw, iow
li x11, 2415919040
c.lw x15, 0(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x12, 2415919034
c.ld x15, 8(x12)
fmv.x.w x17, f16
csrrs x19, fflags, x0
fnmsub.s f15, f16, f19, f18, dyn
csrrs x17, fflags, x0
fcvt.s.l f15, x15, dyn
csrrs x16, fflags, x0
li x2, 2415919032
c.ldsp x16, 16(sp)
fence.i
li x10, 2415919049
sb x20, 16(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x17, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 29
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x11)
c.nop
fmsub.d f20, f13, f13, f16, rdn
csrrs x20, fflags, x0
fcvt.l.s x15, f19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x14, f14, f14
csrrs x13, fflags, x0
fmv.x.d x20, f20
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x16
fence ior, iw
fcvt.lu.s x17, f20, dyn
csrrs x20, fflags, x0
fcvt.l.s x17, f14, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x18
flt.d x20, f14, f14
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x20, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 1(x12)
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
fcvt.lu.d x18, f14, rne
csrrs x16, fflags, x0
fcvt.d.wu f16, x19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x16, x19, x13
fmaxm.d f18, f19, f19
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
c.lui x17, 0x19
fence.i
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 2(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x13
li x2, 2415919054
c.sdsp x16, 8(sp)
fence rw, iorw
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rup
csrrs x13, fflags, x0
c.li x15, 13
fmaxm.s f17, f15, f18
csrrs x13, fflags, x0
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrwi x20, cycle, 18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x14, 63
fmv.x.d x13, f20
csrrs x20, fflags, x0
fence orw, irw
c.ebreak
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
remuw x14, x17, x16
c.ebreak
li x12, 2415919039
lw x20, 6(x12)
fsgnj.s f15, f18, f14
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x16, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x20, x19
fltq.s x17, f15, f17
csrrs x18, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x16
li x8, 2415919056
fsd f18, 13(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x15, x13, x17
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 14(x8)
csrrs x20, fflags, x0
fminm.s f20, f18, f13
csrrs x19, fflags, x0
fmul.s f17, f18, f18, rdn
csrrs x20, fflags, x0
sra x15, x14, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x17, -1225
csrrci x16, instret, 11
mul x15, x20, x18
fence.i
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x16
fleq.d x13, f15, f18
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x15, fflags, x0
fence.i
fence.i
rem x18, x20, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup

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