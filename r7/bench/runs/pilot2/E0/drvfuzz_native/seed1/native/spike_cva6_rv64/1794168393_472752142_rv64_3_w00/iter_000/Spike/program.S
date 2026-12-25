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
li x13, 0x231ecbb143c78e56
li x14, 0x7d4fbd3a9f559dd7
li x15, 0xc2c5ffb33aeb0e7b
li x16, 0x6ceb6f4355f9465a
li x17, 0xf7f01bbd18a4cbfd
li x18, 0xfd93419e0408e974
li x19, 0x597923bae3f4ea94
li x20, 0x4c47aa0d7df9fc07
li x8, 0x192f7747aa876785
fmv.d.x f13, x8
li x8, 0xa871cf1ddf7e4333
fmv.d.x f14, x8
li x8, 0xb85e0b86c0ceba7e
fmv.d.x f15, x8
li x8, 0x5084183005038bf1
fmv.d.x f16, x8
li x8, 0x7e3bc74157dc0c45
fmv.d.x f17, x8
li x8, 0x5fe93674b4b0b6bb
fmv.d.x f18, x8
li x8, 0xbe2a1cc9827a7b43
fmv.d.x f19, x8
li x8, 0x279ecb284b60fdef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x99957c1f535152a2
sd x10, 0(x9)
li x10, 0x79e751ab3ed2e327
sd x10, 8(x9)
li x10, 0x3194b45ea0f97a1c
sd x10, 16(x9)
li x10, 0xb9f61eff056e7e26
sd x10, 24(x9)
li x10, 0x31b787579f4673a8
sd x10, 32(x9)
li x10, 0x9c5fb9c6d3d6fca6
sd x10, 40(x9)
li x10, 0xa47f885cfc596744
sd x10, 48(x9)
li x10, 0x2ff5e717e9bd8ff3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 14(x9)
csrrs x13, fflags, x0
li x17, 1611010271018659088
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch0, x17
fminm.s f13, f19, f14
csrrs x20, fflags, x0
remu x20, x16, x14
fltq.d x19, f16, f15
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4623909986573464328 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1452098968473347633 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f19, f16, f15, rdn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x14, dscratch0, 2
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x13
mulhu x15, x14, x15
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 15(x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -32
fminm.d f16, f15, f14
csrrs x20, fflags, x0
sub x19, x13, x19
fmin.d f18, f17, f20
csrrs x20, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x13
c.ebreak
c.addi16sp sp, 16
froundnx.s f17, f18, dyn
csrrs x15, fflags, x0
fcvt.d.wu f17, x19
csrrs x15, fflags, x0
fcvt.s.lu f15, x14, rup
csrrs x14, fflags, x0
fle.s x18, f15, f16
csrrs x15, fflags, x0
fence.i
froundnx.s f20, f17, rmm
csrrs x17, fflags, x0
fsgnjx.d f16, f15, f13
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f13, f18, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x19, x13
mul x17, x13, x17
fnmadd.d f18, f16, f17, f18, rup
csrrs x15, fflags, x0
c.subw x14, x13
csrrsi x14, dscratch0, 17
fsgnj.d f19, f14, f13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x15, 56
fround.s f16, f15, rup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x15, x17
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 9(x9)
csrrs x18, fflags, x0
or x13, x20, x16
fclass.d x14, f20
csrrs x17, fflags, x0
remuw x18, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x18
c.subw x14, x14
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 5(x8)
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x9)
li x10, 2415919057
lwu x14, 2(x10)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1285829513 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2784515460 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x15, x15, x18
fltq.s x14, f20, f16
csrrs x16, fflags, x0
sllw x19, x16, x18
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x14
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x15, 1524
fence.i
fmaxm.d f16, f20, f15
csrrs x13, fflags, x0
fence.i
divw x14, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x13
li x8, 2415919064
lw x13, 0(x8)
fence.i
addiw x13, x17, 997
mulhu x14, x16, x15
fmsub.s f14, f16, f16, f16, dyn
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 43
fltq.d x15, f16, f20
csrrs x17, fflags, x0
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x13, f18, f16
csrrs x13, fflags, x0
feq.d x17, f13, f13
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x16, -356
fli.d f14, 0x1.0p-3
csrrs x18, fflags, x0
li x11, 2415919071
c.ld x15, 8(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x19, x13
slliw x19, x13, 26
li x11, 2415919041
fld f19, 10(x11)
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 14(x11)
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
fleq.d x14, f16, f16
csrrs x18, fflags, x0
li x9, 2415919051
fsw f20, 15(x9)
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x16, x19, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x12)
fence.i
li x20, -224437798316702281
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval, x20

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