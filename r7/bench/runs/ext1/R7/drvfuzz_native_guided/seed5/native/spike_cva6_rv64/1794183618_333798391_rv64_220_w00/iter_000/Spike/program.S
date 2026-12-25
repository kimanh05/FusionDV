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
li x13, 0x82121e06527f17d5
li x14, 0xa330eb0900751c34
li x15, 0x174533a584eafa7a
li x16, 0xe520f196a276b7a7
li x17, 0x36b179e4ecfef1b0
li x18, 0x2e64fb55e6bc85bd
li x19, 0xe11c757d6f03b67
li x20, 0x5cbf0974eed9a9b2
li x8, 0xcf2c02ceefe25d71
fmv.d.x f13, x8
li x8, 0x687b26804405bf4a
fmv.d.x f14, x8
li x8, 0xe3dd6e50b6ccc139
fmv.d.x f15, x8
li x8, 0x2a05fd2e444478f2
fmv.d.x f16, x8
li x8, 0xde4bf423289c80f4
fmv.d.x f17, x8
li x8, 0xe188a449864a34d4
fmv.d.x f18, x8
li x8, 0x5c97cee6fca56902
fmv.d.x f19, x8
li x8, 0x32f2525ccb8148e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe25c0d3f00e38cf9
sd x10, 0(x9)
li x10, 0x6fa94edb17df8734
sd x10, 8(x9)
li x10, 0xe39fe1935e883ab7
sd x10, 16(x9)
li x10, 0x8f334bdcfb7731e1
sd x10, 24(x9)
li x10, 0x4f55454b0c3bb773
sd x10, 32(x9)
li x10, 0x746f22de7dc60778
sd x10, 40(x9)
li x10, 0xe175476f0593ce3b
sd x10, 48(x9)
li x10, 0x174ea46651dcf2d1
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
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x17, x20
fmv.x.d x20, f16
csrrs x20, fflags, x0
fmv.w.x f19, x13
csrrs x13, fflags, x0
fleq.d x14, f18, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x19
feq.s x15, f20, f13
csrrs x14, fflags, x0
fminm.s f14, f17, f20
csrrs x17, fflags, x0
fsgnjx.d f19, f14, f13
csrrs x15, fflags, x0
lui x15, 581632
fmsub.s f16, f14, f19, f20, dyn
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, rne
csrrs x16, fflags, x0
c.nop
fclass.d x20, f17
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, dyn
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x18
fence.tso
c.addi16sp sp, 16
li x10, 2415919041
c.lw x13, 0(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919037
c.ldsp x13, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919048
sw x19, 11(x11)
fnmadd.d f14, f20, f17, f20, dyn
csrrs x19, fflags, x0
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x16
li x2, 2415919047
c.swsp x18, 12(sp)
fli.s f14, 2.0
csrrs x14, fflags, x0
fmv.w.x f13, x15
csrrs x17, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x16
c.addi x16, 27
c.subw x13, x13
li x8, 2415919059
lhu x13, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x18, x16, x15
c.srli x15, 45
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x13, 102
remuw x16, x16, x17
fence.i
li x10, 2415919044
lwu x14, 4(x10)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 61
fence.i
c.nop
fcvt.s.lu f20, x13, dyn
csrrs x15, fflags, x0
li x15, 2114701201670243256
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, time, x15
sub x15, x16, x16
li x14, 7347295222142863746
csrrw x20, time, x14
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
fdiv.d f19, f15, f15, rmm
csrrs x14, fflags, x0
fadd.d f13, f13, f20, dyn
csrrs x18, fflags, x0
li x2, 2415919063
c.swsp x14, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x19, fflags, x0
fminm.d f17, f14, f13
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x9)
fminm.s f20, f18, f20
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 3
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 14
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 15(x8)
ori x14, x15, -1246
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 21
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
or x17, x16, x16
fmaxm.d f19, f13, f16
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rne
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x16, f14, rtz
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
rem x16, x16, x17
fmin.s f17, f18, f15
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x16
mulhu x17, x13, x16
c.ebreak
li x13, -6413720468323050578
csrrc x20, mtval, x13
li x19, -1696181818434423615
csrrc x18, mscratch, x19
subw x18, x15, x13
fmaxm.s f18, f17, f13
csrrs x13, fflags, x0
fadd.d f15, f16, f16, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x19, f15, rdn
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x16
fround.d f20, f19, rne
csrrs x13, fflags, x0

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