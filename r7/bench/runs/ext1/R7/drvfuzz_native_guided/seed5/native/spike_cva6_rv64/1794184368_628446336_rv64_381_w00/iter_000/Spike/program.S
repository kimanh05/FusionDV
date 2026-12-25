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
li x13, 0x4de9a142023b0dfb
li x14, 0x8a36d61d5214b510
li x15, 0x2c8dbeb7bb2caf97
li x16, 0xeccd42c5fa511a86
li x17, 0x44c5c565ab58029c
li x18, 0x78f9544f9129cd70
li x19, 0xc7068664b60d08cc
li x20, 0xbb893529ca78b91
li x8, 0xff085b6d68e3b19c
fmv.d.x f13, x8
li x8, 0x26402cfc3bd8cc5e
fmv.d.x f14, x8
li x8, 0x32a385f9f283e74d
fmv.d.x f15, x8
li x8, 0x3abb81324b71c946
fmv.d.x f16, x8
li x8, 0x8ac859a89d7cb190
fmv.d.x f17, x8
li x8, 0x7b431ca8477c61af
fmv.d.x f18, x8
li x8, 0x35da5f64ab60da5e
fmv.d.x f19, x8
li x8, 0xa812a7242e7e77fd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6268c06c9a4344a9
sd x10, 0(x9)
li x10, 0x948d24e2a5b9bbf9
sd x10, 8(x9)
li x10, 0x2350f30d7da3692b
sd x10, 16(x9)
li x10, 0x1eaf8f9124f1e203
sd x10, 24(x9)
li x10, 0x5d6583e2fa757f7b
sd x10, 32(x9)
li x10, 0x3befd50ab7132cd6
sd x10, 40(x9)
li x10, 0xa7a9cc29c6e936f3
sd x10, 48(x9)
li x10, 0x5fbd9a01bcf74820
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x14
fli.d f15, 32768.0
csrrs x18, fflags, x0
fence.i
fmaxm.d f17, f19, f20
csrrs x17, fflags, x0
li x2, 2415919039
c.lwsp x13, 0(sp)
c.ebreak
li x9, 2415919069
c.ld x14, 0(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x20, fflags, x0
ori x19, x14, 1571
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x14, x16
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 3(x8)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
fmv.x.w x19, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fmin.s f19, f18, f18
csrrs x17, fflags, x0
fence.i
fmadd.s f17, f14, f14, f14, rup
csrrs x17, fflags, x0
fround.d f16, f19, rtz
csrrs x16, fflags, x0
mulhsu x13, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x16, f17
csrrs x17, fflags, x0
fence.i
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.xor x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 5
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -30
li x2, 2415919045
c.lwsp x17, 16(sp)
slti x16, x20, 245
li x2, 2415919061
c.swsp x14, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3022318273 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4006134040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x13, x14, x14
fsqrt.s f16, f16, rmm
csrrs x15, fflags, x0
subw x14, x17, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rmm
csrrs x18, fflags, x0
fmul.s f14, f14, f16, rmm
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x18, x16, x14
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 6(x12)
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919066
lh x18, 12(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, -810
li x2, 2415919034
c.ldsp x18, 0(sp)
remw x16, x17, x13
li x2, 2415919046
c.lwsp x20, 4(sp)
fence.i
froundnx.s f13, f15, dyn
csrrs x20, fflags, x0
mulhu x18, x14, x18
feq.d x15, f13, f14
csrrs x15, fflags, x0
froundnx.d f14, f13, dyn
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x8)
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 12(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x17, -87
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x18
fltq.s x16, f17, f14
csrrs x17, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x16
c.and x13, x15
andi x20, x15, 723
fcvt.w.d x18, f13, dyn
csrrs x15, fflags, x0
div x15, x16, x20
c.li x18, -10
divw x18, x18, x14
li x8, 2415919056
lw x17, 14(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2936454132611692264
csrrw x18, dscratch0, x16
fmaxm.d f19, f13, f13
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7619619750931062913 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6790735463419070928 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x13, x16, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f14, f20, f14, f15, dyn
csrrs x18, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3137140644408698911 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x14, x19, 47
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x20, mtval, 16
rem x20, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0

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