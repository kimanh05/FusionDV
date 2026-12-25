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
li x13, 0xe01f2acac0beaa88
li x14, 0x417db99951ef19de
li x15, 0x9102234ee799101d
li x16, 0x40bc2f5c0f66d725
li x17, 0x5f4c6fe7e5d400c3
li x18, 0xecdc2f234acca662
li x19, 0xdf7c3b096bcf807c
li x20, 0x3244060f47addb9a
li x8, 0x84dd69f93e14dec7
fmv.d.x f13, x8
li x8, 0x3a29c0dcb66a1f36
fmv.d.x f14, x8
li x8, 0xed209b07e77a5aab
fmv.d.x f15, x8
li x8, 0xcfd41e0a8bf78376
fmv.d.x f16, x8
li x8, 0xde4b3b155158848
fmv.d.x f17, x8
li x8, 0xd412a4ee347956ae
fmv.d.x f18, x8
li x8, 0x8bd9d5cf4fea976
fmv.d.x f19, x8
li x8, 0x657adcf66dd766b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4ed04f918133530
sd x10, 0(x9)
li x10, 0xd6d15fea3e381dc0
sd x10, 8(x9)
li x10, 0x754f000dca36ca10
sd x10, 16(x9)
li x10, 0x23f635346a4afa52
sd x10, 24(x9)
li x10, 0xf040f280e2f291
sd x10, 32(x9)
li x10, 0x9a5438365f8f5b1d
sd x10, 40(x9)
li x10, 0x6c886412b84fa1d1
sd x10, 48(x9)
li x10, 0x1b345cee69ca928a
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
fclass.s x20, f16
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x16, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
xor x13, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f15, f20
csrrs x13, fflags, x0
fmaxm.d f17, f19, f17
csrrs x15, fflags, x0
fcvt.l.s x15, f15, rtz
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x19, x20
srliw x15, x20, 30
fmaxm.s f18, f19, f18
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x20, x18
c.srai x13, 23
remuw x13, x15, x16
fmul.s f20, f18, f18, dyn
csrrs x18, fflags, x0
fcvt.s.w f16, x16, rmm
csrrs x19, fflags, x0
fmul.s f17, f17, f16, dyn
csrrs x20, fflags, x0
c.li x14, 26
fnmsub.d f14, f13, f18, f18, dyn
csrrs x13, fflags, x0
mulhu x15, x13, x20
fence.i
fadd.s f15, f13, f17, rmm
csrrs x18, fflags, x0
remu x19, x20, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x18, 21
csrrs x17, fcsr, x18
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x19
fnmadd.s f15, f13, f20, f18, rne
csrrs x13, fflags, x0
fmv.d.x f19, x18
csrrs x13, fflags, x0
c.nop
divuw x15, x17, x15
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
sll x16, x17, x17
fence.i
li x8, 2415919045
lbu x17, 6(x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 8(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 43
li x8, 2415919046
c.sw x13, 0(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x14
fli.d f13, 2.5
csrrs x20, fflags, x0
fmul.s f19, f13, f18, dyn
csrrs x15, fflags, x0
li x2, 2415919058
c.lwsp x13, 12(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x16, x13
fcvt.s.wu f20, x18, dyn
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 5(x12)
csrrs x19, fflags, x0
fence.i
fcvt.d.l f16, x19, dyn
csrrs x13, fflags, x0
c.nop
fsgnj.s f20, f15, f15
csrrs x17, fflags, x0
fmul.s f19, f20, f18, rdn
csrrs x14, fflags, x0
c.sub x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.d f17, f19, f13
csrrs x17, fflags, x0
c.and x15, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x20
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x18
c.addi x18, 14
csrrsi x19, cycle, 0
fltq.s x15, f19, f16
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 22
li x11, 2415919041
c.ld x14, 0(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x14, 58
fnmadd.d f13, f16, f18, f18, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 30
fcvt.wu.s x17, f19, rup
csrrs x18, fflags, x0
li x2, 2415919036
c.sdsp x20, 8(sp)
fclass.s x13, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f13, f16
csrrs x13, fflags, x0
fltq.s x15, f17, f17
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 6(x12)
mulw x16, x18, x17
rem x20, x17, x18
fltq.d x17, f14, f18
csrrs x13, fflags, x0
fli.d f14, 0.875
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
divu x13, x17, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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