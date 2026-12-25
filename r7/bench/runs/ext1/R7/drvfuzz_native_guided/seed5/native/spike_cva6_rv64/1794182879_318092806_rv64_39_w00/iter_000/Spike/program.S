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
li x13, 0x318b7287a300fbaf
li x14, 0x6c4d629b1e4cb06a
li x15, 0x59e2283325d96987
li x16, 0xabe720db9ad9d08a
li x17, 0x94266934fa8f6397
li x18, 0xd3e810ea7ed31faf
li x19, 0xdbe1d4e01fb02bb5
li x20, 0xce6d922de60a0f56
li x8, 0x6f8802a688c7a78
fmv.d.x f13, x8
li x8, 0x6ee29934371b4d22
fmv.d.x f14, x8
li x8, 0xe476e0e233f5767b
fmv.d.x f15, x8
li x8, 0x3587167de8b7f1e1
fmv.d.x f16, x8
li x8, 0xa5c9c4460da796c8
fmv.d.x f17, x8
li x8, 0xd5c0f2047609f986
fmv.d.x f18, x8
li x8, 0x6fce6141226d4584
fmv.d.x f19, x8
li x8, 0xceaed0af46f391f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ed3b2fbd06add8a
sd x10, 0(x9)
li x10, 0x71da1ffa2403ef26
sd x10, 8(x9)
li x10, 0xb2b92077e9b86d9f
sd x10, 16(x9)
li x10, 0x8fae026064c1cf56
sd x10, 24(x9)
li x10, 0x3b8fc270d4d8d93f
sd x10, 32(x9)
li x10, 0x2d12094b9809a132
sd x10, 40(x9)
li x10, 0x1d6b0b99b587cd0b
sd x10, 48(x9)
li x10, 0xa8578c53a9bbebe8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 6(x9)
csrrs x15, fflags, x0
fence.i
li x12, 2415919059
sb x19, 16(x12)
fsqrt.s f19, f19, rmm
csrrs x15, fflags, x0
fence.i
fmadd.d f17, f16, f18, f19, dyn
csrrs x19, fflags, x0
fadd.s f13, f16, f18, rtz
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
li x2, 2415919048
c.sdsp x20, 16(sp)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.subw x13, x14
li x2, 2415919039
c.sdsp x13, 0(sp)
divw x20, x13, x20
slti x17, x15, -899
fleq.s x18, f19, f17
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, -365
slti x17, x20, -761
divw x19, x16, x15
srliw x13, x16, 17
mulhsu x19, x17, x17
fmin.s f20, f13, f13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x14, instret, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x15, x15
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x20, x17, x13
fence.i
fround.d f15, f17, dyn
csrrs x20, fflags, x0
xori x15, x13, -973
c.ebreak
fround.s f14, f16, dyn
csrrs x17, fflags, x0
fmadd.s f19, f13, f13, f13, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x19, fflags, x0
fltq.s x19, f15, f15
csrrs x14, fflags, x0
fnmsub.d f13, f16, f20, f20, dyn
csrrs x20, fflags, x0
fli.s f17, 2.0
csrrs x19, fflags, x0
fcvt.s.lu f17, x20, rne
csrrs x18, fflags, x0
fence rw, iorw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x15
c.add x18, x16
fmadd.d f19, f14, f19, f19, rne
csrrs x20, fflags, x0
fmsub.d f16, f16, f17, f17, rdn
csrrs x13, fflags, x0
li x8, 2415919041
sw x19, 9(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x17, fflags, x0
fence.i
froundnx.d f20, f14, dyn
csrrs x20, fflags, x0
remw x14, x13, x18
rem x15, x17, x15
mulh x17, x16, x20
fsgnjx.s f16, f16, f19
csrrs x20, fflags, x0
fcvt.s.d f20, f15, dyn
csrrs x13, fflags, x0
li x11, 2415919059
sd x13, 15(x11)
fence ir, irw
remu x20, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.d f14, f20, f20
csrrs x15, fflags, x0
remw x17, x17, x17
fence.i
fround.d f18, f14, dyn
csrrs x16, fflags, x0
divw x20, x20, x20
fmv.w.x f20, x18
csrrs x18, fflags, x0
fsub.s f16, f17, f13, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x17, x13, x19
li x10, 2415919062
lbu x13, 2(x10)
li x11, 2415919037
c.sw x14, 16(x11)
fence.i
fcvt.s.w f16, x16, dyn
csrrs x14, fflags, x0
li x15, -6376639851310114922
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x15
c.srai x15, 54
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rmm
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f17, f16, rup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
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