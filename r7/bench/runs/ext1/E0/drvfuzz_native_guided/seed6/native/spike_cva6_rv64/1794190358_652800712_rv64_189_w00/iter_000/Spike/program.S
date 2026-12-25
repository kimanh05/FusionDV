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
li x13, 0x4c223444e4c09a88
li x14, 0x5e8136331e626848
li x15, 0xf0d0358e1dacc61f
li x16, 0x7bd64d89486dda90
li x17, 0x2706a6df2936f597
li x18, 0x17408f19c056ec97
li x19, 0x6d0b4b191516fce1
li x20, 0x862c32548db125a7
li x8, 0x392e14e7d25918b2
fmv.d.x f13, x8
li x8, 0x6833273c28ee1f0a
fmv.d.x f14, x8
li x8, 0x507fd2275b29f9cf
fmv.d.x f15, x8
li x8, 0xac601628ab3bbdd2
fmv.d.x f16, x8
li x8, 0xbc7c0ba39d7fb492
fmv.d.x f17, x8
li x8, 0x39d3750a065d3d7b
fmv.d.x f18, x8
li x8, 0x5f36e104257ec580
fmv.d.x f19, x8
li x8, 0xc17155a7935ca3ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x265dac738e327628
sd x10, 0(x9)
li x10, 0x355a8a6191b08db9
sd x10, 8(x9)
li x10, 0xa0aba7cfcac44f4d
sd x10, 16(x9)
li x10, 0x7c6ba5427a3ff87c
sd x10, 24(x9)
li x10, 0xc6895c5c740fc284
sd x10, 32(x9)
li x10, 0xd8df8b4433794903
sd x10, 40(x9)
li x10, 0x4fec73d70ee9e05a
sd x10, 48(x9)
li x10, 0x27d6774363910897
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
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x15
fcvt.lu.d x14, f18, dyn
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rup
csrrs x16, fflags, x0
li x10, 2415919040
lhu x20, 15(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x19, fflags, x0
sra x19, x19, x20
fence.i
fdiv.s f19, f15, f15, rtz
csrrs x20, fflags, x0
fence.i
fminm.d f19, f14, f16
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x18, 415
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x16, x17, x17
fleq.s x16, f19, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f14, f13, f13
csrrs x14, fflags, x0
fnmsub.d f17, f18, f17, f20, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x14, time, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x17, 0xffff9
li x11, 2415919052
lh x16, 8(x11)
fence.i
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x13
li x12, 2415919071
c.ld x13, 16(x12)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x18
fminm.d f16, f14, f16
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rmm
csrrs x17, fflags, x0
csrrci x16, dcsr, 11
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x18, x13
addi x16, x13, 1155
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x15, x13
li x11, 2415919034
lbu x13, 4(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x20, fflags, x0
sltu x16, x18, x13
li x10, 2415919041
c.ld x13, 16(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rne
csrrs x19, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x17
fsqrt.s f20, f19, dyn
csrrs x20, fflags, x0
fmul.d f20, f15, f16, rne
csrrs x15, fflags, x0
sllw x16, x18, x17
fltq.s x14, f16, f18
csrrs x13, fflags, x0
fcvt.lu.s x14, f13, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -4375541379004996523
csrrw x18, mtval2, x19
csrrci x18, instret, 15
fsqrt.d f17, f15, rup
csrrs x13, fflags, x0
fence.i
fcvt.d.w f14, x15
csrrs x18, fflags, x0
remu x17, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x17
fence.i
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f18, f14, f20
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x16
fcvt.s.lu f17, x20, rtz
csrrs x13, fflags, x0
fcvt.lu.s x13, f13, dyn
csrrs x19, fflags, x0
c.add x19, x20
fnmadd.s f16, f13, f13, f19, rdn
csrrs x15, fflags, x0
fcvt.d.wu f15, x13
csrrs x13, fflags, x0
c.mv x15, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 7
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
fsqrt.s f19, f14, dyn
csrrs x18, fflags, x0
flt.s x13, f13, f13
csrrs x18, fflags, x0
andi x17, x20, -1810
divw x20, x13, x14
fltq.s x15, f20, f17
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 29
li x10, 2415919072
c.sw x15, 4(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f13, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x17
c.addi16sp sp, 16
sraiw x13, x20, 8
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rup
csrrs x15, fflags, x0
c.li x20, -3
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 49
fadd.s f17, f15, f15, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x18
fmv.x.w x18, f20
csrrs x17, fflags, x0
remw x14, x20, x16
c.addiw x14, -25
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x15
mulw x15, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0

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