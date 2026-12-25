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
li x13, 0x89727c517142d74d
li x14, 0x51775214ca266e4b
li x15, 0x965e0cd6a1ef2964
li x16, 0xc5a0f3959ff0e9f3
li x17, 0x4bddeebb2e0c076d
li x18, 0xc87ddaa3b68235a
li x19, 0xebf17d38b325bed1
li x20, 0x4111f2e0bcd94aa
li x8, 0x49f04571a2839783
fmv.d.x f13, x8
li x8, 0xf1db3eab1de5bf31
fmv.d.x f14, x8
li x8, 0xae805ca4b1505522
fmv.d.x f15, x8
li x8, 0xcad136ad76e95074
fmv.d.x f16, x8
li x8, 0x6bc7b70c4dd513aa
fmv.d.x f17, x8
li x8, 0xb7912dc77e9013ae
fmv.d.x f18, x8
li x8, 0xb13ebd1a5ed47c40
fmv.d.x f19, x8
li x8, 0x8971c6f76eac0195
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xff622da55a963bbf
sd x10, 0(x9)
li x10, 0x76ff66d6b44ba53a
sd x10, 8(x9)
li x10, 0x995ef89d2008a966
sd x10, 16(x9)
li x10, 0x31f4e8d7fa82c42e
sd x10, 24(x9)
li x10, 0x2a335d5b95e07e1f
sd x10, 32(x9)
li x10, 0xf28eb0c83dc5c386
sd x10, 40(x9)
li x10, 0x510225ff5b6ca997
sd x10, 48(x9)
li x10, 0xc725566a92d6ef90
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
fence.i
srliw x20, x17, 8
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 11(x12)
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x16, fflags, x0
fence.i
fle.s x19, f14, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fadd.d f13, f18, f20, rmm
csrrs x17, fflags, x0
fltq.d x16, f20, f13
csrrs x14, fflags, x0
feq.s x15, f20, f16
csrrs x14, fflags, x0
c.lui x13, 0xfffe4
csrrwi x15, dpc, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rne
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
addi x13, x18, 213
fence.i
fle.d x16, f16, f20
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x20, fflags, x0
c.mv x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x18
divuw x15, x17, x19
c.mv x16, x16
fence.tso
sllw x20, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
remuw x18, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsqrt.d f16, f14, rdn
csrrs x17, fflags, x0
c.or x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x20, x20
fence.i
c.mv x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f16, x14
csrrs x15, fflags, x0
li x9, 2415919032
lhu x18, 8(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x18, x20, x14
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x15
li x10, 2415919032
lbu x13, 5(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1090524996
csrrw x15, dcsr, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f15, f16, f19
csrrs x15, fflags, x0
c.subw x13, x14
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x16
li x10, 2415919071
lwu x20, 3(x10)
remu x19, x18, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.d x20, f13
csrrs x16, fflags, x0
li x12, 2415919037
lbu x17, 3(x12)
slli x19, x19, 5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6382540318062775302
csrrc x17, instret, x19
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 1(x8)
feq.s x17, f14, f19
csrrs x15, fflags, x0
mul x14, x18, x13
fltq.d x15, f14, f17
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fltq.s x20, f14, f15
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x14, x20, 1384
fmax.s f16, f15, f15
csrrs x16, fflags, x0
fnmsub.d f19, f18, f18, f13, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x19, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x19, 1155
fmaxm.s f19, f17, f17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x16, fflags, x0
fence.i
slt x19, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f17, f13, f19
csrrs x13, fflags, x0
div x19, x16, x20
fence.i
li x10, 2415919042
c.ld x14, 8(x10)
fli.s f15, 0.625
csrrs x13, fflags, x0
fdiv.d f17, f18, f18, rdn
csrrs x13, fflags, x0
srli x16, x13, 52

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