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
li x13, 0xd6ea6be1dc5e6ead
li x14, 0x8e6790b4ebc1ae13
li x15, 0x503ea469fbf51dc6
li x16, 0x5a7aa09ee3c600f4
li x17, 0x7f0d228c2cb589e0
li x18, 0xdaf0643126c4c956
li x19, 0xb0ae0c6bae4dbf2f
li x20, 0xb1697d8993a90a4d
li x8, 0xdd00bd82c8a6e787
fmv.d.x f13, x8
li x8, 0x1a7c076467b2d938
fmv.d.x f14, x8
li x8, 0x11ab9beb0e5527f8
fmv.d.x f15, x8
li x8, 0x5ee84e51cd36e0dc
fmv.d.x f16, x8
li x8, 0xe6a6cfd5d42e568e
fmv.d.x f17, x8
li x8, 0xb630009ed7d86c94
fmv.d.x f18, x8
li x8, 0xdcb5b59c72143f65
fmv.d.x f19, x8
li x8, 0x40d869e0fbadcdb4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf3ae1c36d3d8bc15
sd x10, 0(x9)
li x10, 0x17a0d282366700a
sd x10, 8(x9)
li x10, 0xfc1efca280604457
sd x10, 16(x9)
li x10, 0x3ab63e98f12763a0
sd x10, 24(x9)
li x10, 0x15204fae4210172f
sd x10, 32(x9)
li x10, 0x556649cdc9151d14
sd x10, 40(x9)
li x10, 0xd40357880e00b5d5
sd x10, 48(x9)
li x10, 0xe76ab573dc497286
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
remw x14, x15, x18
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x13
fsgnj.s f20, f16, f14
csrrs x15, fflags, x0
fcvt.lu.s x17, f13, rne
csrrs x14, fflags, x0
fence.i
fcvt.s.wu f16, x18, rtz
csrrs x16, fflags, x0
c.andi x13, -13
rem x16, x17, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x14, fflags, x0
flt.d x16, f18, f16
csrrs x13, fflags, x0
c.srai x13, 23
fcvt.wu.s x13, f16, rtz
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
fsgnjx.s f18, f19, f16
csrrs x19, fflags, x0
fmsub.s f16, f13, f14, f13, rup
csrrs x15, fflags, x0
fmul.d f17, f13, f14, rup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x17, x19, x15
c.mv x18, x19
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
subw x15, x18, x18
andi x15, x20, 986
srlw x20, x16, x14
mulw x19, x20, x13
srli x16, x16, 28
li x11, 2415919032
sd x13, 15(x11)
remuw x18, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x14, 1
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919049
c.lwsp x18, 4(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fmsub.d f19, f13, f20, f18, rmm
csrrs x17, fflags, x0
fsgnjx.s f16, f15, f16
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 10(x9)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x20
fcvt.d.s f13, f19
csrrs x15, fflags, x0
froundnx.d f14, f15, rdn
csrrs x14, fflags, x0
mulhsu x19, x19, x15
c.sub x14, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
li x18, 69
csrrc x16, fcsr, x18
li x12, 2415919054
lb x17, 14(x12)
li x13, 2434959012026022497
csrrc x20, mtval, x13
sltiu x19, x19, -1776
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rmm
csrrs x15, fflags, x0
fmul.s f19, f13, f15, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x15
li x8, 2415919068
c.lw x13, 16(x8)
divw x13, x18, x15
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 2(x9)
csrrs x18, fflags, x0
fence.i
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 9(x9)
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -32
li x13, 1 # SDModel boundary_value: integer boundary operand
and x20, x13, x17
remuw x18, x13, x20
fcvt.wu.s x13, f13, rup
csrrs x13, fflags, x0
fleq.d x15, f14, f20
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x15, 651264
li x8, 2415919072
flw f19, 5(x8)
csrrs x18, fflags, x0
fence.i
fmadd.d f15, f14, f18, f13, rup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
fle.d x13, f13, f18
csrrs x20, fflags, x0
froundnx.d f17, f13, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x20
sub x17, x17, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f14, f15, f16, f14, rtz
csrrs x17, fflags, x0
li x10, 2415919062
c.sw x15, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 5(x10)
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x16
fence.i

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