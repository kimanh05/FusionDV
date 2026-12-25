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
li x13, 0x6d0149d6740180de
li x14, 0x80bd9ac75959d43
li x15, 0x8810b7e87ad45675
li x16, 0x518b85fc6aeea2d9
li x17, 0xa4fb6233fca866a8
li x18, 0x3a22d23e72ffd108
li x19, 0xebcdf4c7059b6e64
li x20, 0x2e42e18bac572297
li x8, 0x31d1e84b1d674334
fmv.d.x f13, x8
li x8, 0xf3f27fbce2cad97b
fmv.d.x f14, x8
li x8, 0xd020c0fa3b1a9e35
fmv.d.x f15, x8
li x8, 0x909ecfd551ee4b10
fmv.d.x f16, x8
li x8, 0x26de848a8d8fedb
fmv.d.x f17, x8
li x8, 0x23184a536121c0a1
fmv.d.x f18, x8
li x8, 0x4c1dc20dd698bf47
fmv.d.x f19, x8
li x8, 0x29c72c01f7067205
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb429e30d8add5b3f
sd x10, 0(x9)
li x10, 0x94bf04731eda91bc
sd x10, 8(x9)
li x10, 0xce44d829f0afac8d
sd x10, 16(x9)
li x10, 0xaa3184524b4a80a8
sd x10, 24(x9)
li x10, 0x8f3ec23f8c51c43b
sd x10, 32(x9)
li x10, 0x1e9bfab6fa954c2d
sd x10, 40(x9)
li x10, 0x21ba0b0746f53c0
sd x10, 48(x9)
li x10, 0x215f296e2c86726c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
mulw x17, x20, x15
fmaxm.s f16, f19, f15
csrrs x16, fflags, x0
fmaxm.s f18, f16, f16
csrrs x14, fflags, x0
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fsub.d f13, f14, f20, dyn
csrrs x19, fflags, x0
fltq.d x13, f20, f19
csrrs x17, fflags, x0
fsgnjn.s f16, f18, f18
csrrs x13, fflags, x0
fleq.s x16, f13, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x16, x16, x16
fcvt.s.wu f17, x14, dyn
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x18
li x10, 2415919062
c.lw x15, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x18
sra x19, x19, x19
fnmsub.d f16, f15, f16, f20, rne
csrrs x17, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
rem x16, x19, x14
srli x15, x15, 6
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rup
csrrs x20, fflags, x0
remuw x15, x17, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
fence.i
li x11, 2415919072
c.sw x13, 0(x11)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
div x20, x14, x17
fmsub.d f16, f15, f15, f13, rne
csrrs x15, fflags, x0
fmin.s f18, f14, f14
csrrs x14, fflags, x0
c.lui x19, 0xffff3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x13, f20, dyn
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 2(x10)
c.addiw x16, -27
divu x18, x18, x17
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 30
fence.i
c.nop
fence.i
fence.i
fmax.s f17, f15, f19
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, rdn
csrrs x15, fflags, x0
c.andi x15, 11
li x12, 2415919047
c.lw x14, 16(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1413413583192184905 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2653289749878100869 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x17, 21
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 26
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, rtz
csrrs x18, fflags, x0
fclass.d x18, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 9
c.li x14, -26
li x12, 2415919070
ld x14, 10(x12)
lui x15, 978944
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x17
fadd.s f19, f13, f19, rup
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x15, x20, x18
fence.i
fcvt.s.wu f17, x13, dyn
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x13
fle.s x13, f20, f19
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x15, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x14, x20
mulhu x17, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f19, 128.0
csrrs x19, fflags, x0
fmax.s f18, f16, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x13, 16
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x20
fminm.s f16, f17, f18
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x17
mulhu x13, x18, x18
c.andi x14, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
fsgnjn.s f16, f13, f15
csrrs x20, fflags, x0
froundnx.s f19, f17, rtz
csrrs x16, fflags, x0
li x10, 2415919064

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