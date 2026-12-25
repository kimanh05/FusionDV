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
li x13, 0x1411323f2d3d2758
li x14, 0xf60ef47d27c2c9a9
li x15, 0x9afccc977025e70a
li x16, 0xe4c42a24e683cb9d
li x17, 0x3143ac968f3bf3c6
li x18, 0xbc466832e94a3771
li x19, 0xed8516b898caf2a8
li x20, 0xc4f629b3263f2870
li x8, 0xc9ee22365788630d
fmv.d.x f13, x8
li x8, 0x2eb2813209c972e9
fmv.d.x f14, x8
li x8, 0xaf9e112d914f748d
fmv.d.x f15, x8
li x8, 0x2a1caefb93ce1ee9
fmv.d.x f16, x8
li x8, 0x5193fc288bfc877e
fmv.d.x f17, x8
li x8, 0xa18c47d4ca25e9d7
fmv.d.x f18, x8
li x8, 0xdbee4302c2a12c91
fmv.d.x f19, x8
li x8, 0x5a118c35e8e2337a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x429ca3d538c96084
sd x10, 0(x9)
li x10, 0x2a7f69436532c1f
sd x10, 8(x9)
li x10, 0x8e51ad2c754a1067
sd x10, 16(x9)
li x10, 0xe232c9068af879e9
sd x10, 24(x9)
li x10, 0xac9daf61c12674d7
sd x10, 32(x9)
li x10, 0xc50a61dfaa7b5fd8
sd x10, 40(x9)
li x10, 0x42f9939b2a0b3023
sd x10, 48(x9)
li x10, 0xbfc5a253ce4094da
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
mulh x14, x20, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.wu.s x18, f13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7964823370560750538 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3324689062234070239 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f19, f19, f17, f18, rup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x15
li x9, 2415919036
sw x19, 0(x9)
srl x13, x19, x19
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.d x19, f17, f19
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 48
flt.s x14, f15, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x18, x20, x18
c.andi x15, -9
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x18, x16
li x9, 2415919070
sd x17, 10(x9)
addiw x17, x13, 2043
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -30
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x16
li x2, 2415919067
c.swsp x15, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x15
fnmadd.d f16, f18, f18, f20, rdn
csrrs x14, fflags, x0
remw x13, x13, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x13, x15, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -7059173746695566754
csrrs x19, mtval, x19
sltu x14, x15, x15
fence.i
remuw x13, x16, x14
li x10, 2415919056
c.sw x13, 0(x10)
fleq.d x18, f14, f17
csrrs x16, fflags, x0
c.lui x16, 0xfffed
subw x17, x13, x17
li x12, 2415919071
sb x18, 13(x12)
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
fli.d f20, 0.375
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x18, f14, f20
csrrs x16, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrci x15, fcsr, 8
li x9, 2415919032
fsd f20, 5(x9)
csrrs x17, fflags, x0
li x12, 2415919041
c.ld x14, 16(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x16, x18, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x18, fflags, x0
fleq.s x13, f16, f13
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x16, 44
fcvt.d.w f17, x19
csrrs x17, fflags, x0
fmv.x.d x14, f20
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0xfffe1
c.lui x13, 0xf
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x18, x16, x14
fsgnjx.s f19, f17, f15
csrrs x15, fflags, x0
fltq.s x18, f17, f16
csrrs x13, fflags, x0
fmax.s f20, f16, f17
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
divuw x20, x19, x16
li x2, 2415919072
c.ldsp x20, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fence.i
divw x13, x16, x20
c.nop
li x19, -1 # SDModel boundary_value: integer boundary operand
or x13, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -3
srl x17, x20, x16
fli.d f13, 0x1.0p-7
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x14, -1112
fsgnjn.s f13, f19, f19
csrrs x20, fflags, x0
fence.i
fence.i
mulhu x16, x14, x19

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