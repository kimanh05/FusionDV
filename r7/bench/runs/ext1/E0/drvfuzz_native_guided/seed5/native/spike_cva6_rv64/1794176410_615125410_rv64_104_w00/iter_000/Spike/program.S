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
li x13, 0x7754e9804c1c0dda
li x14, 0x76afdd5ef42bed24
li x15, 0x477d24b5f4a32ad0
li x16, 0xef0a32cfa7b8749a
li x17, 0x3df1abbe00bee761
li x18, 0xc7c181cc452f0516
li x19, 0xb264f3f8621ad5e
li x20, 0x6a336917e96f460c
li x8, 0x6e1a951d38d3991c
fmv.d.x f13, x8
li x8, 0x768e78934dd87d89
fmv.d.x f14, x8
li x8, 0xcafd09d7b69fd97c
fmv.d.x f15, x8
li x8, 0xd2eab1530ffd2e91
fmv.d.x f16, x8
li x8, 0x4bdfe1df4386a5c0
fmv.d.x f17, x8
li x8, 0xd8782e45341187f8
fmv.d.x f18, x8
li x8, 0x681e0192ba419c4
fmv.d.x f19, x8
li x8, 0x4352bf6e92b9f4f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfa150ac727fa6e3a
sd x10, 0(x9)
li x10, 0x20129f22ea852799
sd x10, 8(x9)
li x10, 0x4bb1d8c7ee2ee046
sd x10, 16(x9)
li x10, 0xef9440c7d9031266
sd x10, 24(x9)
li x10, 0xd0daa4cbfdbe838c
sd x10, 32(x9)
li x10, 0xde3deda088765a50
sd x10, 40(x9)
li x10, 0x28813f599bfa33d7
sd x10, 48(x9)
li x10, 0x3c089a7f7eee62b8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4083210478 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2740074721 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x18, fflags, x0
li x8, 2415919066
flw f14, 0(x8)
csrrs x13, fflags, x0
c.nop
li x9, 2415919067
c.sw x14, 16(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, rtz
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rne
csrrs x15, fflags, x0
sltu x13, x16, x13
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x19, x13
fmsub.d f20, f20, f17, f13, dyn
csrrs x13, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 30
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f20, f15, f20, f19, rup
csrrs x14, fflags, x0
c.nop
fence.i
remw x19, x16, x17
fence orw, rw
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x14
slti x13, x14, -1793
fle.d x13, f19, f14
csrrs x19, fflags, x0
fence.i
fence.i
fmul.d f18, f16, f17, dyn
csrrs x17, fflags, x0
li x2, 2415919047
c.ldsp x15, 16(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x20, fflags, x0
fadd.d f20, f16, f18, dyn
csrrs x19, fflags, x0
fmax.d f20, f18, f16
csrrs x17, fflags, x0
c.nop
csrrsi x18, mscratch, 26
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
mul x19, x18, x13
fcvt.w.d x18, f17, rtz
csrrs x16, fflags, x0
li x12, 2415919063
ld x18, 15(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x14, x16, x18
fmaxm.s f17, f13, f13
csrrs x14, fflags, x0
fcvt.s.wu f14, x17, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x20, x15, 26
c.subw x14, x15
fence.i
froundnx.s f16, f13, rtz
csrrs x14, fflags, x0
fdiv.d f13, f18, f20, rup
csrrs x17, fflags, x0
fence.i
fmaxm.s f18, f15, f13
csrrs x16, fflags, x0
subw x13, x17, x14
c.xor x15, x15
li x11, 2415919060
lwu x15, 15(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x20
c.sub x13, x15
fcvt.l.d x19, f18, dyn
csrrs x20, fflags, x0
fltq.s x15, f20, f19
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x14
remw x13, x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, dyn
csrrs x17, fflags, x0
fnmadd.s f15, f15, f15, f20, rdn
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
fcvt.lu.d x18, f13, rtz
csrrs x18, fflags, x0
fence.i
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fmsub.s f19, f13, f20, f14, rmm
csrrs x16, fflags, x0
fcvt.s.wu f13, x15, rup
csrrs x15, fflags, x0
fround.s f20, f19, rup
csrrs x19, fflags, x0
remw x17, x20, x15
fleq.s x17, f16, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x16, fflags, x0
c.add x19, x13
sraw x20, x20, x20
fnmsub.s f13, f13, f13, f15, rtz
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 4
fence.i
sra x13, x18, x17
fence.i
fleq.d x15, f15, f18
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand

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