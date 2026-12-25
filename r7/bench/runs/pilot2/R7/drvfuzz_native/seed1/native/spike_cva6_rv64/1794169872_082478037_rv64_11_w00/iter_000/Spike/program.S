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
li x13, 0x111b5c501af7f88a
li x14, 0x558edce37f714e3a
li x15, 0xad6994311cf51214
li x16, 0xe6b322aa06fd4242
li x17, 0xa25f2e166a688542
li x18, 0x351dc467ff46cb53
li x19, 0x830bfc015bd1e6c8
li x20, 0xb554c76f3c10bf90
li x8, 0x650b58b8ac524e98
fmv.d.x f13, x8
li x8, 0xd9bdcbdbc63661a4
fmv.d.x f14, x8
li x8, 0x39170ffb411545e8
fmv.d.x f15, x8
li x8, 0xfa709be2be76a09d
fmv.d.x f16, x8
li x8, 0x1d2ef68bd50c644d
fmv.d.x f17, x8
li x8, 0x40ad6b28d915189d
fmv.d.x f18, x8
li x8, 0x6f2fbf916bdb5c50
fmv.d.x f19, x8
li x8, 0x1a4b5cb6e30b6f17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a7a304fe39e4918
sd x10, 0(x9)
li x10, 0x2436b81e743f4f2c
sd x10, 8(x9)
li x10, 0x6f24b57ccca40221
sd x10, 16(x9)
li x10, 0x78e49ac61421e753
sd x10, 24(x9)
li x10, 0x91af6ddf3f7547fe
sd x10, 32(x9)
li x10, 0x3bea71c43022b2de
sd x10, 40(x9)
li x10, 0xb0318b1cf97a76aa
sd x10, 48(x9)
li x10, 0x804fb8ccd92587ef
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
mulw x18, x16, x17
li x8, 2415919051
lbu x20, 12(x8)
fltq.s x20, f19, f20
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x14, x16, x13
c.srli x13, 27
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x18
fround.d f17, f19, rtz
csrrs x19, fflags, x0
fcvt.s.lu f13, x16, rdn
csrrs x19, fflags, x0
fence.i
fence.i
fround.s f15, f14, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f17, f15, f19
csrrs x19, fflags, x0
c.slli x15, 29
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x12)
li x2, 2415919035
c.swsp x18, 12(sp)
fence.i
fcvt.s.l f13, x13, rmm
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
or x19, x18, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rmm
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rne
csrrs x20, fflags, x0
li x12, 2415919034
sh x20, 6(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x15
li x10, 2415919034
c.sd x13, 8(x10)
fleq.d x14, f19, f18
csrrs x14, fflags, x0
fence.i
fround.s f19, f15, rne
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x11)
fli.d f14, 0x1.0p-7
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rne
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x15, x20, x17
fence.i
fadd.d f15, f19, f15, rne
csrrs x18, fflags, x0
li x2, 2415919063
c.swsp x14, 8(sp)
fnmsub.d f19, f17, f20, f20, rdn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 62
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x20, f14
csrrs x15, fflags, x0
fcvt.wu.d x14, f15, rne
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 5(x12)
fence.tso
c.lui x14, 0xffffc
fence.i
fcvt.l.s x18, f13, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 27
sraw x19, x18, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rup
csrrs x14, fflags, x0
li x10, 2415919038
sh x14, 13(x10)
fsqrt.s f18, f20, dyn
csrrs x16, fflags, x0
fcvt.d.s f13, f13
csrrs x15, fflags, x0
fsqrt.d f16, f13, rne
csrrs x18, fflags, x0
feq.d x16, f16, f17
csrrs x14, fflags, x0
divuw x18, x19, x14
csrrwi x16, time, 2
fcvt.s.lu f18, x17, dyn
csrrs x17, fflags, x0
fcvt.s.w f15, x14, dyn
csrrs x17, fflags, x0
mulhu x20, x17, x13
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rdn
csrrs x20, fflags, x0
csrrsi x19, mtval, 7
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x15, x13
c.srli x13, 37
c.lui x15, 0xffffd
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x18, 0xffffa
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2158562283 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2652398297 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f17, f19, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x20, x17, x19
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x20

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