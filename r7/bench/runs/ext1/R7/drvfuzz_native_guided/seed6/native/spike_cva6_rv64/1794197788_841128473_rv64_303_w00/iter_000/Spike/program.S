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
li x13, 0xaa527db75a3757c5
li x14, 0x21cab6679cedb86
li x15, 0x897aa2d18405655a
li x16, 0x5d1678ec6c0aefc
li x17, 0xe4ed92c7b960938a
li x18, 0x56ab741263236803
li x19, 0x53c72698a8a3bf3e
li x20, 0x63d3bafb97c0c22e
li x8, 0x84964b7b4d705b8
fmv.d.x f13, x8
li x8, 0xcb6516988eb4b94
fmv.d.x f14, x8
li x8, 0x856b3c2f712c359f
fmv.d.x f15, x8
li x8, 0xe5de6d4dcf60b21e
fmv.d.x f16, x8
li x8, 0xa1b7f7123c36b0bb
fmv.d.x f17, x8
li x8, 0x6695536159e54686
fmv.d.x f18, x8
li x8, 0xb2d15be4f1fe04ee
fmv.d.x f19, x8
li x8, 0x917af95163ed8598
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x556fe84774606ced
sd x10, 0(x9)
li x10, 0x758cd92877781aa0
sd x10, 8(x9)
li x10, 0xb42e5f69ea4d84c3
sd x10, 16(x9)
li x10, 0xb9d6ea1729d4d504
sd x10, 24(x9)
li x10, 0xcf51bc91834dafba
sd x10, 32(x9)
li x10, 0xc0171a5a0879aa55
sd x10, 40(x9)
li x10, 0xe16acd6202fa6c4a
sd x10, 48(x9)
li x10, 0xba88521c3b48f5ec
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
li x19, 1124146756
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x15, 19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x13
slli x20, x14, 9
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
c.and x13, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x13
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 7(x10)
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x18, x20
mulhsu x13, x20, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rup
csrrs x14, fflags, x0
fnmadd.d f16, f20, f20, f15, dyn
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
fcvt.w.d x19, f18, rne
csrrs x20, fflags, x0
li x2, 2415919054
c.ldsp x16, 8(sp)
csrrsi x16, mtval, 2
divw x17, x20, x20
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f20, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x18, x13, x16
div x15, x13, x15
li x12, 2415919050
flw f15, 16(x12)
csrrs x13, fflags, x0
fltq.d x16, f15, f17
csrrs x15, fflags, x0
li x10, 2415919072
fld f16, 4(x10)
csrrs x13, fflags, x0
fminm.s f15, f16, f13
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x16
fle.d x14, f20, f19
csrrs x14, fflags, x0
fdiv.s f14, f17, f18, rtz
csrrs x17, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x19
fcvt.l.s x17, f17, rtz
csrrs x16, fflags, x0
fcvt.s.w f19, x20, dyn
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x17, x20, x18
fence.i
divu x20, x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x17
fcvt.s.lu f16, x19, dyn
csrrs x14, fflags, x0
slliw x13, x16, 1
fsqrt.d f19, f20, dyn
csrrs x19, fflags, x0
fcvt.d.l f16, x15, rmm
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x15
li x12, 2415919037
c.sd x13, 16(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x16, x19, x15
fmin.d f14, f20, f19
csrrs x13, fflags, x0
c.add x20, x18
sllw x13, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x20, x15, x14
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -1421
li x2, 2415919040
c.lwsp x15, 0(sp)
fence.i
li x10, 2415919064
c.ld x13, 8(x10)
fence.i
fsgnjn.d f19, f19, f14
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x20, x16, 995
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x15, x18, x16
li x12, 2415919043
fld f18, 10(x12)
csrrs x20, fflags, x0
li x14, 3579483388008371110
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval, x14
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 2(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4120656304 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 347291589 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fround.d f15, f14, dyn
csrrs x19, fflags, x0
fsgnjx.d f19, f18, f20
csrrs x14, fflags, x0
csrrwi x16, fcsr, 23
fsgnj.s f19, f19, f16
csrrs x14, fflags, x0
fcvt.s.lu f17, x17, rup
csrrs x15, fflags, x0
fdiv.s f18, f18, f14, rdn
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