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
li x13, 0x16f967d1f89eed40
li x14, 0xe68e0e4513bed9b0
li x15, 0x296fbe5c9c4757ce
li x16, 0x33d6eb0b4b18b652
li x17, 0x806103df3ae76968
li x18, 0x2a4e518d2d785e6a
li x19, 0xfc8fc2b1418dcce2
li x20, 0x424acb42e5d5475a
li x8, 0xe3591a8cc16407ab
fmv.d.x f13, x8
li x8, 0x634f2b460314b202
fmv.d.x f14, x8
li x8, 0x4ddf991597b1e725
fmv.d.x f15, x8
li x8, 0xa04b2fed01850e9d
fmv.d.x f16, x8
li x8, 0x74ba83701d808185
fmv.d.x f17, x8
li x8, 0x4ba591821fc6f382
fmv.d.x f18, x8
li x8, 0xbc1ff3e79a0bbc2
fmv.d.x f19, x8
li x8, 0x2b3caf5a0a0166be
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f0e3d866125ffbc
sd x10, 0(x9)
li x10, 0xc749a7013987c826
sd x10, 8(x9)
li x10, 0x786e74dfb1c6fcdb
sd x10, 16(x9)
li x10, 0x6bff5f7beaae3b1e
sd x10, 24(x9)
li x10, 0xc720a92c651094b5
sd x10, 32(x9)
li x10, 0xa3664215ad5e989d
sd x10, 40(x9)
li x10, 0x4a728447e385c559
sd x10, 48(x9)
li x10, 0xfd49a75e6d407b7d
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
fclass.d x15, f15
csrrs x13, fflags, x0
c.nop
fltq.s x14, f13, f13
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x15, x13, x18
li x12, 2415919043
ld x16, 7(x12)
fmax.d f15, f16, f17
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x14
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x18
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x9)
fmaxm.s f15, f16, f19
csrrs x19, fflags, x0
c.andi x15, 7
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x16
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
li x12, 2415919061
c.sw x15, 12(x12)
sltu x17, x19, x15
divuw x16, x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulhsu x16, x16, x15
fence.i
fsgnj.d f17, f16, f19
csrrs x14, fflags, x0
sltiu x20, x15, -11
fmaxm.s f15, f20, f19
csrrs x20, fflags, x0
mulh x17, x16, x17
fence.i
fsqrt.d f19, f19, rne
csrrs x14, fflags, x0
fence.i
subw x18, x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f19, f13, f17, f20, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x12, 2415919039
lb x15, 3(x12)
li x12, 2415919055
lh x17, 9(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -1199
csrrwi x13, frm, 8
slt x13, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x16, f16, f19
csrrs x18, fflags, x0
sraw x15, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8809161840159756854 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1553070012859261695 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x15, fflags, x0
fmsub.s f14, f20, f20, f16, rtz
csrrs x17, fflags, x0
fence.i
li x9, 2415919062
sw x19, 12(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x20
fsgnj.s f14, f18, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x17, x14, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x15, 38
feq.s x13, f19, f18
csrrs x15, fflags, x0
c.add x19, x14
sub x18, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x13, x17
fence.i
fmsub.d f16, f16, f16, f19, rup
csrrs x17, fflags, x0
li x10, 2415919042
c.ld x14, 0(x10)
fsub.d f19, f18, f14, rmm
csrrs x16, fflags, x0
fence.i
c.andi x13, -11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x19
fnmsub.d f18, f16, f18, f19, rdn
csrrs x17, fflags, x0
li x9, 2415919040
c.ld x15, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x16, f15, rup
csrrs x18, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 6(x9)
csrrs x19, fflags, x0
fcvt.wu.s x16, f16, rup
csrrs x15, fflags, x0
fence.i
li x11, 2415919044
fsw f17, 9(x11)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 12(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f19, f15, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rdn
csrrs x18, fflags, x0
froundnx.d f13, f17, rtz
csrrs x18, fflags, x0
fleq.s x14, f16, f16
csrrs x13, fflags, x0
csrrwi x13, mtval, 21
fmaxm.s f18, f13, f13
csrrs x16, fflags, x0
li x12, 2415919036
c.lw x14, 16(x12)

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