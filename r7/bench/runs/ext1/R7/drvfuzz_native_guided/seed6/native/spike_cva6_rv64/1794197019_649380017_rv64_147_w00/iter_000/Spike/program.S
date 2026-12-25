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
li x13, 0x6e64783e4e50a857
li x14, 0xe3ddffaaa61a4797
li x15, 0x35ecbf64a9048786
li x16, 0x21b045993a23c7fe
li x17, 0x6f2720c9ea7f3476
li x18, 0xdb0156711386f6c8
li x19, 0x9ea787cb9fe07ba3
li x20, 0xa4a9f8dcc32b2fa7
li x8, 0x6d2e7ce80ea661d7
fmv.d.x f13, x8
li x8, 0x3e40938163429880
fmv.d.x f14, x8
li x8, 0xeb6aad984acfcf6d
fmv.d.x f15, x8
li x8, 0xa535fad031b29be5
fmv.d.x f16, x8
li x8, 0xe1932af93d936dcc
fmv.d.x f17, x8
li x8, 0x7d797b0eafd5db16
fmv.d.x f18, x8
li x8, 0xafdce6d2c7bce4a8
fmv.d.x f19, x8
li x8, 0x6b184c9fd67069e7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d85448f4919eddc
sd x10, 0(x9)
li x10, 0x6f7dad69e8684db5
sd x10, 8(x9)
li x10, 0x8b600f542bce78d9
sd x10, 16(x9)
li x10, 0xb92903c0eece469e
sd x10, 24(x9)
li x10, 0xd45b9873db65c5bd
sd x10, 32(x9)
li x10, 0x62867f92ca0dc1ec
sd x10, 40(x9)
li x10, 0x9963016d1c967b05
sd x10, 48(x9)
li x10, 0xc398a00fc6d767b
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
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x20, 7000998563826429514
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x14, f20, f18
csrrs x14, fflags, x0
c.srai x15, 6
fsub.d f15, f13, f16, dyn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
slti x14, x14, -1938
fence.i
li x11, 2415919042
ld x15, 1(x11)
fli.d f15, 0x1.0p-16
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 540
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
fdiv.s f14, f19, f16, rup
csrrs x15, fflags, x0
li x11, 2415919039
sh x20, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919035
fld f13, 14(x8)
csrrs x13, fflags, x0
fsqrt.s f16, f17, dyn
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -7411263042616721227
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, time, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
fence.i
fmv.d.x f15, x19
csrrs x17, fflags, x0
fminm.s f13, f19, f13
csrrs x14, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.nop
fcvt.s.lu f13, x15, dyn
csrrs x19, fflags, x0
div x14, x18, x20
c.lui x16, 0xfffff
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x19
fsgnj.s f18, f15, f14
csrrs x14, fflags, x0
mulhu x14, x20, x17
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 1(x12)
fltq.s x14, f17, f17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x14, f13, rup
csrrs x17, fflags, x0
c.slli x15, 25
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x17
fsgnjx.s f15, f19, f20
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2370082699 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1613585843 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x13, f13, rdn
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x11)
fnmsub.d f19, f19, f19, f13, rne
csrrs x20, fflags, x0
fence.i
li x12, 2415919042
fsd f15, 15(x12)
csrrs x20, fflags, x0
addw x17, x16, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
mulhu x18, x19, x19
fence.i
fence rw, rw
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.addi16sp sp, 16
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x20
mulw x16, x19, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fminm.s f19, f17, f19
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919071
sh x15, 0(x9)
mulhsu x15, x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
fcvt.s.l f16, x18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x15, x15, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f20, x19, dyn
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x13, x15, 32
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x18
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x20
srlw x17, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x13, 25
li x20, 5972082033335598086
csrrs x20, time, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x16
li x9, 2415919051
sw x19, 11(x9)
fsgnjx.d f17, f20, f13
csrrs x17, fflags, x0
lui x20, 929792
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x15
csrrwi x13, dscratch0, 9
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access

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