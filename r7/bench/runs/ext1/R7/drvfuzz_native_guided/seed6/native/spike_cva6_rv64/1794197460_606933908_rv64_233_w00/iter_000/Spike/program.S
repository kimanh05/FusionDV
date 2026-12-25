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
li x13, 0x37652d6d1fdf0d3d
li x14, 0xa1a10f2235a535ef
li x15, 0x587efb19b88dcb8f
li x16, 0x9bbb6643aa69010b
li x17, 0x36e8ad636f26a534
li x18, 0x17c15f91b9f3bc0c
li x19, 0x3a95c0b44a4c84be
li x20, 0x3b5300ca0fe6dab6
li x8, 0x53a78f7693a64c1a
fmv.d.x f13, x8
li x8, 0x11ab70c1f6652d1d
fmv.d.x f14, x8
li x8, 0x8465b19928aec69d
fmv.d.x f15, x8
li x8, 0x60b6c7a3726ca627
fmv.d.x f16, x8
li x8, 0xb7f7f0cf02db1513
fmv.d.x f17, x8
li x8, 0xa4409b878c20e386
fmv.d.x f18, x8
li x8, 0xfaedf83c2d617937
fmv.d.x f19, x8
li x8, 0x973107380f709b3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x85cea75ed8639e76
sd x10, 0(x9)
li x10, 0xbfcc138097e28638
sd x10, 8(x9)
li x10, 0xb373e9ead85dbbc5
sd x10, 16(x9)
li x10, 0xf409224959efaa6b
sd x10, 24(x9)
li x10, 0x36693429ac159b59
sd x10, 32(x9)
li x10, 0xdbaf2e9a4446fb94
sd x10, 40(x9)
li x10, 0x4eccd72c6a3499e9
sd x10, 48(x9)
li x10, 0xa7cae32fff993cb7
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
mulhu x20, x17, x20
fsub.s f17, f16, f18, dyn
csrrs x17, fflags, x0
li x12, 2415919035
fsw f19, 5(x12)
csrrs x19, fflags, x0
divu x14, x17, x14
c.ebreak
fleq.s x20, f14, f15
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -24
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x14, fflags, x0
fcvt.lu.d x15, f15, rtz
csrrs x14, fflags, x0
fmsub.s f13, f14, f20, f17, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f17, f16, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
mulh x16, x17, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fle.s x20, f18, f19
csrrs x19, fflags, x0
fence.i
fcvtmod.w.d x20, f14, rtz
csrrs x17, fflags, x0
fltq.d x18, f18, f15
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8778242205223606129 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6036054364432056273 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 7(x11)
fmin.d f15, f18, f13
csrrs x18, fflags, x0
li x11, 2415919042
lhu x19, 5(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775782
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, mcause, x16
or x19, x14, x19
fmv.d.x f18, x19
csrrs x16, fflags, x0
li x18, 38
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x19, fcsr, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x18, x13, x18
c.sub x13, x15
mulhu x14, x18, x17
csrrwi x19, dscratch1, 27
li x15, 53
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x15
fcvt.d.w f18, x14
csrrs x13, fflags, x0
csrrwi x13, frm, 6
fcvt.lu.d x19, f13, dyn
csrrs x13, fflags, x0
fsgnj.d f18, f15, f20
csrrs x19, fflags, x0
fence.i
fnmadd.s f15, f19, f19, f19, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f14, x17, dyn
csrrs x15, fflags, x0
li x12, 2415919072
lb x15, 13(x12)
fence.i
li x9, 2415919067
lh x20, 1(x9)
fcvt.d.lu f13, x20, rtz
csrrs x14, fflags, x0
fclass.s x13, f15
csrrs x14, fflags, x0
fcvt.l.s x14, f19, rmm
csrrs x14, fflags, x0
flt.s x18, f16, f13
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fence.i
mulw x19, x13, x20
c.addiw x17, -6
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
c.addi x15, 28
fmv.x.d x18, f17
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x14
srli x16, x19, 49
fcvt.d.s f19, f17
csrrs x19, fflags, x0
li x13, 74
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, fcsr, x13
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x13
froundnx.d f18, f20, rmm
csrrs x19, fflags, x0
fence.i
froundnx.s f18, f20, rup
csrrs x14, fflags, x0
fence.i
fmadd.s f18, f17, f19, f16, rne
csrrs x20, fflags, x0
c.ebreak
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x13
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
remw x16, x19, x14
fsgnj.d f16, f19, f19
csrrs x14, fflags, x0
mulhsu x14, x13, x14
froundnx.s f17, f13, dyn
csrrs x20, fflags, x0
fcvt.w.s x18, f16, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x17, f14, f20
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x18, x19, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
and x16, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f20, rtz # Post data-sensitive cleanup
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