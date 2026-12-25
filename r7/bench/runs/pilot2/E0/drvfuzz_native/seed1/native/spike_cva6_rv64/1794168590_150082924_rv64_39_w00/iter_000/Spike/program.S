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
li x13, 0x94bb2988947ca292
li x14, 0xb4fee075ee02403f
li x15, 0x4be1e6fc47c19d9c
li x16, 0x8476e5604d233515
li x17, 0x19462af18ea6fe5a
li x18, 0x1cb29e1d51c92ba2
li x19, 0xcdd7c31997a3aebc
li x20, 0xf4c4fbc4ebd67416
li x8, 0x492f5772fdbd5a12
fmv.d.x f13, x8
li x8, 0x5028f565c9663ccc
fmv.d.x f14, x8
li x8, 0x692f9c1173cf440b
fmv.d.x f15, x8
li x8, 0x3b5c504bbde3ac07
fmv.d.x f16, x8
li x8, 0x488f55b32d0e0a5c
fmv.d.x f17, x8
li x8, 0x154368a871e4f210
fmv.d.x f18, x8
li x8, 0xba16091f67684f5e
fmv.d.x f19, x8
li x8, 0x24afe3bd83998464
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad24c26ccb8f21ba
sd x10, 0(x9)
li x10, 0x3e2b3d55c15994ae
sd x10, 8(x9)
li x10, 0x32eb6e0adaff9a7
sd x10, 16(x9)
li x10, 0x6462fb4711da7f88
sd x10, 24(x9)
li x10, 0xc578e4eb0647b93c
sd x10, 32(x9)
li x10, 0x7915318f7b6548fe
sd x10, 40(x9)
li x10, 0x91ae4b674cf68ba8
sd x10, 48(x9)
li x10, 0xab351d2b4e103a94
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 3016512925379971908
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval, x13
fmsub.d f15, f20, f16, f17, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f20, f17, f19
csrrs x15, fflags, x0
sra x16, x17, x15
li x2, 2415919048
c.sdsp x17, 0(sp)
fence.i
fence.i
fcvt.s.wu f13, x20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fleq.d x14, f18, f18
csrrs x14, fflags, x0
divw x16, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f13, f14, f19
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x13
fcvt.s.lu f17, x15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 5(x10)
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x14, x19, -1529
fence ir, o
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f13, f14
csrrs x15, fflags, x0
addw x13, x15, x17
fnmsub.d f15, f17, f13, f13, rne
csrrs x19, fflags, x0
fmv.d.x f13, x15
csrrs x18, fflags, x0
li x12, 2415919048
sw x13, 16(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x16
fdiv.s f17, f13, f16, rup
csrrs x15, fflags, x0
mul x16, x20, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 4
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x16
fadd.s f18, f20, f14, rtz
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x12)
csrrs x20, fflags, x0
fsub.s f20, f15, f17, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x15, x18, x16
fcvt.wu.s x13, f19, rne
csrrs x13, fflags, x0
fdiv.s f19, f19, f15, rup
csrrs x19, fflags, x0
divu x15, x19, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 31
slt x16, x13, x14
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
fdiv.d f15, f14, f15, dyn
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 61
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 60
fcvt.wu.s x14, f15, dyn
csrrs x19, fflags, x0
fsgnjn.d f18, f18, f19
csrrs x15, fflags, x0
c.slli x20, 26
li x10, 2415919067
lw x15, 6(x10)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 0(x9)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 7(x10)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 8(x8)
fmv.d.x f19, x13
csrrs x16, fflags, x0
fmin.d f13, f19, f20
csrrs x16, fflags, x0
fence.i
fence.i
c.ebreak
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x19
fround.d f16, f19, rtz
csrrs x15, fflags, x0
li x11, 2415919045
c.lw x13, 0(x11)
li x9, 2415919045
ld x20, 6(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 19
fmin.d f14, f20, f13
csrrs x14, fflags, x0
divu x18, x19, x20
rem x17, x18, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
c.lui x20, 0xc
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f18, f18, f18
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x13, x16, -1453
srl x20, x19, x13
slt x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x19, x20, x17
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
c.addiw x15, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f16, f14, rup # Post data-sensitive cleanup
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