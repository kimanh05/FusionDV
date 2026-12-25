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
li x13, 0x804eb8cd2725ef1a
li x14, 0x29b30afb1ec478b7
li x15, 0xf8241ae106bb8152
li x16, 0xcb18526e524166ea
li x17, 0x7b9077b1d632be54
li x18, 0xce3e31d6e1e8b46a
li x19, 0x48516d34133c6d6d
li x20, 0x92f8f097eeb0ee5a
li x8, 0x6aae31dd2f51979b
fmv.d.x f13, x8
li x8, 0x6295f2da97ce7c39
fmv.d.x f14, x8
li x8, 0x27ad16cd8f5a146c
fmv.d.x f15, x8
li x8, 0xdfb21d3d05c64487
fmv.d.x f16, x8
li x8, 0x94dc896c7039c3fa
fmv.d.x f17, x8
li x8, 0xd4d28a7991b83f78
fmv.d.x f18, x8
li x8, 0xd1f8075bbc26fceb
fmv.d.x f19, x8
li x8, 0x2855a85864d6e87f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe087bb8eaa241d24
sd x10, 0(x9)
li x10, 0x94a3abeb7e53bd97
sd x10, 8(x9)
li x10, 0x34ef53768db951af
sd x10, 16(x9)
li x10, 0xcf8c1b48edc026de
sd x10, 24(x9)
li x10, 0x6ddea589ddeab914
sd x10, 32(x9)
li x10, 0xa5cc455ad6743e70
sd x10, 40(x9)
li x10, 0xb6eb10708ad6b5e6
sd x10, 48(x9)
li x10, 0xca851a82c8a67ca6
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f13, f19, f20, dyn
csrrs x17, fflags, x0
fence iw, io
li x2, 2415919035
c.sdsp x16, 16(sp)
c.nop
mulw x13, x14, x13
srlw x13, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x20, 28
fsub.d f14, f16, f14, dyn
csrrs x18, fflags, x0
mulhsu x17, x14, x16
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x16
fcvt.s.w f15, x17, rne
csrrs x16, fflags, x0
fence.i
sltu x14, x19, x20
divu x13, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f19, f14, f13
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fle.s x15, f17, f17
csrrs x20, fflags, x0
fcvt.w.d x13, f18, dyn
csrrs x17, fflags, x0
fli.d f19, 8.0
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
c.andi x13, 5
fmaxm.s f17, f14, f13
csrrs x14, fflags, x0
fmadd.s f20, f15, f20, f18, rup
csrrs x20, fflags, x0
fence.tso
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x14
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3829277085288248995 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7479422812369450371 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 1040384
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f13, f18, dyn
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x12)
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x9, 2415919037
sb x16, 13(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 23
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rmm
csrrs x18, fflags, x0
remu x18, x17, x14
fltq.s x13, f17, f20
csrrs x19, fflags, x0
remuw x16, x16, x18
fmul.s f14, f19, f18, rup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.d f14, f13, f19, rup
csrrs x19, fflags, x0
fcvt.wu.d x16, f18, dyn
csrrs x20, fflags, x0
fence.i
flt.d x17, f14, f18
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f13, f19, f14
csrrs x19, fflags, x0
c.andi x13, 15
li x20, -6562847992247441032
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x20
and x15, x14, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rne
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 7(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 13
divu x19, x14, x15
fence.i
fadd.s f14, f18, f15, rne
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
fmax.s f16, f13, f18
csrrs x19, fflags, x0
li x10, 2415919071
sh x15, 14(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
and x13, x15, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
fcvt.d.lu f18, x19, rtz
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x19, 771
li x14, -4527751411702921660
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, dpc, x14
li x2, 2415919039
c.lwsp x16, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x16, 51
c.addi16sp sp, 16
li x12, 2415919032
fsd f16, 14(x12)
csrrs x13, fflags, x0
sll x17, x15, x20
mulw x16, x13, x16
fence.i
fence.i
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 5(x12)
remuw x19, x18, x18
fli.d f14, 0.875
csrrs x19, fflags, x0
fcvt.s.d f18, f16, rmm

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