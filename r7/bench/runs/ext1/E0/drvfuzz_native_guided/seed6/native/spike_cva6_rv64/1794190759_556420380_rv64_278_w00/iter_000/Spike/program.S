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
li x13, 0x71f4cc3caf6b4dc1
li x14, 0xdb5bd12fe61d717f
li x15, 0xe6a337ee3405200d
li x16, 0x186aeee871ba1214
li x17, 0x428f603da2eaeb4f
li x18, 0x445de8cbaa743087
li x19, 0xb4046a1f4afb9a55
li x20, 0xcd681596059ff9a7
li x8, 0xffd066680e6b7a2c
fmv.d.x f13, x8
li x8, 0x630fcbc4f16bce2c
fmv.d.x f14, x8
li x8, 0xf60c10f078ab0e88
fmv.d.x f15, x8
li x8, 0x5b8062df5a8c9c78
fmv.d.x f16, x8
li x8, 0xe9430ec81a9dc389
fmv.d.x f17, x8
li x8, 0xc7c8428a6d55219b
fmv.d.x f18, x8
li x8, 0xa78b197aae8d12bd
fmv.d.x f19, x8
li x8, 0xbd50642152b9f0a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2bf90ea42f80e941
sd x10, 0(x9)
li x10, 0x886a0a957a500645
sd x10, 8(x9)
li x10, 0xe9ee122a55008a3f
sd x10, 16(x9)
li x10, 0x8ab7398def0ac5c
sd x10, 24(x9)
li x10, 0x772c5c60c5b3a6f
sd x10, 32(x9)
li x10, 0x77dd6e3778a5c9a3
sd x10, 40(x9)
li x10, 0x2d1ab33fc72e4b53
sd x10, 48(x9)
li x10, 0x174a1ca05f699cfd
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
fround.s f20, f18, rdn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x13
c.mv x20, x13
fcvt.s.lu f15, x15, rmm
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 39
c.mv x18, x20
fcvt.d.w f16, x16
csrrs x14, fflags, x0
feq.d x15, f19, f15
csrrs x20, fflags, x0
fmv.x.d x17, f14
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
lui x13, 348160
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x14
sra x13, x17, x17
fmv.d.x f19, x18
csrrs x18, fflags, x0
fminm.d f18, f18, f16
csrrs x15, fflags, x0
fmadd.d f19, f17, f20, f20, dyn
csrrs x14, fflags, x0
li x19, 7614325018219942795
csrrs x18, time, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
addw x13, x15, x17
remw x15, x18, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 0(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x11)
fence.i
c.addiw x13, 20
sra x13, x15, x14
fdiv.d f18, f17, f16, rtz
csrrs x15, fflags, x0
csrrci x17, fflags, 30
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x13
fcvt.w.d x16, f16, rtz
csrrs x20, fflags, x0
fmv.w.x f20, x13
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 16(x10)
fence.i
fdiv.d f17, f18, f20, rdn
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.lu.s x15, f15, rmm
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x13, fflags, x0
fence.i
divu x14, x15, x14
fsgnj.s f13, f19, f18
csrrs x17, fflags, x0
fsgnj.d f14, f13, f20
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f13, f19, f13, dyn
csrrs x17, fflags, x0
li x9, 2415919064
c.ld x15, 16(x9)
fence.i
sllw x19, x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
mul x20, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f20, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x19, x16, x17
fclass.d x15, f16
csrrs x15, fflags, x0
xori x19, x17, -1441
fmv.w.x f19, x17
csrrs x13, fflags, x0
fence.i
fcvt.l.s x14, f18, dyn
csrrs x17, fflags, x0
slti x19, x17, 334
li x16, 2
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x19, x18, x20
li x8, 2415919041
c.sd x15, 8(x8)
fle.s x15, f14, f15
csrrs x15, fflags, x0
csrrci x14, dscratch0, 16
fmv.w.x f19, x14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x14
fsgnjx.d f18, f15, f17
csrrs x16, fflags, x0
fence rw, or
fcvt.l.s x14, f19, dyn
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
fmin.s f16, f19, f20
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x18
li x19, 8076720868280017022
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval2, x19
fround.s f18, f20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x19
fmax.s f16, f18, f18
csrrs x17, fflags, x0
fsgnj.s f14, f16, f18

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