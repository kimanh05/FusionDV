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
li x13, 0x992315467dcc0db8
li x14, 0x5d14f0636ca261f0
li x15, 0xd4475aaa5c71d4a3
li x16, 0x76550d586f96c806
li x17, 0x95ade016628b5583
li x18, 0x1e18a29449332c99
li x19, 0x714af079ad2a0967
li x20, 0x2bff6e0a6adf07ab
li x8, 0x5a467e622173f082
fmv.d.x f13, x8
li x8, 0xfe12b974dc7b5b9b
fmv.d.x f14, x8
li x8, 0xcfdf81e8a4f51aaa
fmv.d.x f15, x8
li x8, 0xa582e656f11b9023
fmv.d.x f16, x8
li x8, 0xacb0bdefb65281f4
fmv.d.x f17, x8
li x8, 0x6a5e803abaa203fc
fmv.d.x f18, x8
li x8, 0xd2bab628b54c561b
fmv.d.x f19, x8
li x8, 0x8086fc22aa72b4c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe65bdeb427175aa8
sd x10, 0(x9)
li x10, 0xe2bffb35e3285e30
sd x10, 8(x9)
li x10, 0xf27af375f70ec5d6
sd x10, 16(x9)
li x10, 0x9dc88644d73cd46a
sd x10, 24(x9)
li x10, 0xe67de2b3900cba5d
sd x10, 32(x9)
li x10, 0x4d8a8abfe3ddf0a2
sd x10, 40(x9)
li x10, 0xd75d97840b21625c
sd x10, 48(x9)
li x10, 0xd1516c7b1334b5c3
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
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x20, 4
csrrci x20, dscratch0, 7
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x9, 2415919043
c.sw x14, 12(x9)
c.mv x13, x17
xori x14, x20, 1012
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fence.i
fdiv.d f18, f20, f15, rmm
csrrs x16, fflags, x0
fence io, rw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f17, f18, f13
csrrs x13, fflags, x0
remw x19, x20, x15
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 4(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x18, x13, -1603
divw x19, x16, x16
fence o, r
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x15
feq.s x20, f13, f13
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x13, fflags, x0
li x16, 431904667765219570
csrrc x18, mtval2, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x18, x20
c.subw x13, x14
fence.i
fltq.s x15, f14, f18
csrrs x18, fflags, x0
c.and x13, x13
fcvt.w.s x15, f18, dyn
csrrs x17, fflags, x0
divw x18, x17, x16
fadd.d f17, f13, f15, rup
csrrs x20, fflags, x0
fence.i
fmv.w.x f20, x20
csrrs x17, fflags, x0
fsgnjx.d f15, f20, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rtz
csrrs x15, fflags, x0
fcvt.s.d f20, f20, rmm
csrrs x13, fflags, x0
fmul.d f15, f19, f13, rup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 54
fminm.d f13, f18, f18
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x14, x18, x15
fsgnj.d f17, f19, f19
csrrs x14, fflags, x0
divw x14, x17, x14
li x2, 2415919048
c.swsp x17, 8(sp)
li x11, 2415919065
fsd f13, 12(x11)
csrrs x18, fflags, x0
fleq.d x19, f19, f17
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, dyn
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x15
fmadd.s f13, f17, f20, f15, dyn
csrrs x15, fflags, x0
fence.i
mulhsu x13, x16, x20
fmax.s f17, f19, f16
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 11
rem x19, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f14, f19, f15, dyn
csrrs x19, fflags, x0
fmaxm.d f20, f14, f19
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f15, f19, f17, f18, dyn
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x13, x16, x15
fcvt.s.w f13, x13, rne
csrrs x18, fflags, x0
fence.i
fmv.d.x f16, x13
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fmadd.s f16, f20, f14, f14, rtz
csrrs x17, fflags, x0
mulh x15, x17, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
fcvt.lu.d x14, f18, rtz
csrrs x18, fflags, x0
fcvt.s.lu f19, x16, rup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x17, f13, rne
csrrs x20, fflags, x0
li x14, 600619745934357596
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x13
srl x14, x16, x17
fnmsub.s f13, f13, f16, f18, rmm
csrrs x16, fflags, x0
fence.i
li x20, 4857294103205644999
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval2, x20
li x2, 2415919048
c.sdsp x14, 0(sp)
fnmsub.s f18, f13, f15, f14, dyn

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