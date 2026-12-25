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
li x13, 0x8271a1820b76acca
li x14, 0x2e296ffe5390ecec
li x15, 0x3c87f61ad7fad60a
li x16, 0x4e1756f8be422aa3
li x17, 0xa9f1c36ce1ef32fc
li x18, 0xf18bfa61eb65c865
li x19, 0x73590430d1e94655
li x20, 0x1d387f3e1478e202
li x8, 0x20d53f3062fb5cb2
fmv.d.x f13, x8
li x8, 0x305983ee42bdfbc4
fmv.d.x f14, x8
li x8, 0x8ef89f8de91fc760
fmv.d.x f15, x8
li x8, 0x6d3ed8886dc24973
fmv.d.x f16, x8
li x8, 0x608384b9a4d08951
fmv.d.x f17, x8
li x8, 0x67742aa4202404d
fmv.d.x f18, x8
li x8, 0xe1b969b9389773f8
fmv.d.x f19, x8
li x8, 0x502b986cf5f0d483
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8124ef756648b294
sd x10, 0(x9)
li x10, 0xd08f2c2709abc808
sd x10, 8(x9)
li x10, 0xfc510055b017421f
sd x10, 16(x9)
li x10, 0x92a83f98b172b9c3
sd x10, 24(x9)
li x10, 0x24de39b00d0ce851
sd x10, 32(x9)
li x10, 0x7f7336bd1c2cd902
sd x10, 40(x9)
li x10, 0x6a6cd8b424e6962
sd x10, 48(x9)
li x10, 0xe24b4c1c645cf75e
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
srlw x13, x19, x18
remuw x16, x13, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
fle.d x16, f18, f20
csrrs x20, fflags, x0
lui x19, 299008
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 18
fence.i
fsgnjn.d f14, f13, f14
csrrs x20, fflags, x0
fclass.s x19, f19
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x13
fsgnjx.s f15, f17, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence or, orw
li x12, 2415919052
ld x13, 14(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 27
fence.i
divw x14, x13, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x19
li x19, -8204143053049576560
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x19, time, x19
fence.i
fltq.d x16, f19, f15
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x17, x20
slli x17, x14, 14
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 7(x9)
remu x18, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x13, x17, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
divuw x13, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f17, f18
csrrs x20, fflags, x0
fence.i
feq.d x16, f14, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f20, x20, rup
csrrs x20, fflags, x0
fcvt.s.l f14, x20, rup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x19, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
and x14, x16, x14
c.slli x14, 45
fmin.s f20, f17, f15
csrrs x17, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x16, fflags, x0
fence.i
fence.i
c.li x19, 2
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fli.d f14, 256.0
csrrs x18, fflags, x0
li x2, 2415919058
c.sdsp x14, 8(sp)
fadd.d f20, f19, f15, rdn
csrrs x20, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
fmin.d f14, f16, f19
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x18
div x15, x14, x19
srl x15, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x20, f13, rmm
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x16, 1078
li x10, 2415919054
sb x16, 2(x10)
fleq.s x13, f17, f13
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x17, x16, x19
fcvt.d.wu f14, x18
csrrs x16, fflags, x0
fcvt.d.l f20, x20, dyn
csrrs x17, fflags, x0
fsgnj.s f17, f15, f15
csrrs x18, fflags, x0
sraw x19, x13, x19
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x18, x16, x17
c.ebreak
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 15
mulhu x20, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x14, x14, x17
fminm.s f19, f16, f20
csrrs x20, fflags, x0
fence.i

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