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
li x13, 0x60b3029fe441f4a3
li x14, 0xc956833a6d23f44f
li x15, 0xe251b644e54e3f60
li x16, 0x56b60c76d5500403
li x17, 0xc575f3cadca26af3
li x18, 0x81cb7a67120017eb
li x19, 0xb261ac0e13d50a76
li x20, 0xb2ff989abb49c2f3
li x8, 0xa63c7e52ac8b37e9
fmv.d.x f13, x8
li x8, 0x9f706b1412ea54c8
fmv.d.x f14, x8
li x8, 0xa3905b5b7aab900b
fmv.d.x f15, x8
li x8, 0xa6f2bc96e522ab01
fmv.d.x f16, x8
li x8, 0xcb9b2d18dbd53846
fmv.d.x f17, x8
li x8, 0x99543a157621c66c
fmv.d.x f18, x8
li x8, 0x31866cba7bc58c01
fmv.d.x f19, x8
li x8, 0xe525f7ae53e3fd65
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x65690f3e4ae264fc
sd x10, 0(x9)
li x10, 0xb7aea11562e399a9
sd x10, 8(x9)
li x10, 0x25c8aa39f7947d1
sd x10, 16(x9)
li x10, 0xc674134c2a20a8cf
sd x10, 24(x9)
li x10, 0x6afc52457667a93b
sd x10, 32(x9)
li x10, 0x9c27b1a9d9340d45
sd x10, 40(x9)
li x10, 0x78aad7d7545e8aaa
sd x10, 48(x9)
li x10, 0x7e3c7239c83fa3c6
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
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rdn
csrrs x18, fflags, x0
fcvt.s.wu f19, x14, rne
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fsub.d f15, f19, f13, rmm
csrrs x18, fflags, x0
fsqrt.d f19, f17, rdn
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x16, -423
fence orw, or
fence.i
fsgnjn.d f16, f14, f16
csrrs x15, fflags, x0
fclass.d x16, f14
csrrs x14, fflags, x0
li x2, 2415919055
c.sdsp x20, 0(sp)
c.lui x13, 0xffffa
li x9, 2415919041
fsd f18, 10(x9)
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.li x15, -24
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x17
li x9, 2415919040
lw x17, 10(x9)
c.ebreak
fleq.s x13, f13, f19
csrrs x20, fflags, x0
xor x15, x19, x19
li x12, 2415919055
lwu x16, 0(x12)
fmsub.d f16, f17, f17, f20, dyn
csrrs x20, fflags, x0
fnmsub.s f16, f15, f20, f14, rmm
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x20, x19
fsgnjx.s f19, f16, f17
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x15
fmaxm.d f18, f19, f19
csrrs x20, fflags, x0
fcvt.s.w f18, x20, dyn
csrrs x15, fflags, x0
fli.d f14, 1.0
csrrs x18, fflags, x0
fsgnjn.d f19, f19, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f15, f20, f19
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
fence orw, irw
and x14, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, rtz
csrrs x17, fflags, x0
fence.i
fmadd.s f18, f20, f20, f17, dyn
csrrs x20, fflags, x0
lui x13, 720896
fmv.x.d x15, f16
csrrs x14, fflags, x0
fnmadd.s f14, f19, f15, f15, rup
csrrs x19, fflags, x0
li x13, 29
csrrc x14, fflags, x13
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x18
li x10, 2415919043
lw x16, 11(x10)
li x12, 2415919061
lbu x16, 12(x12)
froundnx.d f17, f13, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x15
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x15
fsgnjx.s f18, f19, f18
csrrs x14, fflags, x0
fence.i
csrrwi x14, dscratch1, 11
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x17, x16
fence io, ior
slti x14, x16, -1642
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 28
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
c.nop
li x12, 2415919040
lw x18, 5(x12)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x18
fsgnj.s f14, f13, f13
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 418745533 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 881920716 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919059
c.sd x15, 0(x12)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
fcvt.w.s x17, f16, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -55009982759372853 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4187343662420915420 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x17
fence.i
li x11, 2415919051
sw x14, 11(x11)
feq.s x15, f18, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f17, f17, f18
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x15, mcause, 27
fcvt.s.l f15, x16, rup
csrrs x20, fflags, x0
c.srai x14, 39
fmin.s f15, f16, f19
csrrs x19, fflags, x0
fence.i
fence.i
fminm.d f14, f13, f15
csrrs x18, fflags, x0
divu x18, x19, x15
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x15, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
fmul.s f16, f17, f17, rtz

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