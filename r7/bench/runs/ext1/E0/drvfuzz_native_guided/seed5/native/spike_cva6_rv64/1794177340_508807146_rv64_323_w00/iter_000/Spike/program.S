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
li x13, 0x38a47f6bbe151f23
li x14, 0x3e0dd392949064b9
li x15, 0x9d9fc5aa3740b5c3
li x16, 0x83a571532347e79f
li x17, 0x9968b40249c703d5
li x18, 0x6d4bddf1f0379022
li x19, 0x7d5dd81281a1b34
li x20, 0x185183380c4edb52
li x8, 0x5df73dd922dae8cf
fmv.d.x f13, x8
li x8, 0x1082378a7159ed64
fmv.d.x f14, x8
li x8, 0xcd0ae2348376e3d4
fmv.d.x f15, x8
li x8, 0x188027a18c0d530f
fmv.d.x f16, x8
li x8, 0xdf57307a43249151
fmv.d.x f17, x8
li x8, 0x16caad329551c60e
fmv.d.x f18, x8
li x8, 0x66fb5cc2fdf74a4f
fmv.d.x f19, x8
li x8, 0xefbd75c4a2fa9032
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe61479028b0f8a28
sd x10, 0(x9)
li x10, 0x9970d5983b454e5c
sd x10, 8(x9)
li x10, 0xe9e67e52d3606770
sd x10, 16(x9)
li x10, 0xd1e134b66eed3c09
sd x10, 24(x9)
li x10, 0xa0448c24017002c0
sd x10, 32(x9)
li x10, 0xe76d966da9385997
sd x10, 40(x9)
li x10, 0x450e766d35cee74c
sd x10, 48(x9)
li x10, 0x73464cda6920fba5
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
csrrwi x20, mtval, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
c.andi x14, 11
feq.s x17, f18, f14
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x18, fflags, x0
fleq.s x14, f19, f17
csrrs x18, fflags, x0
mulhsu x16, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f18, f13, rdn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x14, time, 21
c.sub x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 588284114 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 622447019 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x18
fmadd.d f15, f17, f15, f15, rmm
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x20
fcvt.s.d f16, f16, rmm
csrrs x20, fflags, x0
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x14, x18, 16
li x13, 3303043125609132464
csrrw x16, mtval2, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x16, -804
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f15, f17, f15, rmm
csrrs x14, fflags, x0
fsgnj.s f17, f16, f19
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fli.s f20, 3.0
csrrs x13, fflags, x0
fsgnjn.d f18, f20, f18
csrrs x18, fflags, x0
c.lui x15, 0xfffe3
fcvt.d.wu f16, x20
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 1078
fleq.s x20, f16, f18
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x14
remu x13, x19, x19
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x14
c.addw x14, x13
fence.i
fnmsub.s f16, f13, f14, f14, dyn
csrrs x17, fflags, x0
remu x13, x20, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rne
csrrs x18, fflags, x0
li x10, 2415919056
sh x13, 5(x10)
fence.i
fmadd.d f15, f14, f18, f20, dyn
csrrs x14, fflags, x0
c.slli x15, 33
li x15, 1124111492
csrrw x16, dcsr, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x18
fmul.s f20, f19, f19, dyn
csrrs x15, fflags, x0
fsgnjx.d f18, f14, f15
csrrs x20, fflags, x0
c.andi x14, -21
fence.i
fcvt.w.s x14, f20, rdn
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x10)
csrrs x16, fflags, x0
div x19, x16, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 2
srl x16, x16, x16
li x8, 2415919052
ld x16, 2(x8)
fmsub.s f18, f16, f20, f19, rtz
csrrs x15, fflags, x0
li x9, 2415919037
flw f15, 13(x9)
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 153
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x15, x20, x17
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x14
fminm.s f16, f14, f18
csrrs x13, fflags, x0
li x9, 2415919071
lh x13, 1(x9)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 3(x11)
mulhsu x16, x20, x19
sub x20, x20, x20
fmsub.s f18, f19, f19, f18, rmm
csrrs x13, fflags, x0
li x10, 2415919057
fld f16, 16(x10)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919045
fsw f13, 9(x8)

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