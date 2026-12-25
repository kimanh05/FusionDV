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
li x13, 0x7e7d9eac6201b764
li x14, 0xce58655e3cae16bd
li x15, 0xcc8be0fbbed90f8a
li x16, 0x6ba8a9b0fdb56192
li x17, 0xe9eea16a675dbc90
li x18, 0xc4548ac228faf6ec
li x19, 0xce839d044f49480c
li x20, 0xcf27f5d3ff738e24
li x8, 0x94a8c27807a7d5b7
fmv.d.x f13, x8
li x8, 0x564d34736308eab8
fmv.d.x f14, x8
li x8, 0xfcfc6a85f9911b97
fmv.d.x f15, x8
li x8, 0xb21df87081fea3aa
fmv.d.x f16, x8
li x8, 0x187a3f86ac3068d9
fmv.d.x f17, x8
li x8, 0x4504e4653942b6b6
fmv.d.x f18, x8
li x8, 0xa2c9e743a31f712e
fmv.d.x f19, x8
li x8, 0x679b43c441197ce0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x470c3ba340d61baf
sd x10, 0(x9)
li x10, 0xac92fa5bfdb2fd62
sd x10, 8(x9)
li x10, 0x696c919676c95a69
sd x10, 16(x9)
li x10, 0xd6710a88d6c8966e
sd x10, 24(x9)
li x10, 0x15d60c453d3ef6c5
sd x10, 32(x9)
li x10, 0xe5ab93f44c569f44
sd x10, 40(x9)
li x10, 0x2ba972185255e224
sd x10, 48(x9)
li x10, 0x51ad74c4a2878f00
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8323629919507887290 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8031606147214393774 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919061
sw x13, 7(x12)
fminm.d f19, f20, f20
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4849519622793984955 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8724731616972010501 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x16, x13
add x20, x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x13, 1134
mulhu x13, x16, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x8)
fsgnj.s f13, f15, f20
csrrs x14, fflags, x0
fence.i
csrrci x13, mcause, 5
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x19, x20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x15
fmaxm.s f16, f17, f20
csrrs x19, fflags, x0
fence.i
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
fsgnj.d f15, f15, f19
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 10(x12)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x12)
fli.s f16, 0x1.0p-3
csrrs x13, fflags, x0
fence.i
add x17, x16, x15
fence.i
fmadd.s f16, f16, f17, f17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rdn
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x14, x14
fltq.s x19, f18, f14
csrrs x18, fflags, x0
li x10, 2415919066
lbu x16, 15(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x20, 48
remw x18, x16, x13
sltiu x20, x14, -1218
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x13, x19, 31
fcvt.d.w f14, x17
csrrs x17, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x17
li x8, 2415919058
c.ld x14, 0(x8)
fmsub.s f20, f14, f20, f20, rne
csrrs x13, fflags, x0
li x9, 2415919053
ld x17, 15(x9)
mulw x14, x17, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x19, f16, dyn
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fmul.s f15, f20, f17, rup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x20, x14
fround.s f14, f15, rup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rne
csrrs x17, fflags, x0
fcvt.s.lu f18, x15, rtz
csrrs x13, fflags, x0
li x2, 2415919043
c.lwsp x17, 0(sp)
fadd.d f13, f17, f15, rmm
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f20, f18, f14, f15, dyn
csrrs x14, fflags, x0
fsqrt.d f15, f15, dyn
csrrs x14, fflags, x0
mul x16, x16, x14
fence.i
li x9, 2415919062
c.ld x13, 16(x9)
addiw x14, x13, 1701
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
sraiw x16, x14, 24
li x9, 2415919053
lb x15, 5(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x19, 832
c.subw x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x13, x17, x15
c.srli x13, 19
fle.s x14, f20, f20
csrrs x17, fflags, x0
fnmsub.d f18, f18, f13, f16, rne
csrrs x14, fflags, x0
lui x19, 479232
fence.i
divu x13, x14, x19
c.lui x13, 0xffffc
li x12, 2415919032
c.lw x15, 8(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x20, fflags, x0
fli.s f19, 0.25
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x14, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x11)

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