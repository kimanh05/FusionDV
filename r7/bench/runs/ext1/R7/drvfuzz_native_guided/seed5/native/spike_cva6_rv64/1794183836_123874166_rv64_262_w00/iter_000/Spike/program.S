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
li x13, 0x78bfea01c2072c3c
li x14, 0xcc9ae50358caff99
li x15, 0xf3c67db76818a5e
li x16, 0xf65fb838ecb21e9e
li x17, 0xf5a3a5d5de06811a
li x18, 0x99450d6c4d2a3864
li x19, 0xa0c7b8d5603b6b37
li x20, 0x8a7ff9d0b61c6ab2
li x8, 0x8823011c508556db
fmv.d.x f13, x8
li x8, 0x27d4b89b9eeccb7
fmv.d.x f14, x8
li x8, 0x1064cf5c27906177
fmv.d.x f15, x8
li x8, 0x988a536b0d8493e3
fmv.d.x f16, x8
li x8, 0x7a285783c84016e8
fmv.d.x f17, x8
li x8, 0x161abb1f0f932b9b
fmv.d.x f18, x8
li x8, 0x6d001ccbb99a487
fmv.d.x f19, x8
li x8, 0xb02a044809d71f11
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd997fe04e573a0d6
sd x10, 0(x9)
li x10, 0xd7df2171737187be
sd x10, 8(x9)
li x10, 0xd848d5e19ba18eb4
sd x10, 16(x9)
li x10, 0xddff2df3bde47657
sd x10, 24(x9)
li x10, 0x690be1ba7f03cd4a
sd x10, 32(x9)
li x10, 0x8efa1ad6a11b6c05
sd x10, 40(x9)
li x10, 0x67819226662b9d79
sd x10, 48(x9)
li x10, 0xda1847b9a1a32839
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x19, x16, 32
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x19, fflags, x0
addw x18, x14, x20
csrrsi x17, dscratch1, 20
c.lui x13, 0xfffe6
fcvt.s.l f14, x19, rup
csrrs x19, fflags, x0
fcvt.d.l f18, x18, rtz
csrrs x14, fflags, x0
li x2, 2415919066
c.lwsp x15, 8(sp)
fmadd.s f16, f13, f13, f15, dyn
csrrs x20, fflags, x0
sllw x20, x18, x15
fclass.s x20, f19
csrrs x16, fflags, x0
c.or x14, x15
c.ebreak
mulhsu x14, x15, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f20, f19, f15
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x18, x19
fltq.d x16, f19, f17
csrrs x14, fflags, x0
divu x14, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f14, x14, rmm
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
fcvt.wu.s x16, f16, rup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x15, f16, dyn
csrrs x15, fflags, x0
fsgnj.s f16, f14, f15
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x14, 47
fence.i
fence.i
fence.i
c.subw x14, x14
li x2, 2415919032
c.sdsp x14, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x16, x14, 63
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 13(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x20, 29
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x17, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x16
fence.i
froundnx.s f14, f19, dyn
csrrs x17, fflags, x0
fli.s f18, 16.0
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x16, -31
froundnx.s f18, f14, rdn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 33
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 10(x11)
froundnx.d f17, f13, dyn
csrrs x17, fflags, x0
c.mv x14, x19
fmv.d.x f15, x13
csrrs x13, fflags, x0
remuw x20, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2412005573663380374
csrrc x14, cycle, x19
fence.i
li x18, -1857331071190761531
csrrc x20, mtval2, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x14, fflags, x0
li x2, 2415919047
c.lwsp x14, 4(sp)
li x15, 4
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, fflags, x15
fltq.d x16, f14, f14
csrrs x19, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x18, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
remw x20, x19, x15
fmul.s f14, f19, f20, rne
csrrs x20, fflags, x0
fminm.d f20, f13, f16
csrrs x17, fflags, x0
csrrsi x13, mscratch, 26
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 4(x11)
csrrs x13, fflags, x0
c.nop
slliw x16, x13, 9
fence.i
srliw x16, x15, 21
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 13(x9)
srl x16, x20, x18
c.nop
fcvt.d.w f15, x17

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