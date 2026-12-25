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
li x13, 0xf891072be96f0fce
li x14, 0x8594345bb45fe86b
li x15, 0xdac197434a808fb7
li x16, 0xd91909c29b5b42a6
li x17, 0x46df82ce3aa92750
li x18, 0xdfefd1f6750f492c
li x19, 0xd5ad8fef0162eeb3
li x20, 0xde4f2a398d25e154
li x8, 0x99dd9a43e70b7be1
fmv.d.x f13, x8
li x8, 0xf0a9866684b7bbe9
fmv.d.x f14, x8
li x8, 0x30d0a3fc1cf6ee09
fmv.d.x f15, x8
li x8, 0xd4f856f1314bbe38
fmv.d.x f16, x8
li x8, 0xb582df8d81f22cb8
fmv.d.x f17, x8
li x8, 0xeba68a4038a5ae8c
fmv.d.x f18, x8
li x8, 0x82bdea4e5fc409ab
fmv.d.x f19, x8
li x8, 0x9e5d54e150cd6d54
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x558f98a45e185a4
sd x10, 0(x9)
li x10, 0xac6b8a6ad0ca5c49
sd x10, 8(x9)
li x10, 0x3fa343e909b20ec8
sd x10, 16(x9)
li x10, 0xbf2105a2ae31ad67
sd x10, 24(x9)
li x10, 0xc548530a64ac529d
sd x10, 32(x9)
li x10, 0xb5e0ff883a9348ce
sd x10, 40(x9)
li x10, 0x1bebaabffb238ab0
sd x10, 48(x9)
li x10, 0xf4783e2ad0b02241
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
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 13(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x18, -557
mulw x15, x13, x20
fminm.s f18, f20, f18
csrrs x14, fflags, x0
fcvt.wu.d x13, f20, dyn
csrrs x15, fflags, x0
fclass.s x13, f19
csrrs x20, fflags, x0
li x2, 2415919059
c.swsp x13, 12(sp)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2153350052 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x13, x20, x19
fli.s f13, nan
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x19
mulw x18, x17, x15
fsub.d f17, f15, f19, dyn
csrrs x16, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x18, x15, x17
csrrci x14, instret, 30
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x16
froundnx.d f14, f16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fle.d x15, f14, f14
csrrs x16, fflags, x0
addiw x15, x18, -581
fli.s f20, 0.25
csrrs x16, fflags, x0
c.addw x15, x13
c.addi16sp sp, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x19, fflags, x0
c.lui x15, 0xfffeb
andi x19, x13, -405
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f20, f17, f14
csrrs x15, fflags, x0
li x9, 2415919061
lb x17, 15(x9)
remuw x18, x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fnmsub.s f19, f16, f16, f13, rup
csrrs x18, fflags, x0
fleq.d x19, f20, f16
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x18, x17, x18
fcvt.d.lu f16, x15, rne
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x13
or x19, x19, x14
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
fmaxm.s f15, f15, f13
csrrs x16, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x20, fflags, x0
c.nop
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x14, fflags, x0
fmv.d.x f20, x20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 10
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x18
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fmadd.s f18, f19, f17, f15, rtz
csrrs x18, fflags, x0
fmax.s f14, f16, f14
csrrs x18, fflags, x0
fcvt.wu.s x14, f20, dyn
csrrs x13, fflags, x0
sltu x18, x14, x15
fmaxm.d f13, f17, f16
csrrs x18, fflags, x0
li x8, 2415919057
c.ld x14, 8(x8)
add x15, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.s.d f13, f17, rmm
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 13(x9)
fminm.s f19, f13, f17
csrrs x17, fflags, x0
rem x13, x17, x14
fsqrt.s f18, f15, rmm
csrrs x13, fflags, x0
csrrwi x15, mtval, 5
div x16, x15, x18
lui x20, 929792
fence.i
sraw x13, x15, x17
fleq.s x18, f13, f19
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, dyn
csrrs x17, fflags, x0
li x17, 5030462328195968534
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x17
c.li x15, 4
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x14
li x16, -9223372036854775784
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x16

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