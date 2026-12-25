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
li x13, 0xc93852dd60cbe396
li x14, 0x8babc015cd4398af
li x15, 0xc9f5a87fb3cbdba7
li x16, 0x8c6e45112af74680
li x17, 0xa1fc9cf4ee5f07f9
li x18, 0xddc579bd14046c3c
li x19, 0xa0fbfa483e46fcba
li x20, 0xce180e269e86a3b6
li x8, 0xbbe6a0c011414a4
fmv.d.x f13, x8
li x8, 0x5f15fa39e7dcec85
fmv.d.x f14, x8
li x8, 0xa27b2ddfbc0c5b7f
fmv.d.x f15, x8
li x8, 0x97f1c33410b9f6de
fmv.d.x f16, x8
li x8, 0x7e7174bec602f99f
fmv.d.x f17, x8
li x8, 0x904c04a943a87085
fmv.d.x f18, x8
li x8, 0x85f711032389cef4
fmv.d.x f19, x8
li x8, 0xe14a32308f509bd5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x343220f31f42f1f3
sd x10, 0(x9)
li x10, 0x63fac9c1d93f170
sd x10, 8(x9)
li x10, 0x2bcbb95ff87f4107
sd x10, 16(x9)
li x10, 0x420318cb5ce6d0ad
sd x10, 24(x9)
li x10, 0xa4d314339f58c3cf
sd x10, 32(x9)
li x10, 0x5d3e33ea0a5ac762
sd x10, 40(x9)
li x10, 0x596693db7292ed18
sd x10, 48(x9)
li x10, 0xcd7e421e0d5c8ac9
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
c.addi x15, -32
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x19, -668
fence.i
li x2, 2415919046
c.lwsp x18, 16(sp)
andi x13, x19, -2005
li x2, 2415919040
c.sdsp x17, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x17
c.ebreak
fence.tso
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x19
li x2, 2415919071
c.lwsp x15, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2732866450 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 19493650 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsub.d f20, f16, f16, rtz
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 1290
li x13, -1397538768642766481
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch0, x13
fence.i
fleq.s x17, f19, f14
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 452205726311755716
csrrs x15, mtval, x13
fcvt.l.s x17, f19, rup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, dyn
csrrs x18, fflags, x0
flt.s x13, f16, f15
csrrs x20, fflags, x0
addi x20, x18, -1653
fadd.s f14, f14, f14, rdn
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x14, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x14, f13, rmm
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 12(x8)
fcvt.s.wu f14, x16, dyn
csrrs x20, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
fence.i
fsqrt.s f19, f17, rmm
csrrs x13, fflags, x0
fcvt.l.s x15, f15, dyn
csrrs x15, fflags, x0
addw x18, x20, x13
fleq.s x17, f17, f13
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 16
srai x14, x16, 38
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 15(x11)
csrrs x15, fflags, x0
fence.i
rem x15, x16, x18
fltq.s x18, f13, f17
csrrs x17, fflags, x0
fmv.x.w x17, f19
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
fli.d f18, min
csrrs x17, fflags, x0
csrrci x18, dscratch0, 18
fle.d x13, f19, f20
csrrs x19, fflags, x0
mulh x20, x16, x16
fence.i
fmadd.d f13, f14, f14, f14, rup
csrrs x14, fflags, x0
fence.tso
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x16
li x8, 2415919072
lhu x19, 2(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x16, x17, x18
c.srli x13, 21
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x18, x18
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x17, x14, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x15
fence.i
fmin.d f13, f20, f17
csrrs x19, fflags, x0
fsgnjn.d f13, f16, f18
csrrs x18, fflags, x0
fle.s x19, f20, f19
csrrs x13, fflags, x0
c.lui x16, 0xfffe0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 1(x8)
c.subw x15, x15
or x17, x14, x15
fmadd.s f15, f15, f18, f18, rne
csrrs x19, fflags, x0
csrrci x13, dscratch1, 31
froundnx.s f18, f17, dyn
csrrs x14, fflags, x0
srli x17, x15, 16
fleq.d x20, f19, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f20, f13, rup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x15
fence.tso
fence ow, orw
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjx.d f17, f17, f14
csrrs x17, fflags, x0
sub x18, x16, x17
c.addw x14, x14
li x2, 2415919032
c.ldsp x15, 16(sp)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 4(x12)
csrrs x14, fflags, x0
fcvtmod.w.d x16, f15, rtz
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x20
fence.i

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