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
li x13, 0x429d7c622c1120e9
li x14, 0x58bbf428602ab5b
li x15, 0x45b860168fa38363
li x16, 0xd40c6c9474992339
li x17, 0xa5155951e52609df
li x18, 0xd6717577051b7202
li x19, 0x62b711589f0e610a
li x20, 0x838e2c7f130a8c4b
li x8, 0x10a4bf0766ec015b
fmv.d.x f13, x8
li x8, 0xc89b166f92f9791a
fmv.d.x f14, x8
li x8, 0xacf82be79ca96f93
fmv.d.x f15, x8
li x8, 0x806954f0cbce809c
fmv.d.x f16, x8
li x8, 0xfebd2f98f4ad86aa
fmv.d.x f17, x8
li x8, 0x76ab66274a16b26c
fmv.d.x f18, x8
li x8, 0xc87d4401faebfa9d
fmv.d.x f19, x8
li x8, 0xff79fde222e6ffec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x29fa2d0b42527b23
sd x10, 0(x9)
li x10, 0x725c9601dcc716c9
sd x10, 8(x9)
li x10, 0x90b7ebdf22928636
sd x10, 16(x9)
li x10, 0xf296034b732785f1
sd x10, 24(x9)
li x10, 0x9ea0c8a9f00040ff
sd x10, 32(x9)
li x10, 0x868d40c590757281
sd x10, 40(x9)
li x10, 0x1f957aa3522bcd66
sd x10, 48(x9)
li x10, 0x1d245f1f06490963
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
fence.i
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 12
li x9, 2415919058
fsd f17, 13(x9)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
divuw x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x18, x20, x19
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x20, fflags, x0
fsgnjx.d f15, f14, f15
csrrs x18, fflags, x0
remw x20, x20, x14
li x2, 2415919032
c.swsp x20, 0(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x17, x20
li x11, 2415919060
c.sd x13, 8(x11)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 20
fcvt.w.d x18, f13, dyn
csrrs x19, fflags, x0
c.addiw x15, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x16, -1651
fmaxm.d f17, f16, f17
csrrs x16, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.w f15, x13, rne
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x13
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x13
froundnx.d f13, f18, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919070
c.swsp x13, 4(sp)
fcvt.d.l f14, x20, dyn
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x16
srlw x14, x15, x18
fence.i
fsgnjn.s f14, f17, f18
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x18
fmax.s f16, f14, f19
csrrs x17, fflags, x0
li x13, 5330810236296737697
csrrs x18, time, x13
c.addi x15, 13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x15, x15
csrrsi x14, fcsr, 2
fsgnjx.d f15, f18, f14
csrrs x20, fflags, x0
fence.i
fsgnj.s f14, f18, f16
csrrs x14, fflags, x0
flt.d x15, f13, f17
csrrs x20, fflags, x0
li x2, 2415919070
c.ldsp x13, 16(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 25
fcvt.d.w f15, x13
csrrs x20, fflags, x0
remu x19, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 96518600 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3121687008 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f13, x20, rtz
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x16, x13, x20
feq.s x15, f15, f15
csrrs x19, fflags, x0
li x12, 2415919048
c.sw x14, 4(x12)
slli x19, x17, 27
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.d f20, f13, rup
csrrs x18, fflags, x0
mulh x13, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mul x19, x20, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x17, 1473
fence.i
fadd.s f14, f17, f14, rdn
csrrs x16, fflags, x0
fence.i
fsqrt.d f18, f13, dyn
csrrs x18, fflags, x0
fmaxm.d f16, f18, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence r, irw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup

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