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
li x13, 0x1b47bbc66be5bc4c
li x14, 0xa677e9759b2521d3
li x15, 0x33d36f0e143a034e
li x16, 0xdfeda6b8a61fe0c4
li x17, 0xbb386909e527fbf4
li x18, 0xc2916dcafcdad042
li x19, 0xb39bba9f9c2be56e
li x20, 0x52abea8777df566a
li x8, 0xe5f4bd74f74e72cb
fmv.d.x f13, x8
li x8, 0x910b9d14313389b5
fmv.d.x f14, x8
li x8, 0x9b19720e4cd667ea
fmv.d.x f15, x8
li x8, 0xc1f7a586871987b9
fmv.d.x f16, x8
li x8, 0x57a9ad6f63d0cd1d
fmv.d.x f17, x8
li x8, 0xd31819016942ac11
fmv.d.x f18, x8
li x8, 0xae0812e773db23cb
fmv.d.x f19, x8
li x8, 0x27adea689d79cf09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52a6dea78612724f
sd x10, 0(x9)
li x10, 0x568795df3caff6ea
sd x10, 8(x9)
li x10, 0x9ce5038491f3b893
sd x10, 16(x9)
li x10, 0x4bcae285aa7a6d6f
sd x10, 24(x9)
li x10, 0xa44a48c2efab4f15
sd x10, 32(x9)
li x10, 0x65af8378126961e9
sd x10, 40(x9)
li x10, 0xfe884687ac5ecee
sd x10, 48(x9)
li x10, 0xe2472587a84f83ab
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
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x14, fflags, x0
fence.i
slti x15, x20, 1468
remu x17, x15, x20
sub x14, x19, x17
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f17, f20, f13, rne
csrrs x20, fflags, x0
mulhsu x14, x16, x18
fcvt.s.w f19, x13, rdn
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 8(x9)
csrrs x19, fflags, x0
fcvt.s.wu f13, x17, dyn
csrrs x15, fflags, x0
fnmsub.s f16, f15, f13, f16, dyn
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x9, 2415919061
fsw f17, 9(x9)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2044910806 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2695432051 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f13, f17, f19
csrrs x19, fflags, x0
subw x13, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f16, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919054
c.sd x14, 16(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x20, -521
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x20, x13
fmax.d f18, f14, f13
csrrs x20, fflags, x0
fcvt.d.w f19, x18
csrrs x16, fflags, x0
feq.s x15, f17, f15
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
fleq.s x19, f16, f14
csrrs x15, fflags, x0
fence ow, w
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fcvtmod.w.d x20, f16, rtz
csrrs x17, fflags, x0
slti x14, x20, -897
fcvt.d.s f17, f15
csrrs x19, fflags, x0
fence.i
li x2, 2415919037
c.lwsp x15, 16(sp)
fence ior, ior
fminm.d f16, f20, f19
csrrs x19, fflags, x0
fcvt.s.lu f17, x16, dyn
csrrs x16, fflags, x0
fdiv.d f17, f20, f14, rtz
csrrs x15, fflags, x0
fmax.s f15, f19, f15
csrrs x17, fflags, x0
rem x14, x17, x15
fence.i
fence.i
mul x16, x17, x17
fence.i
fsub.s f20, f16, f14, dyn
csrrs x18, fflags, x0
divu x14, x17, x20
fence.i
fmsub.d f18, f20, f13, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
c.andi x13, -5
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x17, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 30
csrrci x14, instret, 8
fltq.s x16, f13, f14
csrrs x19, fflags, x0
fmv.w.x f18, x16
csrrs x13, fflags, x0
li x2, 2415919063
c.lwsp x19, 16(sp)
c.nop
li x16, 7
csrrs x13, mcause, x16
li x16, 116
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, fcsr, x16
fsub.s f16, f16, f16, rdn
csrrs x14, fflags, x0
fadd.d f13, f18, f19, rtz
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
rem x17, x14, x16
c.subw x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x13, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrwi x15, dscratch0, 16
c.ebreak
remuw x18, x15, x17
fli.s f18, 1.5
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x8)
fmadd.s f15, f15, f20, f18, rdn
csrrs x14, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 14(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x16, 667648
fnmsub.s f18, f15, f13, f13, rmm
csrrs x15, fflags, x0
divuw x18, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, 86
fence.i
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 10(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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