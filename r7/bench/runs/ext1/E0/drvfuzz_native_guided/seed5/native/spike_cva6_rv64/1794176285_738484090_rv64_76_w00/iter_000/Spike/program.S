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
li x13, 0xc15337c84adccfa6
li x14, 0x9d834e8445e4fdcf
li x15, 0x92aad14a8959b6b2
li x16, 0xfa3e0934dbf0926d
li x17, 0xe37e32f85b63db61
li x18, 0xd83748d0b072e923
li x19, 0xe44ee3629b9145dd
li x20, 0xd3569461762159f4
li x8, 0x3365771bf9137b63
fmv.d.x f13, x8
li x8, 0xd33c8b15f673a723
fmv.d.x f14, x8
li x8, 0x6ba471701d9b11b5
fmv.d.x f15, x8
li x8, 0x31e78ef2e2fb758f
fmv.d.x f16, x8
li x8, 0xdadd6dd1128f5c64
fmv.d.x f17, x8
li x8, 0x9cf2790c02a5c819
fmv.d.x f18, x8
li x8, 0x794ea3f0805e5755
fmv.d.x f19, x8
li x8, 0x4db2d34eba5cdca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb317564be8209a6c
sd x10, 0(x9)
li x10, 0x8756dc9141896c2e
sd x10, 8(x9)
li x10, 0xfeef8d228abf5b1d
sd x10, 16(x9)
li x10, 0x6239933577c086e
sd x10, 24(x9)
li x10, 0x79fe06773c1269c4
sd x10, 32(x9)
li x10, 0x839145398c495525
sd x10, 40(x9)
li x10, 0x7e0b5dc593d066d
sd x10, 48(x9)
li x10, 0x62eb6d8ca19c3a3e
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
csrrsi x16, dpc, 24
fmaxm.d f19, f14, f20
csrrs x17, fflags, x0
li x19, -6913007581620557087
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, time, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4381868172864043357 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1631304795309177658 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919058
c.lwsp x18, 0(sp)
divw x15, x15, x13
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x17
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 3(x10)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rdn
csrrs x16, fflags, x0
fli.s f14, 0x1.0p-7
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x19, x19
divu x14, x15, x13
fsqrt.s f13, f16, rne
csrrs x18, fflags, x0
fminm.s f14, f20, f20
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rmm
csrrs x13, fflags, x0
feq.d x14, f14, f17
csrrs x19, fflags, x0
li x8, 2415919048
ld x16, 12(x8)
ori x14, x16, -996
mulw x20, x18, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
fsub.d f16, f14, f16, dyn
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 4(x10)
csrrs x18, fflags, x0
sllw x15, x16, x18
fmaxm.s f20, f15, f15
csrrs x18, fflags, x0
srlw x19, x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f18, f19, f19, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 0(x8)
csrrs x19, fflags, x0
fmaxm.d f15, f19, f19
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 2(x11)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
mulhu x15, x18, x13
fence.i
c.addi16sp sp, 16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
fcvt.d.s f19, f13
csrrs x19, fflags, x0
csrrci x20, dcsr, 8
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
div x14, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x14
fcvt.lu.d x20, f14, rup
csrrs x19, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 807
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.s x14, f20, f16
csrrs x18, fflags, x0
csrrsi x19, mcause, 23
fence.i
fence.i
fsgnjn.s f18, f15, f16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
addiw x14, x14, -420
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x17, x16, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x14
li x13, 3035848505772277977
csrrs x14, mscratch, x13
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
c.li x15, -23
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x20
csrrwi x19, mcause, 7
fence.i
fsgnjx.s f14, f17, f17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x18, 38
fmul.d f16, f20, f17, rup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x19, x14, x20
fsgnjn.d f18, f14, f17
csrrs x19, fflags, x0
c.ebreak
fmin.s f17, f20, f16
csrrs x20, fflags, x0
csrrci x19, fflags, 21
remu x18, x14, x15
fmax.s f18, f18, f15
csrrs x16, fflags, x0
sub x14, x15, x13
fltq.s x18, f14, f15
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x18, x20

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