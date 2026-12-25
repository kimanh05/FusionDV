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
li x13, 0xe9226b9bee9a8929
li x14, 0x5bc8b6047fa44616
li x15, 0xd9a06c9b500d26b7
li x16, 0x2b482ad259f15c65
li x17, 0x589a1fc6920229d
li x18, 0x17083291f9d862cd
li x19, 0xccba692162a0ea24
li x20, 0xf4c2ecfe2e70908c
li x8, 0xb6dbf9efe566cbc4
fmv.d.x f13, x8
li x8, 0xf9b3e27a766fa17e
fmv.d.x f14, x8
li x8, 0x619f9d564bddc3a2
fmv.d.x f15, x8
li x8, 0x259335dc90f3ad69
fmv.d.x f16, x8
li x8, 0x947cc63c6fb06b3
fmv.d.x f17, x8
li x8, 0x98203673ef0f4bb9
fmv.d.x f18, x8
li x8, 0x9da770d8c50afd83
fmv.d.x f19, x8
li x8, 0xfee1ede7b0260326
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2fcaeccfc46d9ad9
sd x10, 0(x9)
li x10, 0x6d9d154caedae28d
sd x10, 8(x9)
li x10, 0xf3c097637cdb762b
sd x10, 16(x9)
li x10, 0xc87967ee8d526974
sd x10, 24(x9)
li x10, 0x697e7c58a8348719
sd x10, 32(x9)
li x10, 0x8924b02920f6044c
sd x10, 40(x9)
li x10, 0xb0d2eb1d5ac500e8
sd x10, 48(x9)
li x10, 0x7172c04cc74ac17b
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
fence.i
li x11, 2415919049
c.ld x13, 0(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
fli.d f13, 0.625
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f17, 0.3125
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f19, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x20, x18, x17
fcvt.wu.d x20, f15, rmm
csrrs x13, fflags, x0
lui x20, 589824
mulw x13, x15, x15
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x19
li x14, 2
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x14
mul x18, x20, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x17, x18, x13
fsub.s f18, f15, f20, dyn
csrrs x20, fflags, x0
li x10, 2415919035
sh x17, 6(x10)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 8(x8)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x19, dscratch0, 16
c.and x14, x15
sltu x20, x18, x15
fmin.s f18, f14, f16
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x13, f18, f13
csrrs x16, fflags, x0
fcvt.s.l f13, x16, dyn
csrrs x15, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 11(x9)
csrrs x19, fflags, x0
fnmsub.s f14, f16, f13, f18, rmm
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x17, x16
fence.i
c.or x14, x13
li x12, 2415919071
c.sw x13, 12(x12)
sll x20, x20, x14
c.addw x13, x14
fcvt.d.wu f14, x17
csrrs x13, fflags, x0
fmv.x.d x19, f14
csrrs x17, fflags, x0
fence.i
fcvtmod.w.d x15, f18, rtz
csrrs x14, fflags, x0
fence.i
c.andi x13, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f13, f20, f20, f20, rdn
csrrs x16, fflags, x0
ori x14, x17, 533
fence.i
divu x18, x18, x13
fcvt.l.d x19, f18, rtz
csrrs x20, fflags, x0
c.lui x14, 0x9
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x19, f19, f14
csrrs x13, fflags, x0
mulhsu x16, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x19, x14, x18
lui x17, 307200
fence.i
li x11, 2415919051
sb x17, 11(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x19, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 0(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x17
fence.i
li x14, 4
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x14
fsgnjx.s f13, f14, f17
csrrs x13, fflags, x0
li x2, 2415919066
c.swsp x19, 4(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x18
remu x16, x15, x13
fmax.d f14, f19, f20
csrrs x18, fflags, x0
fmadd.s f19, f15, f20, f16, rtz
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x19, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x18, x15, x15
fmv.w.x f20, x19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x20, x13
sraw x17, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rne
csrrs x16, fflags, x0
c.srli x15, 11
li x8, 2415919038
sh x17, 11(x8)
li x9, 2415919042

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