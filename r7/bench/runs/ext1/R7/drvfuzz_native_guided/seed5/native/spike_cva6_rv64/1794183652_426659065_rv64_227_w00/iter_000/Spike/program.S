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
li x13, 0x8381cd4cfca59904
li x14, 0xe44236a3230d6eb5
li x15, 0x6970069250d18ba2
li x16, 0x3d74f572caa53419
li x17, 0x3370f376e7fa4237
li x18, 0x15a6fc3c10dcf6b1
li x19, 0x603e6defc6d50d41
li x20, 0x1bc6f5e6b30f5d0f
li x8, 0xff291bff9aaa9d8a
fmv.d.x f13, x8
li x8, 0x67f3dfcd13112f41
fmv.d.x f14, x8
li x8, 0x799b3964aced06b6
fmv.d.x f15, x8
li x8, 0xa3e654860baf1700
fmv.d.x f16, x8
li x8, 0x228eb9fd38a634df
fmv.d.x f17, x8
li x8, 0xd4723fe0d16ebac3
fmv.d.x f18, x8
li x8, 0x49af0d4cc4de4850
fmv.d.x f19, x8
li x8, 0x5e7d0887200528cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeff98fcbb42bcc86
sd x10, 0(x9)
li x10, 0x7ac0371691bf6ec6
sd x10, 8(x9)
li x10, 0xb4e2f9ab6b6911cf
sd x10, 16(x9)
li x10, 0xd463b0306fbac087
sd x10, 24(x9)
li x10, 0xfdade6d2f4c23455
sd x10, 32(x9)
li x10, 0x22625a47e633054
sd x10, 40(x9)
li x10, 0x351798b7fda66f83
sd x10, 48(x9)
li x10, 0x9a924d8424b4c5ab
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
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.srai x14, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x14, 1349
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x15, x14
fsgnjx.s f14, f19, f19
csrrs x19, fflags, x0
fcvt.d.w f17, x19
csrrs x14, fflags, x0
fsgnjn.d f18, f16, f16
csrrs x19, fflags, x0
remw x20, x18, x15
fence.i
flt.s x17, f14, f15
csrrs x14, fflags, x0
fleq.s x14, f20, f16
csrrs x16, fflags, x0
fmin.d f13, f15, f15
csrrs x13, fflags, x0
fence.i
or x13, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
froundnx.d f18, f18, rup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x19, -23
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x19, 1544
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x13, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919050
lw x20, 7(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919039
c.sd x13, 0(x10)
andi x16, x14, 1549
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x13, -20
fmadd.d f18, f15, f13, f16, dyn
csrrs x14, fflags, x0
slliw x17, x16, 31
fence.i
c.mv x20, x14
fmaxm.s f20, f13, f13
csrrs x16, fflags, x0
sll x20, x14, x18
fmv.x.d x19, f17
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 1(x10)
csrrs x17, fflags, x0
divw x18, x17, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
divu x20, x17, x20
li x11, 2415919044
c.sd x15, 0(x11)
rem x15, x20, x17
fround.d f16, f17, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x19, f18
csrrs x18, fflags, x0
fence.tso
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x19
fcvt.s.l f16, x15, rne
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2493932590 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3193640811 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2528736930644599239
csrrc x19, mscratch, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x20
mulh x18, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x18, x17, x19
divw x18, x18, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 30
c.lui x16, 0xfffe3
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
fcvt.s.lu f18, x20, rtz
csrrs x14, fflags, x0
fsqrt.s f17, f20, rne
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x14, x17, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x18, fflags, x0
c.sub x13, x13
li x18, 3000507654876576664
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x17, instret, x18
fence.i
fmul.s f18, f13, f16, rtz
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x19
li x2, 2415919045
c.lwsp x15, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x14, f17, f17
csrrs x15, fflags, x0
fence.i
c.addi x18, -10
fence.i
fnmadd.d f15, f17, f17, f19, rup
csrrs x19, fflags, x0
csrrwi x15, dscratch0, 8
flt.s x15, f20, f20
csrrs x15, fflags, x0
li x8, 2415919050
sd x16, 0(x8)
fltq.s x13, f16, f15
csrrs x20, fflags, x0
fsgnjx.s f17, f13, f17
csrrs x14, fflags, x0
fcvt.s.lu f14, x20, rdn
csrrs x17, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rup # Post data-sensitive cleanup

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