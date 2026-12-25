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
li x13, 0x97caa6171627262
li x14, 0x4a147ad52916c920
li x15, 0x78c39efcb249c660
li x16, 0x6e3c3a3279046daa
li x17, 0x11818f85dd14a50d
li x18, 0x56d7e818db8621db
li x19, 0x9e7e87576184a87c
li x20, 0xd5ab2e1b1a0be01
li x8, 0x6d68e3fa75d91e53
fmv.d.x f13, x8
li x8, 0x8e96299b3276f22c
fmv.d.x f14, x8
li x8, 0x75eccd7fa1080ab3
fmv.d.x f15, x8
li x8, 0xa2b35bde5bec3040
fmv.d.x f16, x8
li x8, 0x2be9e84d719c51db
fmv.d.x f17, x8
li x8, 0x6aaa346341aecc88
fmv.d.x f18, x8
li x8, 0x5f79f7bdaed72d6c
fmv.d.x f19, x8
li x8, 0xf71803576fba89b2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x558912c05eaca497
sd x10, 0(x9)
li x10, 0xea6eada99e95988e
sd x10, 8(x9)
li x10, 0xa0b9c1e39b289c52
sd x10, 16(x9)
li x10, 0xae1e2c5bca8e463
sd x10, 24(x9)
li x10, 0xc666134edbe9e243
sd x10, 32(x9)
li x10, 0xafdc335592b1c357
sd x10, 40(x9)
li x10, 0xd830fd8f7bff8fa7
sd x10, 48(x9)
li x10, 0xc69488649a9034f9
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
feq.d x15, f13, f17
csrrs x20, fflags, x0
or x14, x17, x17
fmsub.d f16, f18, f14, f19, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x15, x18
li x12, 2415919056
fld f13, 9(x12)
csrrs x19, fflags, x0
li x8, 2415919070
fsd f15, 14(x8)
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x20
divu x18, x16, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.lu f14, x17, dyn
csrrs x14, fflags, x0
fmaxm.s f20, f13, f19
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x20, x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x13, f13, f13
csrrs x16, fflags, x0
fsqrt.s f18, f19, dyn
csrrs x13, fflags, x0
remu x17, x13, x16
fsgnjn.d f18, f14, f15
csrrs x20, fflags, x0
froundnx.s f13, f14, rup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 14
c.andi x13, 13
c.li x17, -6
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
fsgnj.d f13, f14, f13
csrrs x18, fflags, x0
rem x18, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2680906882 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 48314241 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x18, cycle, 18
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 9(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x19
add x19, x13, x17
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 1(x11)
fcvt.w.s x15, f14, rne
csrrs x19, fflags, x0
addi x20, x19, -1664
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x18
fence.i
fleq.s x18, f17, f14
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.s x17, f19, dyn
csrrs x15, fflags, x0
fle.d x14, f13, f13
csrrs x16, fflags, x0
li x20, -9223372036854775777
csrrs x16, mcause, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919060
c.lw x14, 4(x9)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2600374586 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919037
c.lwsp x14, 0(sp)
feq.s x20, f16, f20
csrrs x15, fflags, x0
c.nop
c.addi x14, -24
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
fmadd.d f20, f18, f20, f17, rdn
csrrs x16, fflags, x0
fence.i
c.srli x15, 2
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x14, x19
li x12, 2415919043
sb x17, 0(x12)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x18
fcvt.wu.s x16, f19, rmm
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x14
fmaxm.s f17, f16, f14
csrrs x16, fflags, x0
fsgnj.s f13, f17, f17
csrrs x15, fflags, x0
fli.d f15, 65536.0
csrrs x18, fflags, x0
fence iow, r
c.add x14, x15
subw x15, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
addi x15, x18, -1424
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x18, x14, x16
srlw x15, x19, x20
sll x14, x17, x16
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2441959920415728274 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -5889419128617487338 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fdiv.s f13, f20, f17, rdn
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x20
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
c.mv x18, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 35
fence.i
li x10, 2415919046
fsd f20, 9(x10)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup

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