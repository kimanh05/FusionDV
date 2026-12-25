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
li x13, 0xf4a8ff10c733b14b
li x14, 0x9f67f01347828e6a
li x15, 0xda6b8c02874b6156
li x16, 0x736f14f1316e5749
li x17, 0x5a7df3caed502c4a
li x18, 0xf5077a18ded963ef
li x19, 0x7ff3a5fccacafcef
li x20, 0xb39b935364e624ae
li x8, 0xfcde689f91d9835d
fmv.d.x f13, x8
li x8, 0x227669f268ed635f
fmv.d.x f14, x8
li x8, 0x33d7e16f456503a1
fmv.d.x f15, x8
li x8, 0xbeb25ea38fc8235f
fmv.d.x f16, x8
li x8, 0xcdf66d09d8d97727
fmv.d.x f17, x8
li x8, 0x58aaa6e9513467cd
fmv.d.x f18, x8
li x8, 0xd892139d45a0b751
fmv.d.x f19, x8
li x8, 0x62867d7d873ab13f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x61d7d93bb77bfeb8
sd x10, 0(x9)
li x10, 0xd1e261bcd44facf2
sd x10, 8(x9)
li x10, 0x165621f30afb7240
sd x10, 16(x9)
li x10, 0x3e5aa23a4aee886a
sd x10, 24(x9)
li x10, 0x98661e13b3f85a51
sd x10, 32(x9)
li x10, 0xe3e9e95f3e995847
sd x10, 40(x9)
li x10, 0x5ae4125fafdee36e
sd x10, 48(x9)
li x10, 0x88dc6fe424e6a5d7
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
mul x16, x14, x18
fdiv.s f13, f14, f17, rmm
csrrs x20, fflags, x0
c.ebreak
csrrci x19, dscratch1, 7
fmv.w.x f19, x19
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
fence.i
fcvt.s.wu f20, x18, dyn
csrrs x16, fflags, x0
fence.i
remuw x14, x16, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, 27
lui x17, 733184
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f20, f15, rmm
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
fmv.d.x f15, x13
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 15(x12)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x19
fence.i
lui x16, 290816
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 11(x11)
li x16, 483037310290609928
csrrw x14, dscratch0, x16
div x14, x20, x18
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2415919044
lhu x16, 1(x8)
fence.i
fleq.s x20, f15, f17
csrrs x16, fflags, x0
srai x20, x17, 57
mulhsu x16, x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 37
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x13, dpc, 10
fmin.s f15, f19, f18
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x13
div x18, x13, x20
fle.d x20, f20, f20
csrrs x17, fflags, x0
mulhsu x15, x13, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 15(x8)
csrrs x17, fflags, x0
fltq.d x20, f14, f17
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
sltiu x14, x16, 1073
c.addi16sp sp, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x19, x18, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rup
csrrs x20, fflags, x0
fmaxm.s f13, f17, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x14, -1
fsqrt.d f20, f19, rne
csrrs x19, fflags, x0
li x11, 2415919067
fsw f15, 8(x11)
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.d f15, f16, rmm
csrrs x19, fflags, x0
fence.i
fcvt.w.s x19, f19, rne
csrrs x16, fflags, x0
divu x13, x16, x15
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
feq.d x18, f17, f18
csrrs x13, fflags, x0
fcvt.d.s f19, f13
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
slt x13, x19, x13
remu x15, x15, x15
fminm.s f19, f19, f14
csrrs x15, fflags, x0
fence.tso
fdiv.d f15, f15, f18, dyn
csrrs x16, fflags, x0
fleq.d x20, f20, f13
csrrs x17, fflags, x0
fsgnjn.s f14, f15, f19
csrrs x18, fflags, x0
fdiv.d f13, f19, f16, dyn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x17, x13, 1142
li x8, 2415919053
flw f19, 16(x8)
csrrs x13, fflags, x0
feq.d x15, f19, f15
csrrs x20, fflags, x0
divw x14, x15, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sub x17, x17, x19
fleq.d x13, f13, f15
csrrs x17, fflags, x0
c.lui x20, 0xffff7
fminm.d f18, f13, f15
csrrs x13, fflags, x0
c.nop
fcvt.w.d x14, f17, rup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slti x16, x18, 1672
c.slli x14, 60
c.ebreak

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