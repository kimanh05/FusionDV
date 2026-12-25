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
li x13, 0xb77559ba1a37837b
li x14, 0xf0a9348f4ddf0a63
li x15, 0x17e1e3e35d75cda
li x16, 0xe6f9665d34c8108e
li x17, 0x3ef33062fd968141
li x18, 0x6a844545d3196cd4
li x19, 0xff5331b5146b4588
li x20, 0x83eeba403cf47c8b
li x8, 0x4840069aca2d4739
fmv.d.x f13, x8
li x8, 0x95b2fd44a671eadd
fmv.d.x f14, x8
li x8, 0xafa70bcc63fe2304
fmv.d.x f15, x8
li x8, 0xabd25498499c4a5b
fmv.d.x f16, x8
li x8, 0xec74f0c78f87c15c
fmv.d.x f17, x8
li x8, 0xb8c5004d08e3ab0d
fmv.d.x f18, x8
li x8, 0xc4191a03cc3dc5d9
fmv.d.x f19, x8
li x8, 0xe6d6885bf4bb5ea7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe19a4a0dd6901b9e
sd x10, 0(x9)
li x10, 0x3d9ed50cf2c56aa9
sd x10, 8(x9)
li x10, 0x3b31773353fcd5a0
sd x10, 16(x9)
li x10, 0xbb9c221beb0835b9
sd x10, 24(x9)
li x10, 0x49e9cf1b16614f84
sd x10, 32(x9)
li x10, 0xb6cbdfd552074f60
sd x10, 40(x9)
li x10, 0x9480652b2427067b
sd x10, 48(x9)
li x10, 0xb611d8cbe446367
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
div x19, x18, x15
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x10)
li x10, 2415919069
fld f17, 7(x10)
csrrs x13, fflags, x0
froundnx.s f15, f14, rtz
csrrs x20, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x19, -2003
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x10)
mulh x20, x20, x17
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x19, x16, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x15
fdiv.d f13, f19, f17, rtz
csrrs x14, fflags, x0
fmaxm.s f13, f17, f17
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x17, x16
fsgnjx.s f20, f15, f19
csrrs x15, fflags, x0
c.subw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add x15, x19, x15
fsgnj.s f20, f17, f17
csrrs x20, fflags, x0
fadd.s f17, f16, f16, rdn
csrrs x18, fflags, x0
flt.d x20, f17, f18
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x17
c.srai x13, 14
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 22
csrrs x16, mcause, x17
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.w f17, x16
csrrs x18, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 11
add x17, x18, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x18
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 32
fclass.d x19, f20
csrrs x19, fflags, x0
fsgnjn.s f18, f15, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
remuw x13, x17, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
ori x18, x17, 150
fleq.s x15, f18, f14
csrrs x14, fflags, x0
divw x19, x18, x19
fclass.s x16, f16
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x15, -1938
sllw x19, x19, x20
fcvt.wu.d x18, f14, rmm
csrrs x15, fflags, x0
mulhsu x13, x19, x14
mul x17, x18, x20
fclass.s x16, f19
csrrs x14, fflags, x0
fround.s f14, f17, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x14, f13, rtz
csrrs x17, fflags, x0
lui x18, 868352
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x17, 768
c.mv x18, x20
fmaxm.d f15, f17, f16
csrrs x14, fflags, x0
xori x18, x13, 265
csrrwi x19, time, 17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addi x15, x17, 268
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x19, x19, 32
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f13, f16, f20, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsub.d f18, f13, f15, dyn
csrrs x18, fflags, x0
li x12, 2415919061
c.lw x13, 4(x12)
fmv.w.x f14, x14
csrrs x14, fflags, x0
andi x20, x18, 955
slti x13, x15, -1577
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rne
csrrs x20, fflags, x0
fsgnjn.d f16, f14, f18
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x20
fleq.d x14, f14, f19
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2714940195 # Pseudo instruction for data-sensitive setup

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