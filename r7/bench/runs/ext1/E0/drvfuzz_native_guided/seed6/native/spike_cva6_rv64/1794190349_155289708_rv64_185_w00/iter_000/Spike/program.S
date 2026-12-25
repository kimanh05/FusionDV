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
li x13, 0x2c2e1bded7aa50cc
li x14, 0x7bd26c18f0888386
li x15, 0xe4c7ef0ad9e5dd82
li x16, 0x82fef829cc86c6e5
li x17, 0x8f87bb9695aca6fd
li x18, 0x2fdd579cbfb9bb6d
li x19, 0x9949adb292e136a4
li x20, 0x7ffc0255025c9b15
li x8, 0xad7598be10a9c5b0
fmv.d.x f13, x8
li x8, 0xe761e7ca62f0a8c9
fmv.d.x f14, x8
li x8, 0xbdb332c57cb5e338
fmv.d.x f15, x8
li x8, 0xfacf02d1ca48fa52
fmv.d.x f16, x8
li x8, 0xc54cb9e2244665c2
fmv.d.x f17, x8
li x8, 0x46a453ff3363190c
fmv.d.x f18, x8
li x8, 0xe51ee89ad39478eb
fmv.d.x f19, x8
li x8, 0x10c4c67fc67458cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71838e815c32f5f
sd x10, 0(x9)
li x10, 0x97cd4ed876fa4454
sd x10, 8(x9)
li x10, 0x958c01dbd84a6546
sd x10, 16(x9)
li x10, 0x6f0adeb5bae5f955
sd x10, 24(x9)
li x10, 0xdf27f1fe46ff7d5b
sd x10, 32(x9)
li x10, 0x2b06e5baf6eef0e7
sd x10, 40(x9)
li x10, 0x57b5bc6624226348
sd x10, 48(x9)
li x10, 0x2b2873c4256946af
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
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x9)
fence.i
sltiu x19, x19, -477
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
flt.s x14, f15, f15
csrrs x17, fflags, x0
csrrci x16, cycle, 1
fminm.s f18, f15, f17
csrrs x19, fflags, x0
feq.s x17, f20, f20
csrrs x19, fflags, x0
fadd.s f14, f18, f18, dyn
csrrs x20, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919063
c.sdsp x19, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919060
lb x18, 14(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x15, fflags, x0
fence.i
fmul.d f16, f14, f18, rne
csrrs x14, fflags, x0
fadd.d f18, f17, f16, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x14, x20, x14
froundnx.s f15, f20, rdn
csrrs x15, fflags, x0
fcvt.s.lu f13, x17, dyn
csrrs x16, fflags, x0
remw x19, x18, x13
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addiw x14, x17, 25
c.srli x13, 4
fmv.x.w x15, f15
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 8
fmaxm.d f14, f13, f15
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 0(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x13, x15, 776
fltq.d x16, f20, f18
csrrs x13, fflags, x0
xori x14, x13, -1110
c.addi16sp sp, 16
li x2, 2415919064
c.lwsp x13, 4(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -898
fadd.s f18, f14, f16, dyn
csrrs x17, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, dyn
csrrs x13, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x16, fflags, x0
srl x14, x17, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x16
divu x19, x16, x19
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
fence.i
csrrsi x18, mcause, 20
li x11, 2415919060
lb x15, 16(x11)
fdiv.d f17, f15, f15, rtz
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x13, x15
froundnx.s f20, f19, rup
csrrs x17, fflags, x0
and x13, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919039
fsd f13, 16(x11)
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 5(x8)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.d.w f17, x16
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 3(x10)
fmin.s f19, f20, f16
csrrs x13, fflags, x0
c.xor x14, x13
csrrci x18, mcause, 4
c.and x14, x14
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x16
c.or x15, x13
mul x14, x13, x17
fcvt.lu.d x20, f19, rup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x19
mul x16, x13, x18
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.s x16, f20, f20
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f20, 0.4375
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919045
c.lwsp x15, 16(sp)
fli.d f19, 65536.0
csrrs x17, fflags, x0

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