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
li x13, 0x5c3c0f4a5935407c
li x14, 0x8e09142a6cfb93f5
li x15, 0x20709a2731e0c7b4
li x16, 0x580dbc896c7aa89a
li x17, 0x2835f900ed10a505
li x18, 0x933c45857db180cf
li x19, 0x28ad0369937a6a25
li x20, 0x98a5a4d791d65a13
li x8, 0x108b5deca3a122e9
fmv.d.x f13, x8
li x8, 0x546c5ed7225a6c1
fmv.d.x f14, x8
li x8, 0xddb83b3ba205df8c
fmv.d.x f15, x8
li x8, 0xade9dd3867048170
fmv.d.x f16, x8
li x8, 0xc240c5414637985e
fmv.d.x f17, x8
li x8, 0x6223109b8397a164
fmv.d.x f18, x8
li x8, 0x33ff660aeef76be5
fmv.d.x f19, x8
li x8, 0xc21581182eb761c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaa5b426cfea13f23
sd x10, 0(x9)
li x10, 0x160edd6c50b0f303
sd x10, 8(x9)
li x10, 0xccbde16883683067
sd x10, 16(x9)
li x10, 0x2589b327aad51bbf
sd x10, 24(x9)
li x10, 0x55b640bf5c0d7830
sd x10, 32(x9)
li x10, 0x6d8cb609b7a1d05
sd x10, 40(x9)
li x10, 0x6cbae6d340f4df23
sd x10, 48(x9)
li x10, 0xb84570c568c33dba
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
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 43
flt.s x19, f16, f16
csrrs x13, fflags, x0
fleq.s x14, f17, f19
csrrs x13, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x18, f18, f15
csrrs x15, fflags, x0
mul x18, x14, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x15
divuw x17, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x13, f14
csrrs x20, fflags, x0
c.add x19, x14
sltiu x17, x16, -1556
c.ebreak
fmin.s f15, f15, f20
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x20
fcvt.lu.d x13, f20, dyn
csrrs x17, fflags, x0
fsgnjn.s f19, f14, f20
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fsqrt.d f20, f18, rdn
csrrs x14, fflags, x0
fround.d f13, f20, rmm
csrrs x20, fflags, x0
mulhsu x19, x13, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x16, x19, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x14, f18, f18
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x13, x17
c.sub x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
li x8, 2415919045
c.sd x14, 16(x8)
mulh x15, x17, x19
fnmsub.s f17, f17, f14, f19, dyn
csrrs x14, fflags, x0
fsub.d f14, f13, f17, dyn
csrrs x19, fflags, x0
slt x16, x19, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f17, x18
csrrs x20, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f19, 32768.0
csrrs x13, fflags, x0
fence.i
xor x15, x18, x17
li x12, 2415919040
flw f19, 6(x12)
csrrs x16, fflags, x0
divu x13, x16, x18
fcvt.l.d x18, f18, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919046
c.lw x14, 8(x11)
fadd.d f19, f20, f13, dyn
csrrs x20, fflags, x0
fcvt.s.lu f19, x17, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919042
c.lw x13, 0(x8)
c.addi16sp sp, 16
srl x19, x15, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919047
sb x17, 11(x8)
fmin.d f15, f18, f15
csrrs x20, fflags, x0
li x12, 2415919032
lh x15, 16(x12)
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x17, x19, x16
c.li x16, 29
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x17, x16, x16
fltq.s x20, f17, f16
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3221658464 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f17, f16, f16, f20, rne
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x13, -1233
mulhsu x20, x14, x20
li x16, -2686346508725308404
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, dpc, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x16, x13, x15
fence.i
csrrci x17, cycle, 4
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x14
fence.i
fleq.s x13, f16, f19
csrrs x16, fflags, x0
slliw x13, x19, 5
fmsub.s f13, f20, f17, f19, rtz
csrrs x15, fflags, x0
fence.i
c.sub x14, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand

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