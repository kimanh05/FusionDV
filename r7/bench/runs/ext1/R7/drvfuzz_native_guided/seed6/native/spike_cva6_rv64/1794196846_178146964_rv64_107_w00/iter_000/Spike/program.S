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
li x13, 0x11386cc1e9b93c68
li x14, 0xf85e51e0d7e34dc6
li x15, 0xbdc0d8d651f1bfad
li x16, 0xc2aae39ca077ebfa
li x17, 0x473cbe0bf4d32093
li x18, 0xbb0ee44faaf1477c
li x19, 0x93aed591bc0a33ae
li x20, 0xa3a7355ca0a684ad
li x8, 0xacd298eaa2f8c665
fmv.d.x f13, x8
li x8, 0xdc6fbeb24b3b6639
fmv.d.x f14, x8
li x8, 0x2127eb1dea89409b
fmv.d.x f15, x8
li x8, 0x9ef477d63207199d
fmv.d.x f16, x8
li x8, 0xefe69628d7349e9
fmv.d.x f17, x8
li x8, 0x82d2e726669769f4
fmv.d.x f18, x8
li x8, 0x60c8a57dc4480e4a
fmv.d.x f19, x8
li x8, 0x5fccbfc695fc2ad2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x426372983787e320
sd x10, 0(x9)
li x10, 0xb38f8d40491b0673
sd x10, 8(x9)
li x10, 0x5455853ecdda1ab7
sd x10, 16(x9)
li x10, 0x3e14ce71ddd35100
sd x10, 24(x9)
li x10, 0x235191a83174ee7
sd x10, 32(x9)
li x10, 0x35b5efd47c190dff
sd x10, 40(x9)
li x10, 0x46c0ba4d40bfde30
sd x10, 48(x9)
li x10, 0x490834dfd0a33b15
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
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x19, fflags, x0
fsqrt.d f17, f18, rne
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x13
fminm.d f15, f18, f17
csrrs x15, fflags, x0
fcvt.l.s x15, f13, rup
csrrs x20, fflags, x0
fence.i
fcvt.lu.d x17, f18, rup
csrrs x19, fflags, x0
ori x17, x19, -870
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x19, x16
fence.i
rem x17, x16, x16
subw x14, x20, x13
fmax.s f17, f16, f14
csrrs x20, fflags, x0
fminm.s f17, f20, f20
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 872448
fsgnj.s f14, f14, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f16, f13, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x18, f13, dyn
csrrs x17, fflags, x0
lui x13, 4096
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -1013
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x18, x20
csrrsi x15, time, 3
li x8, 2415919042
c.lw x15, 16(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x15, 55
mul x20, x13, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 15(x10)
slt x17, x17, x19
divu x14, x14, x18
fmadd.s f17, f15, f17, f17, dyn
csrrs x15, fflags, x0
fmax.s f18, f14, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919056
c.sdsp x15, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
or x19, x14, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x14, 941
c.li x19, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsgnjn.d f17, f19, f17
csrrs x17, fflags, x0
ori x16, x14, -1206
fsub.s f18, f15, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0xffff4
c.nop
c.xor x13, x13
slt x14, x15, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
c.nop
fence.i
c.or x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 7291934797409162825
csrrc x18, mtval2, x14
divuw x17, x15, x17
fclass.d x16, f16
csrrs x20, fflags, x0
fcvt.d.w f18, x20
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x17, x14
fdiv.s f15, f16, f18, rne
csrrs x14, fflags, x0
fcvt.lu.d x13, f16, dyn
csrrs x20, fflags, x0
mulhu x18, x19, x13
fle.d x18, f16, f19
csrrs x19, fflags, x0
fltq.s x19, f18, f16
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x17
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
mulw x14, x17, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, rne
csrrs x18, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x14, x14
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 15(x12)
fmaxm.d f19, f15, f19
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fadd.d f19, f20, f19, rmm
csrrs x15, fflags, x0
li x14, -2666892887439260151
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, mscratch, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
fence.i
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fmax.d f15, f14, f19
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x14
divuw x17, x16, x15
fminm.s f15, f15, f18
csrrs x13, fflags, x0
sraw x15, x19, x15
fminm.s f15, f20, f13
csrrs x15, fflags, x0
fcvt.lu.d x15, f17, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rdn # Post data-sensitive cleanup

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