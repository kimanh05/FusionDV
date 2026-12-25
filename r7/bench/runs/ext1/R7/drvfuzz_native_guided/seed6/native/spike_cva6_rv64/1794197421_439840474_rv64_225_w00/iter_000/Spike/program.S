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
li x13, 0x9c5443fc6062d2a
li x14, 0x426807bf6e0da803
li x15, 0x5e37beb03334a6ff
li x16, 0x94e9a6175335d431
li x17, 0x79e30c92b518c184
li x18, 0xb7bfbde273da0e97
li x19, 0xbf5510e4ebdf26df
li x20, 0x3cfb3d88d9f67a0
li x8, 0x79f7ae09e6d53739
fmv.d.x f13, x8
li x8, 0x69a15efe3033e44b
fmv.d.x f14, x8
li x8, 0xaa99358a2855b2fa
fmv.d.x f15, x8
li x8, 0x66ff590473b96573
fmv.d.x f16, x8
li x8, 0x7c2e0940b9ac191a
fmv.d.x f17, x8
li x8, 0x1c10c095e577c934
fmv.d.x f18, x8
li x8, 0xf69b79e428da5270
fmv.d.x f19, x8
li x8, 0x6af853a819d5f30a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x147b145af6b05b93
sd x10, 0(x9)
li x10, 0x347df057e7319f35
sd x10, 8(x9)
li x10, 0x4458723aedada5a2
sd x10, 16(x9)
li x10, 0x6bc1a1af8b243cc5
sd x10, 24(x9)
li x10, 0x97ec4d6f4e397ded
sd x10, 32(x9)
li x10, 0x2047df5da098a462
sd x10, 40(x9)
li x10, 0x6e30056875edd19b
sd x10, 48(x9)
li x10, 0x28374ed0b2dc1c2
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
fmul.d f17, f16, f19, dyn
csrrs x20, fflags, x0
fence.i
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x14
fmaxm.s f18, f16, f18
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9113142867113268292 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1153068358518700125 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x15, x16, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 1
remu x13, x16, x13
fltq.d x20, f19, f16
csrrs x13, fflags, x0
feq.s x13, f16, f16
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3987571743 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1058357877 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.d.x f18, x20
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x13, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, dyn
csrrs x17, fflags, x0
c.add x18, x16
fle.s x14, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x20
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x13
slli x15, x18, 61
fsgnjn.s f17, f14, f14
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x15
div x18, x18, x17
csrrwi x15, mscratch, 22
fsub.d f17, f20, f14, rne
csrrs x18, fflags, x0
fmsub.d f20, f18, f18, f17, rne
csrrs x13, fflags, x0
fminm.d f17, f20, f14
csrrs x14, fflags, x0
fsgnj.d f13, f18, f13
csrrs x18, fflags, x0
fmax.s f15, f20, f14
csrrs x15, fflags, x0
fdiv.d f20, f20, f20, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f15, x15, rdn
csrrs x14, fflags, x0
fsgnjx.d f18, f13, f13
csrrs x15, fflags, x0
fsgnjn.s f15, f13, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 958331349 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2921149482 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 20
mul x15, x13, x18
c.andi x15, -22
fcvt.l.s x19, f15, dyn
csrrs x13, fflags, x0
fence.i
li x15, 2273841382718400305
csrrw x15, dscratch1, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x18
fsgnj.s f14, f13, f13
csrrs x15, fflags, x0
c.subw x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x17
fminm.s f14, f14, f15
csrrs x20, fflags, x0
c.ebreak
fsqrt.d f17, f19, rup
csrrs x15, fflags, x0
c.ebreak
div x18, x20, x20
fsgnjn.d f13, f17, f18
csrrs x13, fflags, x0
li x12, 2415919051
lb x13, 8(x12)
fence.tso
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x16, 50
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmadd.d f14, f20, f20, f17, rne
csrrs x17, fflags, x0
fence.i
fence.i
li x11, 2415919057
sw x18, 2(x11)
fltq.s x17, f14, f19
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x12)
fsqrt.s f14, f17, rup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
csrrci x13, fflags, 26
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 41
li x2, 2415919065
c.sdsp x16, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x14, 1782
c.lui x14, 0xffff3
fence.i
fmax.s f16, f15, f15
csrrs x17, fflags, x0
csrrwi x19, mtval2, 27
li x17, 2147483647 # SDModel boundary_value: integer boundary operand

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