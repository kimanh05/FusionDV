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
li x13, 0x125fb890e1678cd5
li x14, 0x145a4c2a68cd6369
li x15, 0xafa12d6e79228af6
li x16, 0x66f5b11fbf7fee43
li x17, 0xc62dfc1d1c73b78c
li x18, 0x895b95340550df1
li x19, 0xfcff7a476a0ac476
li x20, 0x2862e656d94aed9c
li x8, 0xd2d8973764c249c3
fmv.d.x f13, x8
li x8, 0xeac593da925ed94e
fmv.d.x f14, x8
li x8, 0x2119bf7ce5df68f7
fmv.d.x f15, x8
li x8, 0xedc0a754df17f654
fmv.d.x f16, x8
li x8, 0x910e115c61988611
fmv.d.x f17, x8
li x8, 0x944c7416011f2fed
fmv.d.x f18, x8
li x8, 0x3e0b272df6f0d558
fmv.d.x f19, x8
li x8, 0xf84c155e6714158e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d09305fe65820f9
sd x10, 0(x9)
li x10, 0x5fa12826f54c9af3
sd x10, 8(x9)
li x10, 0xba2b46b6a74dd99
sd x10, 16(x9)
li x10, 0xbd942d2b4d52328d
sd x10, 24(x9)
li x10, 0x2834aea127e0a704
sd x10, 32(x9)
li x10, 0xd25623454b60cc5
sd x10, 40(x9)
li x10, 0xc142f0488383cc4b
sd x10, 48(x9)
li x10, 0xa25079704f36a767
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
fleq.d x16, f13, f20
csrrs x20, fflags, x0
fence.i
csrrci x18, dpc, 15
li x11, 2415919054
lb x16, 10(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x14, f18, dyn
csrrs x15, fflags, x0
csrrci x15, instret, 10
remw x14, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x15, x13, x14
sllw x13, x14, x15
remu x14, x15, x19
fnmadd.d f14, f17, f17, f16, dyn
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x12)
csrrs x15, fflags, x0
subw x19, x19, x17
csrrsi x14, mscratch, 16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x13, x17
fsgnjx.d f14, f14, f19
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sub x14, x13, x20
c.or x14, x14
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x15, f18, rne
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 1(x11)
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rup
csrrs x13, fflags, x0
fltq.d x19, f17, f19
csrrs x13, fflags, x0
fence.i
fence.i
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrci x19, cycle, 23
c.srai x15, 57
remuw x14, x18, x16
froundnx.d f13, f19, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulhsu x13, x18, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x18, x16
li x10, 2415919057
sw x15, 10(x10)
divu x17, x20, x15
fsgnjn.d f17, f19, f13
csrrs x13, fflags, x0
fmv.w.x f13, x16
csrrs x17, fflags, x0
andi x14, x19, 358
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x11, 2415919049
c.lw x13, 8(x11)
fmin.s f19, f18, f14
csrrs x19, fflags, x0
li x2, 2415919055
c.sdsp x15, 16(sp)
c.lui x14, 0xffff7
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
fclass.s x18, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
or x17, x15, x14
fnmadd.d f14, f19, f19, f20, rdn
csrrs x15, fflags, x0
li x20, 1606961577469250480
csrrw x20, mtval, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, rtz
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x11)
slliw x17, x15, 12
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x15, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x18, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -28
fcvt.lu.s x14, f15, dyn
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, -31
fcvt.d.l f18, x20, rup
csrrs x19, fflags, x0
c.sub x15, x14
froundnx.d f18, f14, rtz
csrrs x17, fflags, x0
li x8, 2415919043
lwu x15, 10(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x14, x19, x19
fminm.d f18, f13, f19
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x19
mulhu x19, x16, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x18, x17, x16
c.nop
fence.i
li x19, 1140949340
csrrc x15, dcsr, x19
fence.i
fsub.s f19, f18, f20, rne
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0x1b
c.slli x16, 49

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