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
li x13, 0xda4a351b93270f1a
li x14, 0x727d8a8682bc7630
li x15, 0xfe4461d453c97173
li x16, 0xf50c9fc49fea23c2
li x17, 0xc51b1591bea559b9
li x18, 0x33a93720a327ec54
li x19, 0xe37e24b8251c2024
li x20, 0xc7e9c9bb96f98ea6
li x8, 0x3435074ad48a2d58
fmv.d.x f13, x8
li x8, 0x3541124ec14e415e
fmv.d.x f14, x8
li x8, 0x72d03697e5748087
fmv.d.x f15, x8
li x8, 0xd22c0edb5e62ee8
fmv.d.x f16, x8
li x8, 0x58dafd9f8dd9dc15
fmv.d.x f17, x8
li x8, 0x4da9a48ba6243a49
fmv.d.x f18, x8
li x8, 0x36c7d4b29f4ab90c
fmv.d.x f19, x8
li x8, 0x289fccd7b48ab712
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4ca084f1c9679723
sd x10, 0(x9)
li x10, 0xae3c37b054f0b451
sd x10, 8(x9)
li x10, 0xdcf66c3d6f7135f9
sd x10, 16(x9)
li x10, 0x7c2a146afcedc45a
sd x10, 24(x9)
li x10, 0x9207014dd7c7030c
sd x10, 32(x9)
li x10, 0x65482cfe5319ab88
sd x10, 40(x9)
li x10, 0x14558c5a405c9447
sd x10, 48(x9)
li x10, 0x1b9f88b13df2b45d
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
fence or, iow
li x14, -9223372036854775779
csrrc x17, mcause, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f16, f15, f18, rtz
csrrs x13, fflags, x0
fcvt.s.lu f15, x20, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5753453061409497025 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3762162240825060611 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f16, 0.25
csrrs x19, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 3(x12)
fmul.s f14, f20, f16, rmm
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x18, 53
fminm.s f14, f19, f13
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x16
fence.i
fence.i
fsgnjx.s f20, f16, f14
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x18, -714
fmul.s f16, f20, f18, rmm
csrrs x14, fflags, x0
fsgnj.s f19, f19, f13
csrrs x18, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x14
fadd.d f20, f13, f19, rne
csrrs x17, fflags, x0
fcvt.s.wu f18, x18, rtz
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x14, x17, 36
fsgnj.s f19, f16, f16
csrrs x17, fflags, x0
xor x19, x14, x20
fcvtmod.w.d x19, f17, rtz
csrrs x18, fflags, x0
li x11, 2415919057
lwu x17, 1(x11)
fnmsub.d f16, f20, f15, f14, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f17, f14, f20, f16, rtz
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x20
divw x16, x17, x20
li x16, 19
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, fflags, x16
fmaxm.d f20, f19, f20
csrrs x16, fflags, x0
fcvt.s.l f17, x14, rup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x16
c.ebreak
slti x20, x17, -999
c.mv x19, x13
fleq.d x13, f15, f20
csrrs x13, fflags, x0
fence.i
li x2, 2415919060
c.sdsp x13, 8(sp)
divu x16, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence rw, irw
fcvtmod.w.d x20, f17, rtz
csrrs x18, fflags, x0
csrrwi x20, cycle, 7
fcvt.s.wu f15, x17, rmm
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -19
c.nop
sraw x18, x19, x17
c.srai x14, 53
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rmm
csrrs x15, fflags, x0
fltq.s x17, f18, f16
csrrs x14, fflags, x0
fence.i
c.andi x13, -5
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x19
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x17, x20, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
fcvt.d.lu f14, x17, rtz
csrrs x16, fflags, x0
sltiu x13, x15, 665
fence.i
fnmadd.s f16, f16, f19, f16, rup
csrrs x16, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 4(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x15, x13
fcvt.lu.s x15, f20, rmm
csrrs x16, fflags, x0
remuw x16, x17, x19
srai x19, x18, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f17, x15, rup
csrrs x18, fflags, x0
addw x20, x20, x15
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fence.i
fmsub.s f16, f17, f15, f16, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 26
remuw x16, x19, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f16 # Post data-sensitive cleanup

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