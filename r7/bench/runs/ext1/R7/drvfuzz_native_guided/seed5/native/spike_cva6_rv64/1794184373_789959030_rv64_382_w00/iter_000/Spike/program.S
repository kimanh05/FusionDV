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
li x13, 0x622be45df9b2a2c
li x14, 0xdc64b7422d439ce3
li x15, 0x6d7e89293e36e364
li x16, 0x7b29c7c8aee45ee7
li x17, 0x965a752665646bf
li x18, 0x26bc2264c541dd01
li x19, 0x3d9757e81b97aa79
li x20, 0xba3f7c74cbf93a21
li x8, 0xf04f82d10ab21159
fmv.d.x f13, x8
li x8, 0x81fb05580f9c59ec
fmv.d.x f14, x8
li x8, 0x14f0a71bf56857c8
fmv.d.x f15, x8
li x8, 0x1c8f307a44b0ea63
fmv.d.x f16, x8
li x8, 0x1a48622f8101e96a
fmv.d.x f17, x8
li x8, 0x5e69c6f21a03bc85
fmv.d.x f18, x8
li x8, 0x2d8c8295501650fb
fmv.d.x f19, x8
li x8, 0x9d27a39b26818426
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x829d62d14d51dae8
sd x10, 0(x9)
li x10, 0xb2aaf9f367892896
sd x10, 8(x9)
li x10, 0xc6deb10e090d6e5
sd x10, 16(x9)
li x10, 0xd3e396f8576932c3
sd x10, 24(x9)
li x10, 0xb67727fc6c38aa31
sd x10, 32(x9)
li x10, 0x4e281c10e7a32f48
sd x10, 40(x9)
li x10, 0x5e187747dc86fd68
sd x10, 48(x9)
li x10, 0x98e410440aa15497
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
c.sub x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 8
fence.i
fmaxm.d f13, f18, f19
csrrs x13, fflags, x0
c.nop
fnmadd.d f15, f19, f16, f13, rtz
csrrs x16, fflags, x0
c.addw x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 35
fence.i
fence.i
fsgnj.d f15, f19, f13
csrrs x17, fflags, x0
fcvt.lu.s x19, f16, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.lui x16, 0xb
fltq.s x20, f16, f16
csrrs x19, fflags, x0
fltq.s x15, f13, f18
csrrs x13, fflags, x0
fence.i
c.mv x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4060930602 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1314518855 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f17, f19, f20, f20, rmm
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -24
csrrci x14, cycle, 2
fadd.d f17, f13, f15, dyn
csrrs x13, fflags, x0
li x16, 1966212696520505099
csrrs x19, dscratch0, x16
and x16, x15, x17
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x12)
li x11, 2415919041
lw x17, 6(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x14, x20
c.srai x13, 19
fminm.d f15, f18, f15
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x14
rem x19, x13, x14
divu x18, x16, x15
li x9, 2415919036
fsd f20, 7(x9)
csrrs x18, fflags, x0
fmin.s f13, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f20, f20, f18, rmm
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x14, x18, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 7
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x20
c.andi x15, 1
fli.s f19, 16.0
csrrs x14, fflags, x0
fsgnjx.d f14, f13, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x16, f15, f20
csrrs x16, fflags, x0
divu x13, x18, x17
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 15(x12)
addw x15, x19, x18
lui x15, 143360
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x15, -2
c.lui x17, 0x8
li x8, 2415919043
fsd f18, 9(x8)
csrrs x19, fflags, x0
li x12, 2415919047
lwu x18, 3(x12)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x17
fmul.s f16, f13, f13, dyn
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x13
fmadd.d f14, f19, f19, f16, rdn
csrrs x19, fflags, x0
fdiv.d f19, f16, f16, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x15, x16, x14
li x15, -4386965253598955695
csrrw x20, instret, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
c.subw x13, x13
fadd.d f18, f20, f14, rtz
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 24
remu x14, x14, x15
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1478282383375068975 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9121308848355984690 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x14, x14, -27
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rne
csrrs x16, fflags, x0
divu x16, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f14, f18, f14, dyn
csrrs x13, fflags, x0
c.andi x13, 29
li x14, 0
csrrw x19, frm, x14
fclass.s x18, f15
csrrs x17, fflags, x0
fence.i
fence.i
fence.i
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence orw, i
andi x15, x14, 2024
xori x18, x15, 1452
subw x20, x14, x15
fsub.d f20, f20, f18, rne
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup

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