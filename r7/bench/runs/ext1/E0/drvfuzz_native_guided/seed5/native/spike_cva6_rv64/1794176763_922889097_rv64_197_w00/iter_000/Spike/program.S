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
li x13, 0x4bbaf65f60610032
li x14, 0xe566dcf64487cd48
li x15, 0x4918c733f4525d6b
li x16, 0x7baca64c12f89766
li x17, 0x2a79f7935c9553cb
li x18, 0x50cb1d20ae4fa416
li x19, 0xc217d3b140634d2d
li x20, 0x11e9cca674cfb977
li x8, 0x824ef3bf5afc71b9
fmv.d.x f13, x8
li x8, 0xcda8b52651a96f93
fmv.d.x f14, x8
li x8, 0x7c4fde2b2e8970fa
fmv.d.x f15, x8
li x8, 0x75e262cbb537f30
fmv.d.x f16, x8
li x8, 0x27421bf22a832a18
fmv.d.x f17, x8
li x8, 0x81e7209b54d310c8
fmv.d.x f18, x8
li x8, 0xc503dfc4d256f951
fmv.d.x f19, x8
li x8, 0x66f582436caf27bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x448af03a7b0a0d20
sd x10, 0(x9)
li x10, 0xbfbdf101a6c5a77b
sd x10, 8(x9)
li x10, 0xb6b8fdb8db58c385
sd x10, 16(x9)
li x10, 0x61d7f8f24b57f5f2
sd x10, 24(x9)
li x10, 0x452577a0cb06f6f3
sd x10, 32(x9)
li x10, 0xdb29659a1f9bfe53
sd x10, 40(x9)
li x10, 0xfdcb028e4cb6b71f
sd x10, 48(x9)
li x10, 0x64c6d1d34d4c6f3b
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
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x16
slti x18, x18, -901
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x20
fmul.d f17, f17, f13, rne
csrrs x16, fflags, x0
fcvt.l.d x14, f15, rne
csrrs x20, fflags, x0
c.srai x13, 23
fleq.s x14, f20, f19
csrrs x13, fflags, x0
fsgnjx.s f17, f18, f19
csrrs x15, fflags, x0
or x19, x17, x16
srl x18, x13, x13
fence io, ow
c.nop
fence.i
and x17, x20, x15
fence.i
li x12, 2415919056
fsd f20, 13(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x13
fence.i
li x10, 2415919058
c.lw x14, 4(x10)
c.add x15, x19
c.and x13, x13
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x13
csrrwi x16, instret, 18
feq.s x14, f20, f20
csrrs x19, fflags, x0
fmin.s f19, f20, f15
csrrs x16, fflags, x0
li x9, 2415919060
c.ld x15, 16(x9)
li x2, 2415919069
c.swsp x19, 16(sp)
fsgnj.d f19, f16, f15
csrrs x17, fflags, x0
divuw x13, x20, x20
fmv.w.x f19, x20
csrrs x13, fflags, x0
mul x20, x14, x14
c.addiw x17, 30
fleq.s x18, f20, f17
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x13
fsgnjn.d f16, f17, f17
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x18
divuw x14, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x13, f16
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775794
csrrw x20, mcause, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rne
csrrs x16, fflags, x0
c.and x15, x15
fleq.d x18, f17, f17
csrrs x17, fflags, x0
fli.d f16, 0x1.0p-8
csrrs x13, fflags, x0
csrrci x14, time, 16
fence.i
add x13, x16, x14
addiw x19, x16, -1034
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x20
c.li x19, 4
fcvt.lu.s x16, f13, rdn
csrrs x19, fflags, x0
fleq.s x20, f14, f13
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f14, f16, dyn
csrrs x15, fflags, x0
div x15, x13, x16
remuw x17, x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fsgnj.d f20, f19, f18
csrrs x20, fflags, x0
fence.i
fmax.s f19, f18, f15
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
and x16, x20, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 701
fmv.d.x f14, x13
csrrs x20, fflags, x0
fence.i
mulh x17, x19, x14
fmv.x.d x15, f15
csrrs x14, fflags, x0
fmul.s f19, f17, f19, rup
csrrs x19, fflags, x0
fcvt.d.s f19, f18
csrrs x17, fflags, x0
fence.i
c.addw x15, x15
li x2, 2415919071
c.lwsp x18, 16(sp)
fence.i
froundnx.d f13, f19, dyn
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x18
fence.i
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, dyn
csrrs x16, fflags, x0
fmin.d f20, f15, f18
csrrs x19, fflags, x0
fclass.d x16, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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