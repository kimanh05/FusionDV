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
li x13, 0x130d06162683e23f
li x14, 0x4b66508600b1e319
li x15, 0x2ffd0d7827a3b3c5
li x16, 0x44e1532d0f87ff1c
li x17, 0xab492c7212e79e4e
li x18, 0x42cf8e6f2ceec2e7
li x19, 0x9d45d7b6250d5104
li x20, 0x6a65d5b9c85deee1
li x8, 0x811ea7ef60eaf4a3
fmv.d.x f13, x8
li x8, 0xf96a19fb9fa9a9b9
fmv.d.x f14, x8
li x8, 0x7998d3379e7e5fad
fmv.d.x f15, x8
li x8, 0x91bdca7d929b02df
fmv.d.x f16, x8
li x8, 0x963e1ce9596affdb
fmv.d.x f17, x8
li x8, 0xccdd774f0676d2bc
fmv.d.x f18, x8
li x8, 0x550a657232158657
fmv.d.x f19, x8
li x8, 0xbc0fcce693092b5c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x931187dae536f2b8
sd x10, 0(x9)
li x10, 0xc0cd2ec04e6ebc5d
sd x10, 8(x9)
li x10, 0x620f29480df3aa54
sd x10, 16(x9)
li x10, 0x2e82d8af10c3c439
sd x10, 24(x9)
li x10, 0x614c3d12f572dd7b
sd x10, 32(x9)
li x10, 0x726b1049bc3d0b90
sd x10, 40(x9)
li x10, 0x873af39a6184b9e7
sd x10, 48(x9)
li x10, 0x66d69da2a2424884
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fltq.s x17, f13, f17
csrrs x13, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -1166
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.d f16, f15, rmm
csrrs x13, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x14, x15, 1214
c.slli x14, 61
fminm.s f19, f14, f13
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x16
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 12(x8)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
slti x15, x19, -1854
fmax.d f16, f17, f13
csrrs x20, fflags, x0
c.slli x20, 9
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 25
feq.s x13, f16, f20
csrrs x14, fflags, x0
c.addi x18, -29
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x18
fcvt.lu.d x16, f20, rdn
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x18
fsqrt.d f18, f17, rdn
csrrs x19, fflags, x0
sraw x18, x18, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, 9
csrrsi x18, cycle, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4013120275 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1180109401 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 862219814699224551
csrrw x14, mscratch, x18
fnmsub.s f15, f15, f15, f18, dyn
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x16, x14
fli.s f13, 2.0
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x20, x19, 0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fleq.d x19, f17, f18
csrrs x15, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 5(x8)
fence.i
li x11, 2415919061
fsw f14, 12(x11)
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x14, x17
fence.i
sll x13, x15, x13
li x9, 2415919045
ld x13, 10(x9)
fence.tso
div x18, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fsgnjn.d f14, f16, f16
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.lui x13, 0xfffea
fnmsub.d f18, f20, f19, f20, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x16, 28
csrrs x16, mcause, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x14, f19, f19
csrrs x19, fflags, x0
remuw x20, x15, x14
ori x18, x13, 1547
fcvt.d.lu f16, x20, dyn
csrrs x15, fflags, x0
fsgnjx.d f16, f19, f19
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x14, x13, x13
fleq.d x15, f19, f18
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x15
fle.d x19, f15, f17
csrrs x13, fflags, x0
fclass.s x13, f18
csrrs x16, fflags, x0
fence.i
fence.i
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x17
fli.s f20, 1.0
csrrs x13, fflags, x0
fence.i
c.and x15, x15
and x19, x13, x17
fmaxm.d f17, f20, f18
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x20, x13
fclass.d x14, f14
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x19, x15
fli.s f18, 256.0
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 8(x8)
csrrs x20, fflags, x0
fltq.s x14, f13, f16
csrrs x19, fflags, x0
c.srli x15, 1
fnmadd.d f13, f20, f14, f14, rtz
csrrs x18, fflags, x0
li x9, 2415919053
fsw f14, 0(x9)
csrrs x17, fflags, x0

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