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
li x13, 0x6e98da82ef31469d
li x14, 0x41dfe7a8ef5079a7
li x15, 0xa8a91d042d957170
li x16, 0x54e2d9e123ac0e61
li x17, 0x6b706a62c06a9a53
li x18, 0x98c5e2569196740f
li x19, 0xec44c9b370592f59
li x20, 0x4bd1165de2356824
li x8, 0x124c7a8abd8cfec3
fmv.d.x f13, x8
li x8, 0xcca1320740900bf0
fmv.d.x f14, x8
li x8, 0x77c4cd283d7106b2
fmv.d.x f15, x8
li x8, 0xe5872cc637c55016
fmv.d.x f16, x8
li x8, 0xb5792f97dbd8e00e
fmv.d.x f17, x8
li x8, 0xcf860a46ef40f282
fmv.d.x f18, x8
li x8, 0x21dbc5648e4931a0
fmv.d.x f19, x8
li x8, 0xe9694f86d7956afb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x74aad60ac6b54b79
sd x10, 0(x9)
li x10, 0xeb3913e609f90593
sd x10, 8(x9)
li x10, 0x80180348da55d8ed
sd x10, 16(x9)
li x10, 0xbee1ecdb0a0fa643
sd x10, 24(x9)
li x10, 0xae9292c55f6361fd
sd x10, 32(x9)
li x10, 0xab647cc7efadb389
sd x10, 40(x9)
li x10, 0x92aec58691c7d1c5
sd x10, 48(x9)
li x10, 0xabb4a12d4635c277
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f20, f14, f20
csrrs x16, fflags, x0
fence.i
div x14, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 15(x10)
c.sub x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 11(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f13, f20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f17, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5493144681473579938 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f16, x18, rtz
csrrs x19, fflags, x0
c.add x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.d x19, f20, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x14, x15
fence.i
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 11(x12)
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x20
c.ebreak
li x12, 2415919052
fsd f15, 10(x12)
csrrs x16, fflags, x0
srai x17, x13, 53
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x14, 48
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x15
slt x14, x20, x16
lui x20, 204800
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 2(x8)
fround.s f17, f13, dyn
csrrs x16, fflags, x0
fmul.s f14, f16, f13, dyn
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
mulhu x19, x13, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1886812923857908323
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, mscratch, x20
remu x19, x14, x20
fdiv.s f19, f14, f13, dyn
csrrs x17, fflags, x0
fmv.d.x f13, x19
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 10(x10)
csrrs x14, fflags, x0
mulh x18, x18, x13
li x2, 2415919062
c.ldsp x13, 16(sp)
fence iw, or
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x17, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x19, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
c.or x15, x14
fround.d f20, f18, rdn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x18, x13, 23
andi x14, x18, 1495
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x18, x16
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x14
fsgnjn.s f16, f17, f17
csrrs x19, fflags, x0
csrrci x17, dscratch1, 13
fsub.d f13, f14, f15, rup
csrrs x18, fflags, x0
li x12, 2415919035
flw f14, 2(x12)
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x8)
c.subw x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6237569898486439256 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4258716941235023106 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
c.sub x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f15, f17, f15
csrrs x18, fflags, x0
fminm.s f15, f13, f17
csrrs x19, fflags, x0
addiw x18, x14, -1169
c.nop
fcvt.wu.d x19, f13, rup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5695062662204794537 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -954774298512633224 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f13, f16, f13, rtz
csrrs x20, fflags, x0
feq.s x14, f16, f17
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x15
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x15, x14
fence.i
li x2, 2415919059
c.sdsp x18, 8(sp)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 11(x11)
csrrs x20, fflags, x0
li x2, 2415919068
c.swsp x16, 8(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 12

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