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
li x13, 0x761989bf11e22357
li x14, 0xfda23e9145eb7b4b
li x15, 0x7bc756178409d477
li x16, 0x16ef8f9a677eac95
li x17, 0x9abd3ab1112bbc
li x18, 0x1c4da2e2b3f28375
li x19, 0xf8f20799980b33c4
li x20, 0xea630bc04aaa1208
li x8, 0xdf535f9109685deb
fmv.d.x f13, x8
li x8, 0x1d0f9587452a92be
fmv.d.x f14, x8
li x8, 0x991abfea4082e767
fmv.d.x f15, x8
li x8, 0x66398d56ce5e0b17
fmv.d.x f16, x8
li x8, 0xc280a5b91dd88c20
fmv.d.x f17, x8
li x8, 0x85c6d85df0fbb5c2
fmv.d.x f18, x8
li x8, 0xa9d380b8ab11eec9
fmv.d.x f19, x8
li x8, 0xce23b3899b132424
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbed4a76eda255504
sd x10, 0(x9)
li x10, 0xf3ab5fbb62e5ebfc
sd x10, 8(x9)
li x10, 0x86cc78919e3717e3
sd x10, 16(x9)
li x10, 0xe66f401dfe85dcca
sd x10, 24(x9)
li x10, 0xec105b19bfc4fb28
sd x10, 32(x9)
li x10, 0xa582621f445a3c3f
sd x10, 40(x9)
li x10, 0x8b548095e19745f7
sd x10, 48(x9)
li x10, 0x27bf42ea2a4aece7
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
fence.i
c.ebreak
csrrwi x17, mscratch, 10
li x10, 2415919040
fld f15, 6(x10)
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 9(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1444
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
slti x18, x14, 1067
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x15, fflags, x0
fcvt.wu.s x18, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x19, x14, x16
li x2, 2415919048
c.sdsp x14, 0(sp)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x14, x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x12)
c.andi x13, -17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x16, x16
sraw x14, x15, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 7(x10)
fence.i
li x2, 2415919036
c.ldsp x19, 8(sp)
fence.i
fsgnjn.d f15, f20, f20
csrrs x14, fflags, x0
fmv.w.x f15, x15
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x16
mul x15, x13, x16
fminm.d f19, f18, f14
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f15, f16, f17
csrrs x16, fflags, x0
c.lui x19, 0xe
slli x16, x15, 49
fcvt.s.w f13, x20, dyn
csrrs x14, fflags, x0
flt.s x19, f19, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x19, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x16
fcvt.s.wu f16, x17, rne
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrwi x19, mtval2, 26
c.nop
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 4(x9)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1126521134 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f20, f14, f17, rmm
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fminm.s f20, f20, f19
csrrs x16, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919062
lb x19, 13(x12)
fcvt.lu.s x14, f15, dyn
csrrs x16, fflags, x0
csrrci x14, mcause, 28
csrrsi x13, fflags, 28
remuw x19, x17, x16
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 13(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4161439146 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2324440716 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f16, f20, f16, f17, dyn
csrrs x14, fflags, x0
mulhsu x15, x17, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
fcvt.d.s f17, f15
csrrs x17, fflags, x0
c.srli x13, 21
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919055
fsw f19, 8(x9)
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
c.and x13, x15
remuw x14, x14, x20
sltiu x17, x14, -248
fcvt.w.s x16, f15, rne
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x18
fence.i
li x8, 2415919048
c.sw x15, 4(x8)
srl x19, x14, x13
remuw x13, x17, x17
sltiu x18, x13, -897
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rmm
csrrs x17, fflags, x0
li x11, 2415919061
c.ld x13, 8(x11)
fence.i
c.ebreak
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x16
fence.i
divu x20, x15, x19
fcvt.s.d f19, f15, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srli x13, x15, 37
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x15, x16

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