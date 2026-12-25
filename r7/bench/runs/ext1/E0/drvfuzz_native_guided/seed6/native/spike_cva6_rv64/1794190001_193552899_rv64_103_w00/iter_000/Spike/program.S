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
li x13, 0xd2aad94f7e694709
li x14, 0xfec9d462107bae4e
li x15, 0x1880d0879386f125
li x16, 0xf176f1ea153215c1
li x17, 0xfd0ee3de4e476626
li x18, 0xed568cfe342dca83
li x19, 0xd96dadea3c03aea5
li x20, 0xeb38376683ed037f
li x8, 0xd39e7f002a3a71dd
fmv.d.x f13, x8
li x8, 0x9923748a63cd4a0c
fmv.d.x f14, x8
li x8, 0x97861c50d8f1a012
fmv.d.x f15, x8
li x8, 0x9d9fe6a36a22739d
fmv.d.x f16, x8
li x8, 0xad540dc38bd49d95
fmv.d.x f17, x8
li x8, 0xfacfafdcda058eae
fmv.d.x f18, x8
li x8, 0x7581afdf6c317310
fmv.d.x f19, x8
li x8, 0x10c7af7febfe9a15
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2216b6da4e70a196
sd x10, 0(x9)
li x10, 0xcb901e51b1b446b0
sd x10, 8(x9)
li x10, 0xb965614473dd988f
sd x10, 16(x9)
li x10, 0x919acd8391c81356
sd x10, 24(x9)
li x10, 0xd86d79dc355f9e5a
sd x10, 32(x9)
li x10, 0x877b17fab6233b38
sd x10, 40(x9)
li x10, 0xb47e92d5a8fb3cb4
sd x10, 48(x9)
li x10, 0x77d255fbf492c068
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x18, -2529997470975985889
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, time, x18
c.lui x15, 0xffff2
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 4(x9)
fence.tso
li x10, 2415919067
fld f13, 13(x10)
csrrs x18, fflags, x0
fence.i
li x13, -5115314709321596918
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, 23
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x20
fcvt.s.w f19, x13, rdn
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x17
li x18, 7789977375466858584
csrrs x16, dpc, x18
mul x18, x13, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x17, 1080
fcvt.w.d x19, f20, rne
csrrs x14, fflags, x0
fence.i
fleq.s x16, f15, f19
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 12(x8)
csrrs x13, fflags, x0
fleq.d x16, f18, f18
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rdn
csrrs x20, fflags, x0
fsgnj.d f19, f15, f14
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x16
fdiv.d f16, f18, f20, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.d f20, f15, rne
csrrs x20, fflags, x0
fmul.s f15, f14, f17, rdn
csrrs x17, fflags, x0
fence.i
fsgnjn.d f20, f17, f15
csrrs x17, fflags, x0
c.lui x15, 0xfffe1
fcvt.s.lu f18, x18, rne
csrrs x13, fflags, x0
fminm.d f15, f17, f17
csrrs x15, fflags, x0
slliw x16, x16, 25
fadd.s f15, f13, f13, rtz
csrrs x15, fflags, x0
divuw x14, x19, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x17
fsgnj.s f17, f19, f16
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
rem x15, x17, x19
fleq.d x13, f17, f14
csrrs x19, fflags, x0
fcvt.lu.s x15, f20, rdn
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, dyn
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x17
fadd.d f20, f19, f15, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x17
fmadd.s f13, f19, f18, f18, rne
csrrs x20, fflags, x0
fence.i
li x11, 2415919044
sw x15, 16(x11)
flt.d x18, f13, f14
csrrs x18, fflags, x0
c.li x17, 30
c.addi x16, -13
li x9, 2415919059
c.lw x15, 16(x9)
fence.i
fence i, ow
fence.i
fround.s f15, f14, rup
csrrs x18, fflags, x0
c.srai x14, 21
li x17, 3
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, mcause, x17
csrrwi x13, mtval, 9
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x20, fflags, x0
li x10, 2415919045
sw x14, 12(x10)
fence.i
fcvt.wu.s x17, f19, dyn
csrrs x16, fflags, x0
fsub.s f14, f20, f18, dyn
csrrs x18, fflags, x0
fmax.d f18, f16, f16
csrrs x14, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 1
fence.i
sraiw x14, x18, 24
li x2, 2415919052
c.ldsp x15, 16(sp)
li x10, 2415919047
lh x18, 13(x10)
li x2, 2415919069
c.sdsp x14, 8(sp)
fli.s f18, -1.0
csrrs x19, fflags, x0
div x17, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x16, x19, x20
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x18
remuw x16, x16, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x13, x14, -560
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fleq.s x15, f19, f17
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
and x16, x18, x18
fmin.s f13, f18, f16
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup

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