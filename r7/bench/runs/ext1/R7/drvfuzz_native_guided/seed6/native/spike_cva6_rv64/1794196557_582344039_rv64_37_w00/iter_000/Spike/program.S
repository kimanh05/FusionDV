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
li x13, 0x9a524df3ca2f79c2
li x14, 0xa5dce73070b3ac20
li x15, 0x7efd2bdf763fc80d
li x16, 0x5298881093f648d3
li x17, 0x36ada68da195c54a
li x18, 0xd29219ec818d57a7
li x19, 0x7ce4945d7ca11a56
li x20, 0xa661f10258ca3ca1
li x8, 0x5d5433e93763d37a
fmv.d.x f13, x8
li x8, 0xea0e23e46b5ccb7a
fmv.d.x f14, x8
li x8, 0x5594edcb01084f3f
fmv.d.x f15, x8
li x8, 0x2253ea93eea6cfcc
fmv.d.x f16, x8
li x8, 0x87132a6ed4620177
fmv.d.x f17, x8
li x8, 0xea0e1d0ad7f2c340
fmv.d.x f18, x8
li x8, 0xc7a1b1f1427ba957
fmv.d.x f19, x8
li x8, 0xa50c7e2649ee89bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xff8008d38d993602
sd x10, 0(x9)
li x10, 0xb90386761973a73
sd x10, 8(x9)
li x10, 0xae48a526421d43d0
sd x10, 16(x9)
li x10, 0x127292b797a6ba5c
sd x10, 24(x9)
li x10, 0x8cfed53f929e9698
sd x10, 32(x9)
li x10, 0x24323aaed60a008a
sd x10, 40(x9)
li x10, 0x3fa6e34d683a211c
sd x10, 48(x9)
li x10, 0xb21edca240fcc9fb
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
fleq.s x17, f13, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
rem x14, x15, x20
li x12, 2415919055
lhu x18, 5(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4037492700 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3346110931 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x14, f18
csrrs x19, fflags, x0
csrrsi x20, instret, 10
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x18
li x8, 2415919045
sd x19, 3(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
froundnx.s f13, f15, rne
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x14, x15
fnmadd.s f13, f19, f14, f18, dyn
csrrs x18, fflags, x0
c.mv x14, x18
fmax.d f17, f17, f15
csrrs x17, fflags, x0
li x9, 2415919059
c.ld x15, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x16
fmv.d.x f15, x17
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 12(x11)
csrrs x13, fflags, x0
fence.i
fmadd.s f13, f13, f17, f14, rne
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 18
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rtz
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x18, x14, x20
srai x14, x17, 26
fsgnjn.d f20, f13, f15
csrrs x16, fflags, x0
srl x16, x17, x19
rem x15, x18, x17
c.nop
c.addi16sp sp, 16
div x20, x20, x17
fence.i
flt.d x17, f19, f13
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x15
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x17
fence.tso
li x8, 2415919068
lb x15, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x16, -17
fence.i
li x12, 2415919056
fsd f18, 1(x12)
csrrs x13, fflags, x0
fcvtmod.w.d x13, f17, rtz
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x18, -26
fmadd.s f15, f16, f20, f15, dyn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -865
fcvt.w.s x14, f20, dyn
csrrs x17, fflags, x0
c.mv x13, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x14, fflags, x0
fcvt.d.wu f16, x13
csrrs x16, fflags, x0
fcvt.s.d f16, f13, dyn
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 24
fcvt.d.wu f13, x18
csrrs x15, fflags, x0
sub x17, x16, x19
fence.i
fence.i
c.lui x14, 0xffff6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6365355657604202919 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8259595757181132225 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f16, f17, f14
csrrs x19, fflags, x0
c.li x14, 27
fnmsub.d f14, f20, f20, f17, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x17
csrrsi x15, fflags, 28
fmax.d f17, f16, f13
csrrs x14, fflags, x0
fence.i
mulhsu x18, x13, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fleq.s x19, f16, f13
csrrs x16, fflags, x0
xor x18, x19, x15
rem x19, x16, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x12)
fli.d f20, 0x1.0p-7
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x19, x16, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
fltq.d x20, f18, f13
csrrs x19, fflags, x0
divw x20, x13, x16
fleq.s x13, f13, f14
csrrs x13, fflags, x0
li x9, 2415919038
fld f16, 12(x9)
csrrs x13, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f15, f14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919060
c.sdsp x16, 0(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand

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