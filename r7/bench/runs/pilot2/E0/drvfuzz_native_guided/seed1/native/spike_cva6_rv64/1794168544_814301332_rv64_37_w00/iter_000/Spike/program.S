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
li x13, 0x92f66c4e28e53f99
li x14, 0x61dd002307e02b8c
li x15, 0xf22542fb468a1765
li x16, 0x79919060c64d062d
li x17, 0x3a39d19cfd03e7ae
li x18, 0x6ea30eb8949a4b02
li x19, 0x1f18e66718b218ad
li x20, 0xb4b3aa24f7e61d94
li x8, 0x6061484307d5e48a
fmv.d.x f13, x8
li x8, 0x69b221502900cb43
fmv.d.x f14, x8
li x8, 0xe3f678dda195c336
fmv.d.x f15, x8
li x8, 0xfd944411f1584481
fmv.d.x f16, x8
li x8, 0x1b86e7a5f9fa3e3e
fmv.d.x f17, x8
li x8, 0x55bd0ff1b04fa3c9
fmv.d.x f18, x8
li x8, 0x6b671fb0f2a2fa0c
fmv.d.x f19, x8
li x8, 0x28b00a44884aedab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1e7dc0483e418006
sd x10, 0(x9)
li x10, 0x3d5c7320b140aa77
sd x10, 8(x9)
li x10, 0x203a9dafa9bfe143
sd x10, 16(x9)
li x10, 0xf5da6f7be998a4f4
sd x10, 24(x9)
li x10, 0x6aee9b123091cf38
sd x10, 32(x9)
li x10, 0xbb9605659af02bcf
sd x10, 40(x9)
li x10, 0xfb1fbb35bdcf4a3f
sd x10, 48(x9)
li x10, 0x1d0bdf485834f7c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
fle.s x15, f19, f19
csrrs x19, fflags, x0
sraiw x17, x15, 8
fence.i
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 9(x11)
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x17, fflags, x0
feq.s x17, f15, f15
csrrs x20, fflags, x0
fadd.d f20, f17, f15, rdn
csrrs x17, fflags, x0
c.lui x13, 0x3
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
fnmadd.s f19, f18, f14, f17, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f16, f16, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f16, f14, f18
csrrs x18, fflags, x0
fcvtmod.w.d x14, f17, rtz
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 13(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x15
flt.s x19, f13, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x14
c.xor x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x14, x13, x17
fcvt.lu.s x15, f20, dyn
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrwi x14, mtval, 9
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x19
andi x13, x19, -235
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fence.i
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x17
mulw x19, x19, x19
fence iow, iorw
srl x17, x14, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x18
csrrsi x14, cycle, 8
remw x20, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
fence r, io
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x17
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 1(x8)
csrrs x18, fflags, x0
fmv.x.w x17, f19
csrrs x15, fflags, x0
fsgnjn.s f15, f14, f20
csrrs x14, fflags, x0
fence.i
c.slli x14, 59
srlw x20, x14, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x15
lui x17, 12288
fcvt.s.lu f19, x13, dyn
csrrs x20, fflags, x0
fsgnjn.s f17, f19, f13
csrrs x13, fflags, x0
c.add x20, x18
fcvt.d.wu f14, x15
csrrs x19, fflags, x0
fminm.d f19, f18, f13
csrrs x19, fflags, x0
fcvt.w.d x18, f13, dyn
csrrs x19, fflags, x0
li x10, 2415919039
flw f19, 6(x10)
csrrs x16, fflags, x0
sub x15, x18, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, 9
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 12(x10)
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x18, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x18, x18, x13
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x16, f15, f13
csrrs x15, fflags, x0
li x18, 1141521612
csrrw x18, dcsr, x18
mulh x13, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919033
c.sdsp x19, 8(sp)
fence.i
c.srli x13, 59
c.ebreak
fle.d x14, f18, f20
csrrs x13, fflags, x0
fminm.s f19, f16, f16
csrrs x17, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x15, fflags, x0
li x12, 2415919048
lhu x16, 7(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 37
fleq.s x13, f14, f16
csrrs x14, fflags, x0
li x12, 2415919040
lw x13, 4(x12)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
fleq.s x18, f18, f20
csrrs x15, fflags, x0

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