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
li x13, 0xcbb2279a1fe515e1
li x14, 0xc8142b12209383de
li x15, 0x78a862c565a24d2f
li x16, 0x27f6360ed63012ca
li x17, 0x6bf311c9d847978f
li x18, 0xeffb70f957abc504
li x19, 0xd3d28a460850b093
li x20, 0x8058c65a6ebd8a87
li x8, 0x59c477177c47a55a
fmv.d.x f13, x8
li x8, 0x63802339dc8f33ef
fmv.d.x f14, x8
li x8, 0xda0357026790eaea
fmv.d.x f15, x8
li x8, 0x3d676e322205cc4f
fmv.d.x f16, x8
li x8, 0xcad5fd4b3710e96e
fmv.d.x f17, x8
li x8, 0x7eda8a53af266ded
fmv.d.x f18, x8
li x8, 0xd524efcedf0744ca
fmv.d.x f19, x8
li x8, 0x1b0cad53693b24b0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfc7994913cb00f18
sd x10, 0(x9)
li x10, 0xdffc0ed87a315b59
sd x10, 8(x9)
li x10, 0xb07b8eb57cd0cfc1
sd x10, 16(x9)
li x10, 0x5bcb89ee7c68ce24
sd x10, 24(x9)
li x10, 0x559cf148aefe06a2
sd x10, 32(x9)
li x10, 0xa218c38cb4d38bcb
sd x10, 40(x9)
li x10, 0xe58b1eadcff39bff
sd x10, 48(x9)
li x10, 0x42cbee51f0811ac5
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
csrrwi x19, mtval2, 16
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 3(x8)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x20
remw x14, x20, x20
mulh x20, x18, x13
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x18
fcvt.l.d x15, f16, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
fence.i
c.ebreak
flt.s x19, f13, f20
csrrs x15, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f18, f13, f20
csrrs x17, fflags, x0
fmv.x.d x16, f20
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x19, fflags, x0
or x18, x16, x13
andi x17, x18, 863
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f18, f13, f19
csrrs x14, fflags, x0
feq.d x19, f14, f14
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 3
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x20, x15
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x19, x13
c.ebreak
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x15
fsub.d f14, f16, f14, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x13, x16
fence.tso
fmaxm.s f14, f14, f15
csrrs x20, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fcvt.d.s f19, f17
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
mulh x14, x18, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
fleq.s x15, f14, f19
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x18, f14
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x14
c.or x15, x15
fence.i
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x14, x17, 26
fcvt.wu.s x19, f14, dyn
csrrs x19, fflags, x0
addiw x18, x15, 1213
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
lui x20, 774144
li x11, 2415919036
ld x18, 10(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x13
fmadd.d f17, f17, f20, f14, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 9(x12)
fsgnjn.d f18, f17, f14
csrrs x14, fflags, x0
fmsub.s f14, f17, f17, f16, rtz
csrrs x20, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f19, f15, rne
csrrs x17, fflags, x0
fsgnjx.s f20, f19, f17
csrrs x20, fflags, x0
c.addw x15, x13
fltq.s x18, f13, f20
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x9)
csrrs x19, fflags, x0
ori x15, x20, -1878
fmv.x.d x18, f19
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x15
li x10, 2415919044
lw x15, 5(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f18, f20, f16, f16, rmm
csrrs x13, fflags, x0
mulh x14, x15, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
slt x14, x17, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2126647679 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 31729738 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f15, f20, f18
csrrs x19, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 6(x12)
fence.i
fleq.s x20, f16, f20
csrrs x15, fflags, x0
fcvt.d.l f17, x17, rne
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand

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