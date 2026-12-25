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
li x13, 0x4ed4635dc157784d
li x14, 0xe99619b7a7a1ea76
li x15, 0x419f59f40b0a0cbe
li x16, 0xcdd3ac0f17c7d799
li x17, 0x90d5ae65fcc2bd38
li x18, 0xd6a17c6ebbea6bd8
li x19, 0xedf5fbb59a73a84e
li x20, 0x98b370b95296257c
li x8, 0x2677439c6a1d25ee
fmv.d.x f13, x8
li x8, 0xff2cca9ef6b8734a
fmv.d.x f14, x8
li x8, 0x709c8fdfa8201ed7
fmv.d.x f15, x8
li x8, 0xf1e536776e175f9b
fmv.d.x f16, x8
li x8, 0xfa1a2681a521fbe3
fmv.d.x f17, x8
li x8, 0xd403c0ea25953bab
fmv.d.x f18, x8
li x8, 0x2b230f81470470ee
fmv.d.x f19, x8
li x8, 0x1e98926b180c621
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x37c9a19d4b142320
sd x10, 0(x9)
li x10, 0x55e814b590923985
sd x10, 8(x9)
li x10, 0xb2414d10177f0b83
sd x10, 16(x9)
li x10, 0xc1451862efb99a88
sd x10, 24(x9)
li x10, 0xd22d5977b9082e06
sd x10, 32(x9)
li x10, 0x30c5c6bbe193147
sd x10, 40(x9)
li x10, 0xa95af4aab1e12f3e
sd x10, 48(x9)
li x10, 0xe8df3ca19bca8add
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
fltq.d x17, f15, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x14, x13
fence.i
remu x14, x16, x17
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 10
fmaxm.s f18, f13, f17
csrrs x18, fflags, x0
srli x17, x20, 23
add x19, x20, x13
ori x18, x19, 122
fmsub.s f15, f15, f15, f15, dyn
csrrs x18, fflags, x0
fcvt.lu.d x20, f17, rmm
csrrs x20, fflags, x0
sllw x17, x17, x20
fence.i
fmax.s f13, f15, f14
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x14, 41
csrrsi x13, cycle, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f14, f16, f19
csrrs x19, fflags, x0
fence.i
li x14, 6179796039425388459
csrrs x13, cycle, x14
c.srli x13, 52
froundnx.s f20, f13, rdn
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x13, x14, x14
csrrci x16, mtval, 14
fence.i
fmaxm.d f20, f17, f19
csrrs x17, fflags, x0
froundnx.s f19, f17, rmm
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x16, x17, x16
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x19
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x19, 1943
fence.i
fnmadd.d f16, f14, f14, f20, rup
csrrs x17, fflags, x0
mulh x19, x20, x16
li x2, 2415919035
c.sdsp x18, 8(sp)
mul x17, x18, x18
fence.i
c.or x13, x14
fcvt.s.wu f20, x15, dyn
csrrs x16, fflags, x0
flt.s x17, f19, f19
csrrs x20, fflags, x0
c.add x16, x13
fsgnjn.d f20, f16, f18
csrrs x17, fflags, x0
divuw x13, x17, x17
fmsub.d f19, f14, f19, f16, rdn
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 12(x9)
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 4(x10)
csrrs x19, fflags, x0
fmin.d f20, f18, f16
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sub x19, x17, x14
c.or x15, x15
c.nop
fmadd.d f16, f14, f14, f13, rdn
csrrs x18, fflags, x0
fmin.s f17, f16, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f19, f16, f13
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x13, x20, 2004
c.slli x17, 60
c.lui x19, 0x10
fli.s f17, -1.0
csrrs x19, fflags, x0
remu x14, x20, x18
c.srli x13, 19
li x8, 2415919062
flw f17, 12(x8)
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x11, 2415919066
c.lw x13, 4(x11)
fnmadd.s f19, f20, f20, f18, dyn
csrrs x20, fflags, x0
sra x14, x20, x15
c.lui x19, 0x12
c.addi x13, -31
fsgnjn.d f15, f20, f20
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 7(x10)
fmsub.s f14, f15, f18, f15, dyn
csrrs x20, fflags, x0
fmaxm.d f18, f13, f19
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 9(x11)
csrrs x19, fflags, x0
mulhsu x15, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x8)
add x15, x14, x19
div x13, x13, x18
fli.s f17, 0.4375
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 1456
remu x14, x14, x19
c.li x20, -31
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0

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