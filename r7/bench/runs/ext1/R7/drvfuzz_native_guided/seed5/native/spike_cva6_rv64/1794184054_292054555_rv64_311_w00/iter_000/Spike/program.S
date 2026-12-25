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
li x13, 0xa261d344b5b7280e
li x14, 0x50a4949a308eb209
li x15, 0x4cfdd696abb089aa
li x16, 0xb5941ebb3cc6b055
li x17, 0x5cdf4e7418eea821
li x18, 0x8b49628ec7f6678d
li x19, 0x43f03e9da2cd5b19
li x20, 0x223157818cff0602
li x8, 0xa2a3e4ebaa2d1cce
fmv.d.x f13, x8
li x8, 0xee8552fbb8022c4
fmv.d.x f14, x8
li x8, 0xbf843051b9d67ed8
fmv.d.x f15, x8
li x8, 0x95dad97dbfd50280
fmv.d.x f16, x8
li x8, 0xa7e516b9255399cf
fmv.d.x f17, x8
li x8, 0x2441e5d393c6b7c0
fmv.d.x f18, x8
li x8, 0x97ff189fb7fdbb61
fmv.d.x f19, x8
li x8, 0x8146032c38287cd4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb480de71202672ad
sd x10, 0(x9)
li x10, 0x9a540df2ce214c64
sd x10, 8(x9)
li x10, 0x4d2605fe517a8aa7
sd x10, 16(x9)
li x10, 0x4183f65d9ecf0fc7
sd x10, 24(x9)
li x10, 0x638fda082877edd7
sd x10, 32(x9)
li x10, 0xba0774758b019ca2
sd x10, 40(x9)
li x10, 0x44c130ee3d505c10
sd x10, 48(x9)
li x10, 0x37741979af57aec5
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
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919039
flw f13, 1(x10)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x18, f20, rup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f16, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x15, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f19, f15, f15, rtz
csrrs x16, fflags, x0
li x11, 2415919054
lhu x17, 12(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x16, fflags, x0
fence.i
c.lui x14, 0xffffa
fence.i
li x16, 9
csrrs x18, fflags, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 12
c.addiw x17, -6
li x10, 2415919041
lh x17, 2(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x19, x15, x17
mulh x14, x18, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x20
fmaxm.s f19, f16, f17
csrrs x15, fflags, x0
li x2, 2415919049
c.swsp x19, 0(sp)
fnmadd.s f16, f20, f20, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x20
fence.i
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x17
slti x13, x13, -1925
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 236982185 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1839090352 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 3929428554547387052
csrrw x20, dpc, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x20, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rne
csrrs x18, fflags, x0
fcvt.l.d x17, f18, dyn
csrrs x20, fflags, x0
fltq.d x14, f13, f13
csrrs x14, fflags, x0
fmul.s f16, f19, f19, rup
csrrs x13, fflags, x0
fsub.d f15, f16, f14, dyn
csrrs x20, fflags, x0
fcvt.wu.d x18, f14, dyn
csrrs x15, fflags, x0
fmsub.d f17, f17, f19, f15, rtz
csrrs x14, fflags, x0
fltq.d x20, f19, f13
csrrs x14, fflags, x0
csrrsi x18, fflags, 23
or x15, x13, x14
sll x19, x16, x16
andi x16, x17, 260
li x2, 2415919042
c.ldsp x17, 16(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
froundnx.d f20, f13, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x13, 1
li x13, 88
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x16, fcsr, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f18, x13
csrrs x18, fflags, x0
fence.i
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
or x17, x18, x13
fleq.s x17, f18, f13
csrrs x16, fflags, x0
srl x20, x15, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x14, x19
fmv.x.w x20, f19
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x13, x18
fsub.s f16, f16, f19, rmm
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x17, x13
fleq.d x15, f19, f14
csrrs x18, fflags, x0
andi x16, x18, 894
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2958438682570460205 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -297052086370544556 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.d f19, f20, f19, rdn
csrrs x13, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x20, fflags, x0
fmv.x.w x13, f19
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
subw x14, x20, x20
csrrwi x13, dscratch1, 27
fence.i
divw x14, x18, x20
li x13, 4324116597523927576
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, dyn
csrrs x14, fflags, x0
c.add x15, x19
fminm.s f19, f20, f19
csrrs x19, fflags, x0
fence.i
fle.s x16, f14, f14
csrrs x14, fflags, x0
li x14, 2331046290877855624
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, dpc, x14
c.and x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
fcvt.lu.s x14, f18, rtz
csrrs x19, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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