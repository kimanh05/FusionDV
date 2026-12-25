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
li x13, 0x67ddf8e601452454
li x14, 0x563be4d935571648
li x15, 0x6f362fbda4b042ee
li x16, 0x35525905d6d9f2bd
li x17, 0x7c0e94f0dafb370e
li x18, 0xc2601fb683580d91
li x19, 0x84d24e053c2b9c00
li x20, 0x7999a400ed5fcec7
li x8, 0x191d323b7f1883d8
fmv.d.x f13, x8
li x8, 0xd68d6a8871a25fbc
fmv.d.x f14, x8
li x8, 0xa2d093042280c47
fmv.d.x f15, x8
li x8, 0x26839c0448657c06
fmv.d.x f16, x8
li x8, 0x15bee1994723c72a
fmv.d.x f17, x8
li x8, 0xb77f597237916ea6
fmv.d.x f18, x8
li x8, 0xc6150f21deb4819c
fmv.d.x f19, x8
li x8, 0x2540935746b715c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a016d937a8ef415
sd x10, 0(x9)
li x10, 0x462bd271d7f6b5cc
sd x10, 8(x9)
li x10, 0x193503b4948d89ad
sd x10, 16(x9)
li x10, 0xa0fdefcb8a7e1c03
sd x10, 24(x9)
li x10, 0x751ad94798f2ff85
sd x10, 32(x9)
li x10, 0xad1bf6459a910198
sd x10, 40(x9)
li x10, 0x8e5e9ee3dc7becd0
sd x10, 48(x9)
li x10, 0x5ef8be37b6b828bf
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
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x19
froundnx.s f15, f14, dyn
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fadd.s f17, f20, f14, rdn
csrrs x13, fflags, x0
li x16, 3938298854914620635
csrrs x13, cycle, x16
csrrwi x20, dscratch0, 17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
subw x16, x17, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x19
fcvt.l.d x14, f16, rdn
csrrs x13, fflags, x0
c.and x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
and x18, x16, x17
c.ebreak
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 5(x10)
c.slli x17, 4
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x16, x16
li x2, 2415919072
c.swsp x17, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rne
csrrs x19, fflags, x0
c.li x19, 5
div x17, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x15, f20, f18
csrrs x17, fflags, x0
c.lui x20, 0xffffa
flt.s x16, f13, f13
csrrs x17, fflags, x0
fcvt.d.wu f19, x18
csrrs x17, fflags, x0
fmadd.s f20, f19, f15, f15, rne
csrrs x18, fflags, x0
mulh x13, x19, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x14, x14, x17
srli x13, x18, 60
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -21
fsgnj.d f18, f19, f17
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmin.s f19, f18, f13
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 7
fsub.d f13, f14, f20, dyn
csrrs x17, fflags, x0
fence.i
li x11, 2415919040
lbu x17, 15(x11)
fsub.s f16, f15, f16, dyn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 5(x12)
csrrs x18, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rmm
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, -2
fcvt.wu.s x14, f15, dyn
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x14, 702
fence.i
c.lui x14, 0xfffe2
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x15, -1569
divuw x14, x18, x20
fdiv.s f20, f18, f13, rne
csrrs x20, fflags, x0
fence.i
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x17, x15, x15
divu x13, x14, x17
mulhu x20, x19, x14
andi x17, x18, 127
fence.i
fcvt.wu.s x14, f14, rne
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x15, x14, x13
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f16, f14
csrrs x19, fflags, x0
csrrwi x14, dcsr, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x17, x17, x17
fround.s f14, f13, rmm
csrrs x19, fflags, x0
li x12, 2415919042
fsw f15, 7(x12)
csrrs x15, fflags, x0
li x2, 2415919070
c.lwsp x19, 8(sp)
divuw x16, x15, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f16, x15, rdn
csrrs x20, fflags, x0
fadd.s f13, f17, f19, rne
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x14
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x14, -312
fence.i
fmul.d f18, f20, f14, dyn
csrrs x20, fflags, x0
remuw x14, x14, x19
fround.s f18, f14, dyn
csrrs x18, fflags, x0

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