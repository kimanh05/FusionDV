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
li x13, 0xd3456513488cdfc2
li x14, 0xa7c18064efe783c4
li x15, 0x89ae09cd509c46bd
li x16, 0x5671f6cc089c08e6
li x17, 0x22f665c3ec2d1ea1
li x18, 0x1592a0a3b1dd4bfe
li x19, 0x8dbaf43200c18f43
li x20, 0x12176ffda77af29f
li x8, 0xb80aee9f16eadb64
fmv.d.x f13, x8
li x8, 0xd4c47a904f767610
fmv.d.x f14, x8
li x8, 0xa7a170cd014dcd4d
fmv.d.x f15, x8
li x8, 0x8c7d1b2ee3d18740
fmv.d.x f16, x8
li x8, 0x1262c2dfc56252e5
fmv.d.x f17, x8
li x8, 0xe1b8e23577e81b98
fmv.d.x f18, x8
li x8, 0xdf1fb58ad969065b
fmv.d.x f19, x8
li x8, 0xd6e847660a061563
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe04cc41a478ebe7e
sd x10, 0(x9)
li x10, 0x4edfb0be563eda8
sd x10, 8(x9)
li x10, 0xdc98d02ebb302ef2
sd x10, 16(x9)
li x10, 0x29cab784dd59ef0e
sd x10, 24(x9)
li x10, 0xc0b58698c06ff4e3
sd x10, 32(x9)
li x10, 0x15951172e1944fed
sd x10, 40(x9)
li x10, 0x35f874763c398f9e
sd x10, 48(x9)
li x10, 0x398e1221206f0a54
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 11(x8)
fcvt.w.d x19, f15, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f17, x16, rdn
csrrs x13, fflags, x0
fnmadd.s f16, f17, f13, f18, dyn
csrrs x13, fflags, x0
feq.d x18, f16, f18
csrrs x18, fflags, x0
xor x15, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x18, x18, 18
c.slli x15, 13
li x17, -1707594426777510196
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x17
fmin.d f19, f17, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulw x16, x20, x13
fcvt.s.w f17, x19, dyn
csrrs x20, fflags, x0
and x14, x17, x17
fmaxm.s f19, f16, f20
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
srli x17, x18, 38
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x14
li x11, 2415919068
sb x17, 4(x11)
fadd.s f16, f20, f13, rtz
csrrs x14, fflags, x0
fmul.s f14, f18, f18, rmm
csrrs x13, fflags, x0
div x17, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919040
c.ldsp x15, 16(sp)
fle.d x16, f15, f13
csrrs x17, fflags, x0
csrrci x14, mtval2, 13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919040
sw x16, 10(x10)
li x10, 2415919052
c.sd x13, 0(x10)
fltq.s x20, f13, f15
csrrs x18, fflags, x0
c.addw x13, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x20
c.subw x13, x14
fsgnj.s f15, f18, f18
csrrs x20, fflags, x0
slliw x19, x18, 30
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fmul.s f13, f13, f20, rne
csrrs x15, fflags, x0
fence.i
froundnx.d f14, f17, rdn
csrrs x14, fflags, x0
fmax.d f13, f20, f16
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
fltq.d x15, f17, f17
csrrs x15, fflags, x0
fmaxm.d f13, f18, f17
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x16
fmsub.s f16, f18, f14, f14, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 51
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 1(x8)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmul.d f18, f17, f17, rup
csrrs x15, fflags, x0
mulh x20, x15, x20
fence.i
li x8, 2415919055
fsw f14, 16(x8)
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x13
mulhsu x18, x13, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x17, x15, 22
fence.i
slli x16, x17, 14
divuw x14, x17, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x17, x20, 19
li x16, 4696028197765235810
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval2, x16
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x13
fle.d x14, f19, f14
csrrs x19, fflags, x0
fence.i
fli.d f14, 0x1.0p-16
csrrs x19, fflags, x0
c.subw x14, x14
fmv.w.x f13, x15
csrrs x16, fflags, x0
mulhu x14, x18, x18
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 1(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 16(x9)
csrrs x20, fflags, x0
fleq.s x16, f15, f17
csrrs x19, fflags, x0
fmadd.d f13, f13, f13, f17, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919048
ld x16, 3(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x13, x20
fence.i
c.li x15, -28
csrrci x20, dscratch0, 30
fmsub.d f19, f20, f13, f13, dyn
csrrs x15, fflags, x0
c.slli x14, 24
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f17, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fsqrt.d f14, f19, rtz
csrrs x19, fflags, x0
li x10, 2415919049
lw x13, 11(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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