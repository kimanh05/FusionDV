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
li x13, 0x702785e79bd1e1f8
li x14, 0x42f8b94566235aed
li x15, 0xb1646e789604d87
li x16, 0x96527528d4bffd5a
li x17, 0xd0f529229c884733
li x18, 0x9d85366801f9805
li x19, 0x5171544c04239e70
li x20, 0x7b44ebcf279ba1a1
li x8, 0x7cf2b958372839da
fmv.d.x f13, x8
li x8, 0x730fc4970b5edbb
fmv.d.x f14, x8
li x8, 0x70a98c3ec209d06d
fmv.d.x f15, x8
li x8, 0xac31ed35ea3a1ea1
fmv.d.x f16, x8
li x8, 0xc15191392560588
fmv.d.x f17, x8
li x8, 0x419bf4154e941d40
fmv.d.x f18, x8
li x8, 0x77175d536b80d10b
fmv.d.x f19, x8
li x8, 0xe62d0324485d5d99
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbb3f3dd7128853
sd x10, 0(x9)
li x10, 0x7801fc4e4c7a28b2
sd x10, 8(x9)
li x10, 0x4acd4fcb0a5020c
sd x10, 16(x9)
li x10, 0x4209f30cdb08bc6
sd x10, 24(x9)
li x10, 0x3d98d95f538e009
sd x10, 32(x9)
li x10, 0x6aeb97022fc59640
sd x10, 40(x9)
li x10, 0xf371de34496aee50
sd x10, 48(x9)
li x10, 0x836c4180bda2d3e7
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
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 4(x8)
slli x17, x15, 2
fcvt.wu.s x19, f15, rmm
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
add x16, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x15, x17
div x17, x16, x20
c.or x14, x15
fmin.d f15, f20, f18
csrrs x14, fflags, x0
feq.d x17, f19, f14
csrrs x13, fflags, x0
andi x14, x14, 1664
fleq.d x14, f20, f17
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x13
c.addiw x19, 21
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, 10
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
fmv.w.x f13, x18
csrrs x18, fflags, x0
feq.d x16, f13, f19
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
mulw x15, x14, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x17
sub x19, x15, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f16, f15, f18, f15, dyn
csrrs x14, fflags, x0
fence.i
fence.i
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 7(x9)
csrrs x16, fflags, x0
fnmsub.d f14, f19, f13, f13, rtz
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x18
srlw x14, x20, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x15, f20, dyn
csrrs x15, fflags, x0
div x15, x14, x13
fadd.s f19, f14, f15, dyn
csrrs x16, fflags, x0
fdiv.d f17, f13, f13, rdn
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 11
c.andi x14, 24
csrrsi x16, dscratch1, 12
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x16, x13, 4
fsgnjx.s f20, f14, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmax.d f16, f17, f14
csrrs x17, fflags, x0
fence.tso
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fmv.x.w x19, f19
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x17, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x12, 2415919058
flw f16, 7(x12)
csrrs x19, fflags, x0
fcvt.s.d f15, f14, rdn
csrrs x20, fflags, x0
flt.s x18, f17, f14
csrrs x18, fflags, x0
li x9, 2415919036
flw f15, 11(x9)
csrrs x20, fflags, x0
fdiv.d f17, f16, f19, rup
csrrs x14, fflags, x0
c.mv x19, x17
fence.i
mulhsu x18, x18, x14
c.and x14, x15
addi x19, x20, 1260
fence i, o
fmax.d f14, f16, f18
csrrs x17, fflags, x0
csrrwi x17, dcsr, 0
csrrwi x15, dscratch1, 4
fence.i
c.srli x13, 27
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
li x10, 2415919032
fsw f13, 12(x10)
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
fcvt.s.l f14, x19, rdn
csrrs x17, fflags, x0
c.ebreak
mul x18, x16, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 0
li x2, 2415919051
c.ldsp x19, 0(sp)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x14
divu x14, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2231173787008540361
csrrs x18, cycle, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x14
fence.i
fmin.d f17, f13, f15
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 0(x12)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 305443238 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2726809121 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand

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