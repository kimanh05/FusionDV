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
li x13, 0x3f7c073b695e0b64
li x14, 0x1b107fa105e5b156
li x15, 0x9c3bff2c71319544
li x16, 0x330dba68634afcde
li x17, 0x38edf791f39e2300
li x18, 0x21eefabbd40e42f3
li x19, 0x82a99927359b6f5e
li x20, 0x7520f5a8507db75
li x8, 0xaa944a1c2e773a4d
fmv.d.x f13, x8
li x8, 0x2fb7a5a3412c865a
fmv.d.x f14, x8
li x8, 0x17bae88a6dc1752e
fmv.d.x f15, x8
li x8, 0xc2f2492af098b2c6
fmv.d.x f16, x8
li x8, 0x70465ea40561174f
fmv.d.x f17, x8
li x8, 0x2c033d8f4fbed054
fmv.d.x f18, x8
li x8, 0x6afc40bfca32eaa
fmv.d.x f19, x8
li x8, 0x8fe77db53448a320
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc80414032cdd5d0b
sd x10, 0(x9)
li x10, 0x766aa88b97c2269d
sd x10, 8(x9)
li x10, 0xe4f89f274746ff68
sd x10, 16(x9)
li x10, 0xb4ab3b31bc6eb236
sd x10, 24(x9)
li x10, 0x8f95a51137f158d4
sd x10, 32(x9)
li x10, 0xe6baf5cacfd6d592
sd x10, 40(x9)
li x10, 0x41765c8b0405d837
sd x10, 48(x9)
li x10, 0x5691090bff5415b8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 4(x11)
remu x19, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919054
c.ld x14, 16(x8)
csrrsi x18, dcsr, 28
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x17
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x16, 38
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, rne
csrrs x14, fflags, x0
fltq.d x18, f17, f19
csrrs x18, fflags, x0
fence.i
fsub.s f19, f15, f16, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x14, f16, f15
csrrs x18, fflags, x0
sub x18, x14, x17
c.li x19, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rmm
csrrs x14, fflags, x0
fround.s f13, f19, rmm
csrrs x17, fflags, x0
c.slli x14, 39
li x12, 2415919055
ld x19, 3(x12)
c.srai x14, 5
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x17, -2015
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 16(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x15, f15, f13
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence io, orw
divu x15, x16, x16
fdiv.d f14, f13, f16, rup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x17, x17, -1197
fcvt.d.wu f14, x17
csrrs x15, fflags, x0
fence.i
srl x17, x15, x19
fmadd.s f15, f16, f18, f17, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x19
remuw x19, x19, x17
li x14, -8077148692931418418
csrrc x20, mtval2, x14
subw x17, x19, x16
fnmadd.s f14, f13, f16, f19, dyn
csrrs x15, fflags, x0
addiw x20, x16, 1771
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fence.i
c.addiw x20, -31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3345966786 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1272154962 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x14
li x2, 2415919049
c.lwsp x16, 8(sp)
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 59
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f20, f13, f18, f16, rup
csrrs x16, fflags, x0
li x2, 2415919066
c.sdsp x16, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x20, 692224
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x18, x15, x17
li x10, 2415919055
c.sw x14, 12(x10)
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x16
fsgnj.d f16, f13, f13
csrrs x14, fflags, x0
froundnx.d f18, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x13, x15
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x18
c.add x13, x15
fmax.s f16, f17, f14
csrrs x13, fflags, x0
li x9, 2415919048
c.lw x13, 8(x9)
li x14, -3130018326733833363
csrrw x15, mtval2, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x18, x20
fmv.w.x f18, x18
csrrs x15, fflags, x0
feq.s x19, f16, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f13, f20, f16, rdn
csrrs x17, fflags, x0
fsub.d f20, f16, f14, dyn
csrrs x19, fflags, x0
remuw x13, x14, x20
fence.i
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rne
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x9)
fnmsub.d f16, f13, f15, f13, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 12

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