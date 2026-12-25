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
li x13, 0x5eb91e7a52944edf
li x14, 0xbfc1e428d89e0302
li x15, 0xaeaeeafc40b0b78e
li x16, 0xe7f2feb32b22ff63
li x17, 0x57fd75bafdac394e
li x18, 0x1fedc062ab45a2c5
li x19, 0x403f5267e97e3f2a
li x20, 0x4ebc30e09f907347
li x8, 0x3d5f5f66db26bc8d
fmv.d.x f13, x8
li x8, 0x3f0e3a9bc009f901
fmv.d.x f14, x8
li x8, 0x73abf5d749148c69
fmv.d.x f15, x8
li x8, 0x317a188fca4f995b
fmv.d.x f16, x8
li x8, 0x36654eeffe0f38e8
fmv.d.x f17, x8
li x8, 0xd0cd0a3bc8a661a1
fmv.d.x f18, x8
li x8, 0xcfc1392edec3d73
fmv.d.x f19, x8
li x8, 0x87afa73cbbe1a7d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x64ff7d7729c2ac79
sd x10, 0(x9)
li x10, 0x3e1926c5b2750a58
sd x10, 8(x9)
li x10, 0x4f93de1c4555d4a7
sd x10, 16(x9)
li x10, 0x7dc3dd82042a7127
sd x10, 24(x9)
li x10, 0xa28e860362befbae
sd x10, 32(x9)
li x10, 0x696d7159c200792f
sd x10, 40(x9)
li x10, 0x179e77d48849c8dc
sd x10, 48(x9)
li x10, 0x776d0c76fcd26add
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
li x8, 2415919061
lbu x16, 13(x8)
c.srai x15, 36
fsgnjx.s f13, f19, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x12)
fence.i
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x20, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, rup
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x17
fleq.s x17, f19, f15
csrrs x14, fflags, x0
li x16, 5376885893093822566
csrrw x19, mscratch, x16
fence.i
fli.s f14, 0.5
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.subw x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x14
fround.s f17, f13, rup
csrrs x16, fflags, x0
feq.s x18, f18, f13
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x18, fflags, x0
rem x15, x16, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x20, fflags, x0
add x15, x17, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x20
c.srli x14, 49
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x15, x13, x18
li x2, 2415919064
c.swsp x16, 16(sp)
c.slli x18, 36
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x10)
fsgnj.d f13, f17, f20
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f14, x14, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x18, x14, -518
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srai x20, x13, 42
li x2, 2415919051
c.swsp x17, 12(sp)
fnmadd.d f15, f17, f19, f17, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x17, x17, x19
fsub.s f17, f13, f20, rmm
csrrs x16, fflags, x0
fdiv.d f18, f20, f17, rne
csrrs x17, fflags, x0
li x12, 2415919059
sw x16, 16(x12)
li x11, 2415919043
fsw f17, 2(x11)
csrrs x20, fflags, x0
fclass.s x20, f18
csrrs x18, fflags, x0
fli.d f20, 0.3125
csrrs x18, fflags, x0
fence.i
remu x15, x19, x17
fence.i
fround.d f19, f20, dyn
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 2(x11)
divw x18, x16, x19
fmaxm.d f20, f19, f13
csrrs x14, fflags, x0
flt.s x20, f17, f13
csrrs x13, fflags, x0
remuw x16, x17, x19
fence.i
slliw x15, x17, 24
c.lui x15, 0xfffe2
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
c.addi16sp sp, 16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fmsub.d f20, f13, f13, f14, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x20, f20, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 54
sraw x16, x13, x19
fmax.s f14, f14, f15
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x19, x14
addw x19, x14, x18
fcvt.d.wu f17, x20
csrrs x15, fflags, x0
addiw x16, x18, 1179
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 4(x9)
csrrs x15, fflags, x0
c.subw x15, x15
c.mv x13, x15
fence.i
sltu x19, x16, x19
c.srli x15, 52
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 12(sp)
fcvt.wu.d x19, f20, rdn
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 8(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x15, x17
mulhu x17, x19, x19
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x14, fflags, x0
fsgnjx.s f14, f14, f20
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand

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