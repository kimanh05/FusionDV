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
li x13, 0xdea68b2002c2f991
li x14, 0x66932b44f10cc904
li x15, 0xd939011f96cef935
li x16, 0xdd19787dcd4907e7
li x17, 0x609b94017b067054
li x18, 0x3f68993d4fa0879a
li x19, 0x350fd37c6db1549c
li x20, 0xa11f3448934441a6
li x8, 0x915d53e3bc26109f
fmv.d.x f13, x8
li x8, 0x61e1199e2603c5a9
fmv.d.x f14, x8
li x8, 0x475682a6b6fa2e44
fmv.d.x f15, x8
li x8, 0xb8ad4de8b13c7e3b
fmv.d.x f16, x8
li x8, 0x8b30577cd3f7ed79
fmv.d.x f17, x8
li x8, 0x403f450916cbd326
fmv.d.x f18, x8
li x8, 0x5415b89903f61406
fmv.d.x f19, x8
li x8, 0x9ee5b324e08c7951
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfcd6e418d74274c
sd x10, 0(x9)
li x10, 0xad0ef8659e2d43e1
sd x10, 8(x9)
li x10, 0xe0934f15db30fd4f
sd x10, 16(x9)
li x10, 0x12473c16d768ebf8
sd x10, 24(x9)
li x10, 0x23fcade1c4b6bb94
sd x10, 32(x9)
li x10, 0x9154e0608deac193
sd x10, 40(x9)
li x10, 0xeb81f14434487a3b
sd x10, 48(x9)
li x10, 0xc8ca7c1958d1ba65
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
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x14, 22
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x18
li x12, 2415919072
lhu x18, 2(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x18, x13
fence.i
csrrwi x13, dscratch1, 26
rem x18, x17, x19
fadd.s f20, f20, f13, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulhsu x13, x16, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x19, 53
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x13
li x15, 2
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x19, frm, x15
c.add x18, x17
li x9, 2415919068
lwu x13, 16(x9)
fclass.d x18, f16
csrrs x15, fflags, x0
fnmsub.d f13, f20, f16, f18, rup
csrrs x15, fflags, x0
slti x18, x19, 1394
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, 2670439891783519666
csrrw x14, instret, x18
subw x15, x15, x18
addw x17, x18, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x13
li x11, 2415919042
fld f18, 3(x11)
csrrs x20, fflags, x0
fsgnjx.s f13, f13, f15
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x16
slliw x13, x20, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f18, f19, f18
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x16, f18, f14
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x14
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x16
li x12, 2415919065
lbu x16, 5(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f20, f15, f18
csrrs x14, fflags, x0
fcvt.s.l f20, x17, dyn
csrrs x18, fflags, x0
c.ebreak
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
fcvt.d.s f20, f19
csrrs x19, fflags, x0
fence.i
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x9)
add x20, x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f13, f15, f14
csrrs x18, fflags, x0
flt.s x14, f20, f13
csrrs x16, fflags, x0
c.mv x17, x19
fence.i
c.xor x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 2
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 12(x9)
fli.s f20, 0.875
csrrs x15, fflags, x0
fadd.d f13, f15, f15, dyn
csrrs x15, fflags, x0
fcvt.s.w f14, x18, rne
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x13
fence.i
li x2, 2415919034
c.lwsp x14, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
c.addw x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3610659778784939990 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2598132991852180260 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f20, x13
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x17, x15, -789
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x11)
fence.i
csrrwi x14, mscratch, 4
fsgnjn.s f19, f20, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x14, 8
li x11, 2415919064
lbu x13, 14(x11)
fli.s f20, 0.375
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -826000904259777806
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch1, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 32
fmadd.d f15, f13, f20, f14, rdn
csrrs x14, fflags, x0
divuw x19, x16, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f15, f17, rup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f19, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x15
fli.d f18, 0.75
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x16
li x12, 2415919061
sw x13, 16(x12)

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