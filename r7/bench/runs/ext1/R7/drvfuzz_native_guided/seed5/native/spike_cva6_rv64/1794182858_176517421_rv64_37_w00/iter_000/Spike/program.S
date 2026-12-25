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
li x13, 0x60c1108ea90f837b
li x14, 0x54a3e7586d3f99b3
li x15, 0xd7b16f534d91edee
li x16, 0xab7c1619f537174b
li x17, 0x718c05a6183f9df9
li x18, 0xaf85e68c4b5cbdc7
li x19, 0xe903e67dd2af2520
li x20, 0x272b8748aeb1fbff
li x8, 0x978439fae419b3f3
fmv.d.x f13, x8
li x8, 0x7518b6786ec0e347
fmv.d.x f14, x8
li x8, 0xa026d2eb11271818
fmv.d.x f15, x8
li x8, 0xa0b2ae73e435530f
fmv.d.x f16, x8
li x8, 0x787fa9ae1ab2c01f
fmv.d.x f17, x8
li x8, 0x3abd11d1da826bfb
fmv.d.x f18, x8
li x8, 0x9a9a9a3ea661e10b
fmv.d.x f19, x8
li x8, 0x1823da2ead164c5c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2ad7935bb814dd7
sd x10, 0(x9)
li x10, 0x9b6af04bfcfb5259
sd x10, 8(x9)
li x10, 0xc25d9a2bb7993a94
sd x10, 16(x9)
li x10, 0xdc9c99f5ba21bc5a
sd x10, 24(x9)
li x10, 0x1ad9103b8a3405bd
sd x10, 32(x9)
li x10, 0x365b8940e8aace01
sd x10, 40(x9)
li x10, 0x78b2feb8fb3040eb
sd x10, 48(x9)
li x10, 0x9c337c5f948fc8c9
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
c.or x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, dyn
csrrs x20, fflags, x0
li x2, 2415919070
c.ldsp x15, 0(sp)
li x19, 8406307752581309997
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch1, x19
c.add x20, x17
divw x16, x19, x13
fmaxm.d f18, f20, f18
csrrs x19, fflags, x0
li x17, 3149453071852679070
csrrc x16, time, x17
fence.tso
fmaxm.d f13, f18, f18
csrrs x16, fflags, x0
divu x14, x20, x16
mulw x19, x14, x17
li x11, 2415919062
lb x17, 16(x11)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 4(x8)
fsgnj.s f20, f14, f17
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x17, x18, x20
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 12(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x9, 2415919053
lhu x17, 10(x9)
fnmadd.d f15, f20, f15, f15, rne
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f19, f16, f14
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f15, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x17, x15, x15
fmaxm.d f18, f19, f17
csrrs x20, fflags, x0
fence.i
addw x18, x16, x14
li x12, 2415919057
ld x20, 3(x12)
divw x13, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f17, x17, rtz
csrrs x20, fflags, x0
fadd.d f16, f14, f16, rdn
csrrs x16, fflags, x0
rem x20, x16, x20
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.nop
froundnx.d f17, f16, rmm
csrrs x19, fflags, x0
fltq.s x17, f18, f16
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 14
fcvt.d.w f18, x13
csrrs x13, fflags, x0
c.nop
slti x18, x14, -749
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, 17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fcvt.s.w f18, x14, rtz
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 14(x11)
csrrs x18, fflags, x0
fence.i
mul x19, x19, x14
csrrwi x16, dcsr, 22
fmadd.s f13, f14, f13, f18, rtz
csrrs x19, fflags, x0
fence.i
fence.i
mul x15, x19, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
fdiv.s f18, f16, f15, rtz
csrrs x17, fflags, x0
fmadd.s f19, f18, f13, f14, rmm
csrrs x14, fflags, x0
li x2, 2415919065
c.ldsp x13, 16(sp)
c.or x15, x13
fsgnj.d f20, f20, f19
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x9)
fmsub.s f17, f19, f20, f16, rdn
csrrs x20, fflags, x0
sra x19, x17, x17
fle.s x17, f18, f18
csrrs x17, fflags, x0
fmsub.d f19, f13, f18, f15, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x18
li x11, 2415919061
lh x15, 7(x11)
subw x17, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x20, x16, 20
sltiu x17, x13, -724
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x15
fence.i
c.andi x14, -32
fcvt.lu.d x15, f14, dyn
csrrs x17, fflags, x0
li x18, 19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, mcause, x18
li x15, -3698352830911198382
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rmm
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x15
fence.i
srliw x18, x19, 19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
slti x20, x17, -415
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x18, x19, 13
fcvt.w.d x16, f16, rdn
csrrs x20, fflags, x0
fsgnjx.d f16, f17, f16
csrrs x20, fflags, x0
c.sub x15, x13
fence.i
fmul.s f13, f18, f18, dyn
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f20 # Post data-sensitive cleanup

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