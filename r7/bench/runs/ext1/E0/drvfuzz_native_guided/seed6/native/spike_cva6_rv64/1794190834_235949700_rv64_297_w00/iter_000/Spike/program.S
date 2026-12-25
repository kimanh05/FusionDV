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
li x13, 0x9956308b383b7753
li x14, 0xfe0378ca85e72c79
li x15, 0x42857907b0a2ec77
li x16, 0x1327077f1a8ce68f
li x17, 0x2ff8c95a28380c83
li x18, 0x9ed6758361147071
li x19, 0x8a98ee92e621acb0
li x20, 0xe8b1014848ff0e6d
li x8, 0xcade1d6a7d91131e
fmv.d.x f13, x8
li x8, 0xfeef7d2cd91dcdc7
fmv.d.x f14, x8
li x8, 0xbc525b86939c4105
fmv.d.x f15, x8
li x8, 0x1fd7070ff1618006
fmv.d.x f16, x8
li x8, 0x7711b575a7012580
fmv.d.x f17, x8
li x8, 0xa140cb0fe3276652
fmv.d.x f18, x8
li x8, 0x76bd73da69f7dd94
fmv.d.x f19, x8
li x8, 0x1127a9b8297c4550
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ec952ae4d14efe2
sd x10, 0(x9)
li x10, 0x9c4a3ec30aeb69
sd x10, 8(x9)
li x10, 0x399194e80220eec9
sd x10, 16(x9)
li x10, 0x53e338c466b32385
sd x10, 24(x9)
li x10, 0x1d482bd6bbcf7c6c
sd x10, 32(x9)
li x10, 0x890e1b19eb72a703
sd x10, 40(x9)
li x10, 0x2647f26a918bcdb
sd x10, 48(x9)
li x10, 0x7db6c25450876dbb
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
csrrci x17, instret, 12
divu x15, x20, x20
fence.i
fence.i
fmadd.s f20, f13, f16, f16, dyn
csrrs x14, fflags, x0
c.lui x20, 0xfffe6
fsgnjn.s f15, f19, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x20
c.addi16sp sp, 16
li x8, 2415919035
lh x14, 6(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x13, x19, x19
fsub.d f16, f15, f17, dyn
csrrs x15, fflags, x0
divw x18, x15, x20
c.addiw x18, -31
fleq.s x20, f20, f14
csrrs x14, fflags, x0
fence.i
fminm.d f17, f15, f17
csrrs x15, fflags, x0
feq.d x17, f20, f20
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvtmod.w.d x19, f19, rtz
csrrs x16, fflags, x0
c.lui x17, 0xffff5
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 4(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 23
fli.d f14, 0x1.0p-4
csrrs x13, fflags, x0
fmaxm.s f17, f19, f16
csrrs x20, fflags, x0
li x2, 2415919072
c.swsp x13, 16(sp)
mulhu x17, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x20, x13, x20
fltq.d x13, f16, f14
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 12
fround.d f16, f19, rne
csrrs x17, fflags, x0
fli.d f16, 0.75
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x20, 50
divu x15, x16, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x18, x18, x15
fence.i
c.or x14, x13
li x12, 2415919049
c.sd x14, 0(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 124027433 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 506338553 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x15, x14
fcvt.s.wu f20, x18, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.l f20, x16, rne
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x15, x15
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x9)
slli x19, x15, 8
c.nop
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x15, 30
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fmadd.d f16, f19, f16, f15, rtz
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
c.addi x14, 8
srli x16, x15, 38
fminm.s f17, f14, f19
csrrs x18, fflags, x0
c.addiw x14, 23
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x11)
fcvt.s.lu f16, x14, rup
csrrs x15, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 16(x11)
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -24
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, -19
fence.i
slt x15, x14, x19
fminm.s f15, f18, f13
csrrs x19, fflags, x0
c.slli x14, 34
li x17, 3959626490320127330
csrrs x19, instret, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f17, f19, f14
csrrs x20, fflags, x0
fminm.d f17, f17, f13
csrrs x17, fflags, x0
fmv.d.x f17, x18
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmsub.s f15, f15, f18, f18, rne
csrrs x15, fflags, x0
li x8, 2415919037
lwu x17, 11(x8)
fmv.w.x f18, x15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x14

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