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
li x13, 0x6061b1e37fab49ee
li x14, 0xff56fa3db560a609
li x15, 0xa142849ababf3f39
li x16, 0x137231ba2e000ea
li x17, 0x1841228ad5dab8fd
li x18, 0x48a7351016930f7
li x19, 0xa9a2f95da994b307
li x20, 0xf4612342b60dd6f8
li x8, 0xda3d3b48dab93c42
fmv.d.x f13, x8
li x8, 0x9c112834176cf5b9
fmv.d.x f14, x8
li x8, 0x29f4c66740ffac28
fmv.d.x f15, x8
li x8, 0x3ba489447156b4a7
fmv.d.x f16, x8
li x8, 0x75bb8d37df5b54b5
fmv.d.x f17, x8
li x8, 0x5ec53b756f00a69c
fmv.d.x f18, x8
li x8, 0xc86786bbb96ea1b2
fmv.d.x f19, x8
li x8, 0x9edb03aa7595d117
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x77c127b674cd5770
sd x10, 0(x9)
li x10, 0x26917cf3aef11aef
sd x10, 8(x9)
li x10, 0xf2d5b1476f5e6fc4
sd x10, 16(x9)
li x10, 0x1b0ac0a654ec676e
sd x10, 24(x9)
li x10, 0x2bb0466efeb32cab
sd x10, 32(x9)
li x10, 0x1a9eff1096623339
sd x10, 40(x9)
li x10, 0xd991a5c5ad8ddccc
sd x10, 48(x9)
li x10, 0xcde027ac4aa0895
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 4(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
fence r, or
li x2, 2415919042
c.swsp x17, 16(sp)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -5079020647277615356 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1553745182263158635 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x15, x15
srai x13, x17, 14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 54
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x13, fflags, x0
fence.i
fmaxm.s f13, f17, f14
csrrs x13, fflags, x0
li x8, 2415919069
sh x17, 8(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
c.add x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x13, f20, f17
csrrs x19, fflags, x0
li x17, -933862720150330157
csrrc x19, mtval, x17
rem x13, x19, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x17, x20, 13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 6(x12)
xori x14, x15, -1077
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 14(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f18, f16, f14
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.lu f13, x16, dyn
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
div x16, x14, x14
fcvt.d.s f19, f19
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
mulhsu x18, x18, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -376
fence.i
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 14(x12)
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x15, x13, x14
c.nop
c.ebreak
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7944483644775974062 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
mulw x15, x18, x13
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 14(x11)
fmaxm.d f16, f15, f13
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x20
fsgnjx.s f18, f15, f15
csrrs x19, fflags, x0
fltq.d x20, f15, f18
csrrs x14, fflags, x0
fnmadd.d f15, f17, f15, f18, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x20, 253952
li x10, 2415919066
fld f14, 10(x10)
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x19, x15
mulw x19, x15, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x15, x14, x17
fcvt.s.lu f20, x17, rtz
csrrs x15, fflags, x0
fmaxm.s f17, f18, f14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919055
lhu x20, 11(x8)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 6(x9)
csrrs x18, fflags, x0
c.addiw x17, -7
fmv.d.x f20, x15
csrrs x18, fflags, x0
fminm.s f14, f15, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f17, f18, f17
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x17, 23
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x15, f19
csrrs x18, fflags, x0
fence.i
fence.tso
fence.i
fcvt.s.w f19, x13, dyn
csrrs x13, fflags, x0
div x13, x14, x18
csrrsi x20, instret, 30
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x13
remw x15, x19, x19
fsqrt.d f20, f19, dyn
csrrs x19, fflags, x0
flt.s x17, f17, f16
csrrs x14, fflags, x0
fence.i
divw x13, x15, x20
fence.i
c.li x16, -26
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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