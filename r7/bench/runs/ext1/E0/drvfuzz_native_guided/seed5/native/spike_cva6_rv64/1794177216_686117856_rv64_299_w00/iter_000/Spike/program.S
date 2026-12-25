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
li x13, 0xca4858dad55c8089
li x14, 0x560ff37614658b0d
li x15, 0x9eea2b2f37498421
li x16, 0xb43386f0f67bca2e
li x17, 0xfb126fb328d64d6a
li x18, 0x3776ff09a5f118a5
li x19, 0xfd9b0b8ced715175
li x20, 0x22711d0493d7fb5a
li x8, 0x2e0ee9c27dc95a70
fmv.d.x f13, x8
li x8, 0xf547a7b1d36b3b5b
fmv.d.x f14, x8
li x8, 0x65f57929dc5b13ed
fmv.d.x f15, x8
li x8, 0xe57fb8101c0e83af
fmv.d.x f16, x8
li x8, 0x672dad19bcb0bd20
fmv.d.x f17, x8
li x8, 0x7ff9bf805b440905
fmv.d.x f18, x8
li x8, 0x5a84a108cfa439ba
fmv.d.x f19, x8
li x8, 0x48b5d884185d60f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa332fa78d90a4260
sd x10, 0(x9)
li x10, 0xf82a8c0eec6cc7b4
sd x10, 8(x9)
li x10, 0x8370d9aa2fb4c063
sd x10, 16(x9)
li x10, 0xed256774b026aaa3
sd x10, 24(x9)
li x10, 0x82d6e87a367a3fad
sd x10, 32(x9)
li x10, 0xe66e0576cb72b972
sd x10, 40(x9)
li x10, 0x69ca17c5f240c907
sd x10, 48(x9)
li x10, 0x4e8dc1aa9f67942a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
fmv.w.x f19, x20
csrrs x15, fflags, x0
mul x15, x16, x17
sltu x13, x16, x18
fleq.s x19, f15, f14
csrrs x16, fflags, x0
feq.d x18, f18, f15
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
fence.i
fsgnj.s f17, f20, f16
csrrs x19, fflags, x0
li x10, 2415919037
c.sw x13, 12(x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmv.x.w x14, f19
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 11(x8)
csrrs x14, fflags, x0
flt.s x19, f20, f20
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x15, x19, x17
li x10, 2415919036
lh x20, 0(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f19, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f20, x16
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
fmaxm.d f16, f18, f13
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x15
mulh x17, x13, x18
fence.i
fence.i
rem x18, x14, x18
fence.tso
li x8, 2415919052
lb x19, 7(x8)
fcvt.s.d f13, f16, rmm
csrrs x13, fflags, x0
c.xor x14, x14
fence.i
c.mv x15, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, rtz
csrrs x15, fflags, x0
fround.s f19, f18, rmm
csrrs x20, fflags, x0
fle.d x17, f16, f14
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x14, fflags, x0
fminm.d f19, f19, f14
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x14, x20, x20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
csrrci x16, dpc, 14
c.addw x13, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x14
sll x19, x14, x20
fleq.d x14, f18, f17
csrrs x17, fflags, x0
flt.s x19, f18, f18
csrrs x14, fflags, x0
remw x13, x15, x17
fnmsub.d f16, f15, f17, f17, dyn
csrrs x17, fflags, x0
c.addiw x15, -14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x16
fnmadd.d f14, f16, f13, f13, dyn
csrrs x19, fflags, x0
sltu x15, x13, x20
c.li x14, -25
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x17
li x17, 1420240763470335661
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch0, x17
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
li x2, 2415919064
c.sdsp x18, 16(sp)
fmsub.s f13, f14, f19, f20, dyn
csrrs x13, fflags, x0
srli x15, x16, 53
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6607320013975608847 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7405998132097173058 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f16, f14, f17, f17, rdn
csrrs x15, fflags, x0
fence.i
fcvtmod.w.d x16, f13, rtz
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 2(x9)
fence.i
fmadd.s f20, f19, f18, f18, rdn
csrrs x19, fflags, x0
remw x17, x16, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x20, fflags, x0
sraw x15, x14, x18
sraiw x14, x16, 11
fence.i
li x2, 2415919067
c.ldsp x16, 16(sp)
fcvt.s.wu f17, x16, dyn
csrrs x18, fflags, x0
froundnx.d f13, f18, rmm
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1218918934 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1902971651 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f15, f18, f13, f14, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x16, f17, f18
csrrs x16, fflags, x0
fmin.d f17, f15, f15
csrrs x14, fflags, x0
li x19, 8496808692131439758
csrrs x19, dscratch0, x19
lui x15, 393216
froundnx.s f13, f20, dyn
csrrs x18, fflags, x0
fadd.s f20, f18, f16, rne
csrrs x14, fflags, x0
mulw x17, x19, x20
fmin.s f14, f15, f16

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