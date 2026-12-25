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
li x13, 0xdb1780b66b3d1bb4
li x14, 0x1026857a64b75e7c
li x15, 0x1285822b393788aa
li x16, 0xab4f4ed2a2f4db07
li x17, 0x8bdeb8df264443e1
li x18, 0xa3b3ba3f98eca662
li x19, 0xcc3436ae5c5b4644
li x20, 0x5caa4ae9e449030
li x8, 0x26b617e8d5f185de
fmv.d.x f13, x8
li x8, 0x647ceb5e864996e5
fmv.d.x f14, x8
li x8, 0x4a43593b18e5900
fmv.d.x f15, x8
li x8, 0x8f37bd10269359ec
fmv.d.x f16, x8
li x8, 0x81e709304befd9b2
fmv.d.x f17, x8
li x8, 0x6f76d0de4224d6b5
fmv.d.x f18, x8
li x8, 0x140fa73ad8603c40
fmv.d.x f19, x8
li x8, 0x83af551db419f9c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc663e327fcf118a5
sd x10, 0(x9)
li x10, 0x678414b5ac7e2337
sd x10, 8(x9)
li x10, 0xf3e6a03bfdbe6149
sd x10, 16(x9)
li x10, 0x90675bce7962d80a
sd x10, 24(x9)
li x10, 0x479d3063b688820b
sd x10, 32(x9)
li x10, 0x9ef963ea960daf46
sd x10, 40(x9)
li x10, 0xe542992a36285828
sd x10, 48(x9)
li x10, 0xd222c8359a37719e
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
fminm.d f15, f20, f17
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rtz
csrrs x19, fflags, x0
li x10, 2415919067
sw x15, 14(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 197688367439360674
csrrw x19, instret, x20
froundnx.s f14, f13, dyn
csrrs x20, fflags, x0
c.slli x16, 63
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x14, x18, x14
fltq.d x18, f13, f15
csrrs x14, fflags, x0
fsgnj.s f17, f20, f18
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsgnj.s f13, f13, f20
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -2
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x19
li x10, 2415919069
c.lw x15, 4(x10)
srl x20, x17, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 2(x9)
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x14, x13
fmsub.s f15, f15, f15, f13, rne
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f15, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f15, f17, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x17, f19, f15
csrrs x20, fflags, x0
fsgnjn.s f20, f14, f13
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f13, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919071
c.lw x14, 0(x10)
xor x14, x19, x15
and x14, x20, x13
li x10, 2415919066
ld x15, 11(x10)
mul x15, x15, x16
fence.i
mulw x13, x13, x16
fmv.d.x f14, x14
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 38
slli x19, x16, 21
fence.i
li x12, 2415919068
lhu x15, 12(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x18, x13, x14
c.srai x14, 9
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x19, -906
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 0(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rtz
csrrs x14, fflags, x0
fsgnjn.d f14, f13, f15
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x17, x19
slli x18, x17, 57
fsgnjn.d f20, f15, f15
csrrs x17, fflags, x0
fcvt.l.s x17, f15, dyn
csrrs x18, fflags, x0
fence.i
fence.i
li x10, 2415919039
c.sd x15, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f17, f15, f13
csrrs x17, fflags, x0
feq.d x19, f14, f15
csrrs x19, fflags, x0
c.lui x18, 0x1f
divuw x16, x14, x14
remu x18, x17, x13
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f14, x17, dyn
csrrs x20, fflags, x0
fence.i
fnmsub.s f17, f16, f20, f15, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x14, x13, x18
remu x17, x13, x15
li x8, 2415919059
ld x16, 10(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
rem x17, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence iw, rw
fence.i
c.addw x15, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
fcvt.d.w f15, x16
csrrs x19, fflags, x0
slliw x13, x18, 29
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x19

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