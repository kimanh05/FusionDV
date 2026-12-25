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
li x13, 0xb7c446e5debf4b7
li x14, 0xffcf02709562519d
li x15, 0xa21d488de32f851a
li x16, 0x4c70eb4bab8edbc2
li x17, 0x8eaa85683781a26
li x18, 0x159fc5eca2caa4e3
li x19, 0x910e0429d3d4acda
li x20, 0x9b33184f1a4d234b
li x8, 0xd0969a23fab3c30e
fmv.d.x f13, x8
li x8, 0x85af9ba613da4d84
fmv.d.x f14, x8
li x8, 0x9a9f63e9f0fe84c3
fmv.d.x f15, x8
li x8, 0x381bbb33d5ff274
fmv.d.x f16, x8
li x8, 0x39a7316c48f9512b
fmv.d.x f17, x8
li x8, 0x3a284e6b8030901c
fmv.d.x f18, x8
li x8, 0x844bf36a8823e7d
fmv.d.x f19, x8
li x8, 0xfc8178f89c9cb343
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x112f0dce062145c
sd x10, 0(x9)
li x10, 0x52fd2732e3f3d72b
sd x10, 8(x9)
li x10, 0x6e84b6365f941bfb
sd x10, 16(x9)
li x10, 0xe791d942877289c0
sd x10, 24(x9)
li x10, 0xbad4b61243ee6113
sd x10, 32(x9)
li x10, 0x687ed74446f288fe
sd x10, 40(x9)
li x10, 0x37069d7d11658bdf
sd x10, 48(x9)
li x10, 0x94bf231249e76b14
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 25
fltq.s x19, f14, f14
csrrs x13, fflags, x0
fence.i
c.and x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x19
divw x14, x14, x15
divuw x13, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1855449356 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4242829079 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence orw, iow
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x17, f19, rtz
csrrs x15, fflags, x0
li x9, 2415919049
c.lw x13, 4(x9)
flt.s x13, f16, f14
csrrs x17, fflags, x0
li x12, 2415919054
lb x20, 12(x12)
sll x19, x13, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
c.lui x18, 0xffff8
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
fmin.d f20, f16, f18
csrrs x13, fflags, x0
li x8, 2415919059
lh x16, 1(x8)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
mulh x17, x14, x17
fcvt.d.l f19, x18, rtz
csrrs x16, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fmsub.d f17, f20, f15, f18, rdn
csrrs x17, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x19, -1504
fli.s f19, 0.3125
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 17
addw x17, x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rup
csrrs x17, fflags, x0
fmax.s f13, f13, f13
csrrs x17, fflags, x0
fence.i
fcvt.s.d f13, f19, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x19, fflags, x0
fli.s f20, 16.0
csrrs x13, fflags, x0
c.and x14, x13
fsgnjx.s f15, f17, f13
csrrs x20, fflags, x0
fmul.d f18, f19, f13, dyn
csrrs x15, fflags, x0
lui x13, 229376
feq.d x18, f13, f17
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.s.wu f14, x13, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x15, x17
c.and x14, x14
c.and x15, x13
c.srli x15, 45
fsub.s f17, f17, f14, rdn
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
mulw x15, x14, x17
fnmsub.d f13, f20, f13, f18, rup
csrrs x15, fflags, x0
c.or x15, x14
c.nop
mulhsu x17, x13, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f18, x17, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x17, -546
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x17, x16, x20
fmadd.s f19, f13, f17, f16, rup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x9)
fsub.s f14, f17, f13, rmm
csrrs x17, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
sub x15, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x17, x19, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
fcvt.d.w f14, x17
csrrs x14, fflags, x0
mulh x19, x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5749870092365639446 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1549207333718306391 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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