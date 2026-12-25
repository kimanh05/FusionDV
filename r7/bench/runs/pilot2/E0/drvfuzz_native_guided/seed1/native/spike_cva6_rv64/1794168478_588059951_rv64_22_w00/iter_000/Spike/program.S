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
li x13, 0xde421a79ca6151fb
li x14, 0x15c62ff1ec911170
li x15, 0xa0613ef6a76ba754
li x16, 0x9a564926b57f4459
li x17, 0x24a884e2d4be9518
li x18, 0x8b7634ca2baea5e1
li x19, 0xb8645d5d6b754e01
li x20, 0xd523d323f530dd02
li x8, 0x5ad4831a15cfa6cb
fmv.d.x f13, x8
li x8, 0x1982d64ed19ba126
fmv.d.x f14, x8
li x8, 0xe0e237103a4bf1be
fmv.d.x f15, x8
li x8, 0xa78c3a8b7e5fa06f
fmv.d.x f16, x8
li x8, 0x44a968377dd3ec99
fmv.d.x f17, x8
li x8, 0x3bf44082d29693f3
fmv.d.x f18, x8
li x8, 0x7f40dbb62845a296
fmv.d.x f19, x8
li x8, 0x91b73948688c446f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x283de4ccd6d706e2
sd x10, 0(x9)
li x10, 0x4e1aa56dde8f41be
sd x10, 8(x9)
li x10, 0xc8a67a208a28e943
sd x10, 16(x9)
li x10, 0x794990968303fc07
sd x10, 24(x9)
li x10, 0x94523ac13b70087a
sd x10, 32(x9)
li x10, 0x280d3680d1249252
sd x10, 40(x9)
li x10, 0x6944a16c8ffdac15
sd x10, 48(x9)
li x10, 0xd1d7c30f205fcfa0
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
or x15, x19, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f16, f18, f18, f14, dyn
csrrs x15, fflags, x0
fnmadd.d f14, f20, f20, f15, rup
csrrs x15, fflags, x0
fcvt.s.l f20, x19, dyn
csrrs x14, fflags, x0
c.nop
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f17, f17, f17
csrrs x18, fflags, x0
li x14, 640309814212985799
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f17, x18, rmm
csrrs x18, fflags, x0
fmv.x.d x17, f16
csrrs x14, fflags, x0
li x11, 2415919063
sd x17, 14(x11)
fcvt.s.l f15, x18, rup
csrrs x15, fflags, x0
remw x19, x20, x20
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 15(x10)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x19, f20, rne
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x10, 2415919048
c.sw x14, 4(x10)
fadd.s f16, f19, f17, rne
csrrs x19, fflags, x0
fence.i
ori x18, x16, 1253
divw x18, x19, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x15, x18, x18
li x11, 2415919042
lb x17, 14(x11)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 18
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 23
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x18, fflags, x0
sub x18, x15, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x20, x19
fence.i
fdiv.s f13, f15, f18, rup
csrrs x14, fflags, x0
csrrci x14, dscratch1, 23
li x12, 2415919036
c.lw x13, 12(x12)
fence.i
fmax.s f20, f15, f15
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x18
fence.i
mulw x16, x18, x14
li x11, 2415919048
fsw f14, 6(x11)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f19, f18, f19
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x13, x16
flt.s x16, f20, f18
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 7(x12)
csrrs x17, fflags, x0
and x20, x15, x20
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 6(x8)
csrrs x20, fflags, x0
li x12, 2415919038
sd x13, 9(x12)
fmul.d f18, f20, f15, rne
csrrs x19, fflags, x0
fli.s f17, 1.5
csrrs x13, fflags, x0
sll x15, x19, x17
fence.i
c.lui x13, 0xfffee
c.or x15, x14
divu x13, x15, x15
fdiv.d f16, f13, f13, dyn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x20, x20, 21
fence.i
mulh x20, x15, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x13, x14, 58
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x10)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2957316195504915180 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 750130574464082758 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f20, f18, f17, rmm
csrrs x19, fflags, x0
li x10, 2415919066
lh x17, 13(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 25
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x20, 1539
mulw x19, x15, x20
fcvt.d.l f20, x13, rne
csrrs x13, fflags, x0
sraw x16, x13, x13
li x13, 22
csrrw x16, fflags, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup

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