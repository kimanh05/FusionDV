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
li x13, 0x747438dc4645310e
li x14, 0xc6639f5b10a16350
li x15, 0x6c9cc22f242e77f2
li x16, 0x30676db137096faf
li x17, 0xaac89e155967b724
li x18, 0xdc51f6dedaf90057
li x19, 0x192f72061878a00c
li x20, 0x7808bc6ab73487d0
li x8, 0x714821b5f41ee743
fmv.d.x f13, x8
li x8, 0x766024a8e57f7bbf
fmv.d.x f14, x8
li x8, 0x81287ee9dde48f1d
fmv.d.x f15, x8
li x8, 0x93adb9c1c43ace04
fmv.d.x f16, x8
li x8, 0xd40165d5a47ad3d9
fmv.d.x f17, x8
li x8, 0xee06e548b045d6d5
fmv.d.x f18, x8
li x8, 0xca9fa6049cae2ea4
fmv.d.x f19, x8
li x8, 0x86dc6942e6537c06
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d8fe60ddab0d66f
sd x10, 0(x9)
li x10, 0x85b7a1197b1747f7
sd x10, 8(x9)
li x10, 0x8df5cec06e7c0155
sd x10, 16(x9)
li x10, 0x712c476ac8f189fd
sd x10, 24(x9)
li x10, 0x6342f586c669c9d5
sd x10, 32(x9)
li x10, 0x6e8412ce860e4668
sd x10, 40(x9)
li x10, 0x2c148cd1a777cf6a
sd x10, 48(x9)
li x10, 0x1c05f68ff96722b7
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
divu x15, x14, x18
fle.d x14, f16, f14
csrrs x20, fflags, x0
froundnx.d f15, f18, dyn
csrrs x18, fflags, x0
fminm.d f19, f20, f16
csrrs x15, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fcvt.wu.d x14, f17, dyn
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x18
fence.i
or x18, x17, x20
mulw x16, x16, x14
remuw x20, x16, x16
fcvt.d.w f15, x14
csrrs x17, fflags, x0
li x11, 2415919036
fsw f17, 4(x11)
csrrs x16, fflags, x0
fnmsub.d f15, f14, f20, f20, dyn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
fleq.s x15, f20, f20
csrrs x14, fflags, x0
c.addiw x16, -13
slt x18, x20, x19
fcvt.s.w f13, x14, rmm
csrrs x16, fflags, x0
fmul.s f17, f18, f13, rtz
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f19, x13
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
remuw x14, x15, x20
csrrwi x14, frm, 21
li x8, 2415919059
fld f14, 16(x8)
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x13, fflags, x0
fence.i
fmv.d.x f19, x18
csrrs x16, fflags, x0
li x19, 1108023752
csrrc x20, dcsr, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rne
csrrs x18, fflags, x0
subw x14, x16, x19
c.lui x13, 0x17
c.addw x15, x14
fence.i
c.and x15, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x18
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x16, f13
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x15
fmul.d f15, f17, f20, dyn
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 27
mulhsu x20, x15, x19
feq.s x14, f19, f15
csrrs x17, fflags, x0
c.addi16sp sp, 16
srli x14, x16, 6
li x18, 4381037217036209581
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch0, x18
mulhsu x17, x19, x20
fence.i
fence.i
fcvt.w.s x14, f13, rtz
csrrs x19, fflags, x0
srlw x19, x13, x19
fence.i
fli.s f15, 0.25
csrrs x15, fflags, x0
fsub.s f20, f14, f14, rup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x19, x19
divuw x16, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x19, f19
csrrs x17, fflags, x0
fence.tso
li x8, 2415919043
c.ld x14, 8(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, -721
fmadd.d f19, f15, f19, f16, rup
csrrs x17, fflags, x0
fsgnjx.s f14, f15, f15
csrrs x14, fflags, x0
fnmadd.d f18, f20, f13, f13, dyn
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x18, -790
li x11, 2415919068
lb x16, 11(x11)
mulhsu x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x20, 1634
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x16, x13, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x13
srlw x13, x15, x13
sraiw x16, x19, 17
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x18
fclass.s x13, f19
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 12
li x14, 3
csrrw x20, mcause, x14
fence.i
fence orw, o
fmax.d f20, f20, f17
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x17
fmul.s f14, f20, f13, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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