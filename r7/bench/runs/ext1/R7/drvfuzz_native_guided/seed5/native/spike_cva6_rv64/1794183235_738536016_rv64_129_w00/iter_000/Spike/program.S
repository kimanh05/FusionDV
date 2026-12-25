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
li x13, 0xe1718c13ad14d643
li x14, 0xb6c4628fe349588
li x15, 0xd4a4f6b4627163c1
li x16, 0x3b8145c735b185d3
li x17, 0x4f4fbaca2b961a5d
li x18, 0x69df7172e825e5d1
li x19, 0xc26bee7e8c4276d3
li x20, 0x870f93a74277e5e4
li x8, 0x7796d486a49b3e36
fmv.d.x f13, x8
li x8, 0x862553506c629796
fmv.d.x f14, x8
li x8, 0xf5c6185d7441d861
fmv.d.x f15, x8
li x8, 0xf227dc9112929772
fmv.d.x f16, x8
li x8, 0xd537003ed4760705
fmv.d.x f17, x8
li x8, 0xc6470080e0ce33d4
fmv.d.x f18, x8
li x8, 0xdd7f011b979cc22c
fmv.d.x f19, x8
li x8, 0x86a8d9c8d9b0ffcd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe25be44a0190ba2d
sd x10, 0(x9)
li x10, 0x2738ca1d9695a3cf
sd x10, 8(x9)
li x10, 0x44f9cbf343caa307
sd x10, 16(x9)
li x10, 0x571b99b01ea0481d
sd x10, 24(x9)
li x10, 0x3b97e3f55badba14
sd x10, 32(x9)
li x10, 0x130e8b418c4c7e1f
sd x10, 40(x9)
li x10, 0x5b9b4f0463a4e8c1
sd x10, 48(x9)
li x10, 0x428ea53d29452377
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x19, x13, 61
feq.d x15, f18, f13
csrrs x17, fflags, x0
srli x15, x13, 49
li x16, 0 # SDModel boundary_value: integer boundary operand
or x19, x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x16, 10
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x17
c.srai x14, 57
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
fnmadd.d f15, f15, f18, f18, dyn
csrrs x19, fflags, x0
andi x14, x17, -1622
li x8, 2415919066
flw f13, 16(x8)
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x9)
c.mv x20, x15
mulw x15, x17, x13
fcvt.s.d f13, f16, rmm
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x16, x19, -458
li x2, 2415919032
c.lwsp x15, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x15, x17, x18
fence.i
fence.i
fltq.s x18, f16, f18
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 28
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f15, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x15, 13
fcvt.w.d x14, f14, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x19
li x2, 2415919072
c.ldsp x20, 16(sp)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 12(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x16
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x18
fmadd.s f13, f17, f18, f16, rtz
csrrs x20, fflags, x0
fence.i
fence.i
fltq.d x16, f20, f19
csrrs x18, fflags, x0
fle.s x13, f14, f15
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
c.sub x13, x13
feq.d x17, f13, f20
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x19, f14, f20
csrrs x20, fflags, x0
srlw x14, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 0(x9)
sra x19, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x20, fflags, x0
fli.s f13, 0.625
csrrs x20, fflags, x0
fcvt.s.l f16, x17, rne
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 8(x9)
li x10, 2415919072
c.sd x13, 16(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x15, fflags, x0
li x2, 2415919032
c.sdsp x20, 8(sp)
slt x16, x15, x14
fcvt.s.wu f20, x17, dyn
csrrs x13, fflags, x0
csrrsi x16, dpc, 17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x18
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x19, x16, x14
fround.s f13, f13, dyn
csrrs x19, fflags, x0
fence.i
fence.i
fcvt.s.l f15, x17, rup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x15
divuw x15, x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
flt.d x17, f16, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x20, x18, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x14
fleq.d x17, f19, f16
csrrs x20, fflags, x0
fence.i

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