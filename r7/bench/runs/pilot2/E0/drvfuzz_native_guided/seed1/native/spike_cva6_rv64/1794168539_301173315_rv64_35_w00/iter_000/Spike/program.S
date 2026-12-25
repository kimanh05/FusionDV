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
li x13, 0xbe5ac0b80e32dbad
li x14, 0x442fe576a101842c
li x15, 0x121d57c57d38f75
li x16, 0x284869416747055a
li x17, 0xc4ff20bddfda0104
li x18, 0xe76eb0e2479756f2
li x19, 0x8a0f490e2a414e57
li x20, 0xff0cac74b4134941
li x8, 0x944a5bea3bb157a7
fmv.d.x f13, x8
li x8, 0xfcf04fc24edd61f3
fmv.d.x f14, x8
li x8, 0x7bd00167cab5b51
fmv.d.x f15, x8
li x8, 0x433fd652d2d7524a
fmv.d.x f16, x8
li x8, 0xecad46a7ca39b90a
fmv.d.x f17, x8
li x8, 0xf8eba89dcc195493
fmv.d.x f18, x8
li x8, 0x78bcbddc28508374
fmv.d.x f19, x8
li x8, 0xdd49286937f58a48
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x66f94c4dbbe52e71
sd x10, 0(x9)
li x10, 0x1c76109119f90eb
sd x10, 8(x9)
li x10, 0xa3845bddc5b3099b
sd x10, 16(x9)
li x10, 0xf731c1a5b63a51ee
sd x10, 24(x9)
li x10, 0x47072d1f399ab97d
sd x10, 32(x9)
li x10, 0xf6895f5abcab9caa
sd x10, 40(x9)
li x10, 0x2981d8f52fe0508a
sd x10, 48(x9)
li x10, 0x745219dfdf5d2bea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x13, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x15, mtval2, 28
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x15
froundnx.s f13, f15, rtz
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x15, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6898943196059736338 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
fence.i
fnmsub.s f18, f14, f18, f13, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.lui x20, 0xfffe5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x16, 4
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fle.s x13, f20, f20
csrrs x13, fflags, x0
li x15, 1124701332
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x15, dcsr, x15
li x2, 2415919062
c.sdsp x15, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x19, f18, f20
csrrs x17, fflags, x0
froundnx.s f18, f13, rdn
csrrs x20, fflags, x0
flt.d x20, f16, f16
csrrs x17, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
fmsub.d f15, f14, f18, f18, rup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x18, 112687616834832078
csrrw x13, mtval, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmaxm.s f13, f17, f14
csrrs x20, fflags, x0
fmv.d.x f14, x18
csrrs x15, fflags, x0
add x18, x13, x18
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x16
li x18, 1141014800
csrrc x15, dcsr, x18
sltiu x18, x15, 623
fmsub.s f17, f19, f19, f17, rmm
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x16
flt.s x17, f13, f20
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
sraw x17, x20, x20
fmv.d.x f14, x15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x18, f18, f16
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x15
and x20, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f17, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 20
fence.i
remu x17, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f15, f14, f16
csrrs x14, fflags, x0
fltq.s x20, f19, f13
csrrs x14, fflags, x0
csrrsi x13, mtval2, 24
li x10, 2415919070
c.sw x15, 16(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, 326
li x2, 2415919036
c.swsp x15, 12(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmsub.d f13, f15, f20, f15, dyn
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x14
fsgnj.d f17, f18, f13
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x12, 2415919037
c.sw x13, 4(x12)
fence.i
fcvt.s.d f19, f20, dyn
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x17
li x16, -6877863246089182049
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval2, x16
divu x13, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919042
fsd f19, 1(x8)
csrrs x15, fflags, x0
mulw x17, x15, x13
sraiw x19, x17, 18
fence.i
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
c.add x15, x15
fli.d f13, 1.25
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand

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