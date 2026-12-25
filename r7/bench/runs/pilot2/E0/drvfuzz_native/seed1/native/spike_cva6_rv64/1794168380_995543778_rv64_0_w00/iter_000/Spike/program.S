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
li x13, 0x9d235790ac4eb19c
li x14, 0x40e2083e68a681fe
li x15, 0x97cb5538e1b20707
li x16, 0x8a51881855390744
li x17, 0x6595baa7e88f6ad8
li x18, 0xb80c4f7de75d06fc
li x19, 0x6db90e076b35e85b
li x20, 0xaf3befc5ef836790
li x8, 0xd14504c39cd1308b
fmv.d.x f13, x8
li x8, 0x198b5cf026e1562c
fmv.d.x f14, x8
li x8, 0x685219627f8ec122
fmv.d.x f15, x8
li x8, 0x412864ad1c592168
fmv.d.x f16, x8
li x8, 0x122c3f4f4e34192
fmv.d.x f17, x8
li x8, 0xa5aa9eb6791605f6
fmv.d.x f18, x8
li x8, 0x4c58a13d6e382355
fmv.d.x f19, x8
li x8, 0x43aae05513191d06
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeb109a4f16653455
sd x10, 0(x9)
li x10, 0x9abc173c3ee24e64
sd x10, 8(x9)
li x10, 0x5be951d7cad38edb
sd x10, 16(x9)
li x10, 0xb15ace1f9fdab377
sd x10, 24(x9)
li x10, 0xe46b85464d688058
sd x10, 32(x9)
li x10, 0x1b9e8483f73363b3
sd x10, 40(x9)
li x10, 0xac46cd10df16ab8e
sd x10, 48(x9)
li x10, 0x4d53cb078c60ccd6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919056
flw f20, 16(x11)
csrrs x18, fflags, x0
li x12, 2415919064
c.ld x14, 0(x12)
srl x15, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x13, x17, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x16, f19, dyn
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x19
fle.s x18, f13, f18
csrrs x19, fflags, x0
fcvt.w.s x13, f16, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 132722774 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286678665 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919046
c.lw x15, 0(x8)
fround.d f19, f15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x14, 17
c.addi16sp sp, 16
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 14(x8)
addiw x19, x14, 438
fmsub.s f15, f20, f14, f19, rmm
csrrs x19, fflags, x0
c.sub x13, x14
andi x17, x16, -1939
c.ebreak
c.srai x15, 2
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, dyn
csrrs x18, fflags, x0
fsub.s f19, f19, f15, dyn
csrrs x14, fflags, x0
c.mv x13, x17
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 13(x10)
fli.s f19, 2.5
csrrs x20, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x18, fflags, x0
c.lui x16, 0xfffea
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f16, x19, dyn
csrrs x14, fflags, x0
c.addiw x14, -19
fdiv.s f15, f18, f13, rdn
csrrs x16, fflags, x0
fcvt.lu.d x13, f20, rtz
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
c.addw x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fmsub.s f16, f19, f16, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919056
c.sw x15, 16(x12)
fcvt.s.d f14, f15, rmm
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
fence.i
fsgnjx.d f14, f14, f16
csrrs x20, fflags, x0
fmaxm.d f16, f19, f14
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x15
fence.i
divw x20, x14, x13
c.addw x13, x14
fence.i
c.addiw x14, -30
fmv.x.d x15, f15
csrrs x18, fflags, x0
fltq.s x19, f18, f15
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x16, x13
sltiu x15, x15, -1382
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x14, x19, -1839
divuw x13, x19, x19
li x11, 2415919071
lhu x15, 4(x11)
sraiw x19, x18, 16
remu x19, x14, x17
li x10, 2415919048
c.ld x14, 8(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x18, x13, 22
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x14, x15
remw x20, x18, x14
fmax.d f14, f18, f18
csrrs x20, fflags, x0
fclass.s x17, f16
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x20, 52
li x12, 2415919065
sd x15, 8(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x20
fcvtmod.w.d x14, f18, rtz
csrrs x18, fflags, x0
lui x15, 401408
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x14
fcvt.lu.d x16, f16, rtz
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x15, x15
fleq.s x16, f13, f16
csrrs x14, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x19, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5966029297557793491 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3743227554904925384 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 0(x10)
csrrs x15, fflags, x0
divw x20, x15, x13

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