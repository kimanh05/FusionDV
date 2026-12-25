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
li x13, 0xb546a0d5061a7406
li x14, 0x7ea48f54107bbaf8
li x15, 0x7ce8500e9ddd0ab7
li x16, 0x3a194bba75f2455f
li x17, 0x46f00b3dd824ad49
li x18, 0xe9a1d2222d3bad
li x19, 0xe191ed777a70176f
li x20, 0xda0aa13883d14521
li x8, 0x6d97beeb24778cdf
fmv.d.x f13, x8
li x8, 0x28b70a23f8cbd85e
fmv.d.x f14, x8
li x8, 0xbcc2e898bd84b911
fmv.d.x f15, x8
li x8, 0xfda571b08183e4e0
fmv.d.x f16, x8
li x8, 0x3bbfa7534cdc7491
fmv.d.x f17, x8
li x8, 0xfebfcb15cb1b211d
fmv.d.x f18, x8
li x8, 0xb6b25c51b87b4b15
fmv.d.x f19, x8
li x8, 0xe7d7ae321fdd511e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x94c5d2bfb84fbad2
sd x10, 0(x9)
li x10, 0x15345b591343b151
sd x10, 8(x9)
li x10, 0xeda4abc17a224af0
sd x10, 16(x9)
li x10, 0xa108a3464d27fa87
sd x10, 24(x9)
li x10, 0x56479e68bf2c62b5
sd x10, 32(x9)
li x10, 0xdc31d60987b9407c
sd x10, 40(x9)
li x10, 0xe5a7618919ca070e
sd x10, 48(x9)
li x10, 0x8e848b788eccb69c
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
li x15, 0
csrrs x14, frm, x15
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 1(x10)
csrrs x13, fflags, x0
fence.i
srl x16, x19, x17
fence.i
c.li x20, -20
fmv.x.d x16, f18
csrrs x16, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rne
csrrs x18, fflags, x0
c.subw x15, x13
fnmsub.d f18, f19, f16, f13, dyn
csrrs x13, fflags, x0
fence.i
c.addi16sp sp, 16
fence.i
fcvt.s.l f16, x19, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f19, f19, f16, rmm
csrrs x13, fflags, x0
li x9, 2415919036
c.sd x14, 8(x9)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x15, fflags, x0
remu x15, x17, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x13
fnmadd.s f18, f17, f19, f16, dyn
csrrs x13, fflags, x0
fcvt.w.d x18, f18, dyn
csrrs x20, fflags, x0
csrrci x20, time, 30
c.addi x13, -6
fsgnjx.s f20, f18, f14
csrrs x19, fflags, x0
li x12, 2415919053
c.lw x13, 16(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x13, x13, 19
fleq.s x18, f13, f17
csrrs x17, fflags, x0
froundnx.d f15, f18, rmm
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x17
and x14, x19, x14
lui x14, 323584
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraiw x18, x16, 20
csrrci x16, mtval2, 9
fcvt.s.w f20, x15, dyn
csrrs x15, fflags, x0
fmul.s f17, f19, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x19, f19, f13
csrrs x13, fflags, x0
addw x15, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x14, f16
csrrs x13, fflags, x0
remw x13, x18, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x16, fflags, x0
fle.s x17, f13, f14
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x20
slliw x18, x20, 0
andi x17, x13, 1546
fence iw, iw
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x17, x13
c.and x15, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x14, 532480
li x10, 2415919063
lbu x14, 1(x10)
fcvt.s.w f14, x17, dyn
csrrs x17, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x13
c.addw x14, x13
c.lui x17, 0x8
fcvt.lu.s x14, f19, dyn
csrrs x16, fflags, x0
rem x18, x14, x18
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x13, f18, f13
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x18
fcvt.d.l f20, x14, dyn
csrrs x15, fflags, x0
feq.d x14, f16, f18
csrrs x15, fflags, x0
c.subw x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x17
sub x20, x14, x14
mulhu x13, x17, x14
li x12, 2415919040
c.ld x14, 16(x12)
fltq.s x19, f20, f14
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f18, f16, f16, f19, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhu x15, x15, x15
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