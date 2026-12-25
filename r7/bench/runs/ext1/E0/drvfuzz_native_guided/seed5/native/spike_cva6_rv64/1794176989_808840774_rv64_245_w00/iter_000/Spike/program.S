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
li x13, 0x3c99eacf646744af
li x14, 0x590e47ac1c550b6e
li x15, 0xc3525ede60aaf7cf
li x16, 0xbe7130ea55c64abd
li x17, 0xce7c18ac70d8f941
li x18, 0x7c52c66637d59f69
li x19, 0x5136e0bb3ba37550
li x20, 0x70a1287591bb3f43
li x8, 0xe2d197279e01f3b
fmv.d.x f13, x8
li x8, 0xdee18c0b25f992f6
fmv.d.x f14, x8
li x8, 0x50c0d2a87424d24e
fmv.d.x f15, x8
li x8, 0x407fe292b62d5d5f
fmv.d.x f16, x8
li x8, 0x317fb87cee5d09c6
fmv.d.x f17, x8
li x8, 0xe6da2a0920fa38f1
fmv.d.x f18, x8
li x8, 0x718a983087ea342d
fmv.d.x f19, x8
li x8, 0x19f1d7033116504e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf18ed84e772daf4a
sd x10, 0(x9)
li x10, 0x48c8650ed4f4af62
sd x10, 8(x9)
li x10, 0x258ae6d63799a5cd
sd x10, 16(x9)
li x10, 0x95263fc238c35333
sd x10, 24(x9)
li x10, 0xcc0135629b93361a
sd x10, 32(x9)
li x10, 0x796d79934639282a
sd x10, 40(x9)
li x10, 0xfe1e16b1e751d2a6
sd x10, 48(x9)
li x10, 0x3aefe0c7ede789da
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x17, 27
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, fflags, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 0(x9)
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x15, x16, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.s f20, f15, dyn
csrrs x20, fflags, x0
fsgnjx.s f16, f17, f19
csrrs x17, fflags, x0
fltq.s x20, f13, f13
csrrs x15, fflags, x0
divw x18, x16, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 0(x8)
remw x14, x14, x16
fminm.d f16, f16, f13
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x20, fflags, x0
li x12, 2415919041
c.lw x13, 8(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x20, fflags, x0
c.nop
fli.s f20, 0.3125
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x8)
c.li x18, -7
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x14, x13, 23
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divu x14, x13, x20
divw x17, x15, x17
fcvt.l.s x14, f18, rne
csrrs x20, fflags, x0
li x2, 2415919046
c.ldsp x19, 8(sp)
divuw x16, x13, x13
li x10, 2415919051
c.sw x14, 12(x10)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x11)
addiw x13, x14, -687
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x15
fdiv.d f17, f15, f13, rup
csrrs x20, fflags, x0
sraw x20, x19, x14
fence.i
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rne
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x14, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 10
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f14, f16, f14
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x14, 1019904
fence.i
fsqrt.d f20, f16, rtz
csrrs x17, fflags, x0
li x20, 88
csrrc x20, fcsr, x20
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x9)
fmv.x.w x15, f19
csrrs x15, fflags, x0
li x9, 2415919041
fld f19, 10(x9)
csrrs x18, fflags, x0
fence.i
li x15, -1519178930825249459
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, time, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 1475
c.srli x14, 32
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1580719937760045386 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3244486303351026476 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x19, f13, f17
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x16
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 3(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fcvt.d.wu f18, x19
csrrs x17, fflags, x0
li x8, 2415919035
c.ld x14, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rdn
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x14, x17, 1320
fence.i
fence.i
remu x17, x20, x18
li x11, 2415919052
c.sw x14, 12(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x20, x14
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsgnj.s f17, f15, f19
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x19, f16
csrrs x14, fflags, x0
fminm.s f13, f19, f15
csrrs x18, fflags, x0
fence.tso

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