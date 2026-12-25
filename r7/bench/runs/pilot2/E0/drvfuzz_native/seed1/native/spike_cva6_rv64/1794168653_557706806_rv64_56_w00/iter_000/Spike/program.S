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
li x13, 0xed1224aa42814b39
li x14, 0xcc74983c72134a02
li x15, 0x5a2ef3764da74f53
li x16, 0x919354f8d5a57a7e
li x17, 0x7060837377c4414e
li x18, 0x20c6a8b9a7377007
li x19, 0x263cfc184710be02
li x20, 0x229ffd2063b301b3
li x8, 0xa2df812aa9ba715f
fmv.d.x f13, x8
li x8, 0x8aee98401612f585
fmv.d.x f14, x8
li x8, 0xd611266d64af2199
fmv.d.x f15, x8
li x8, 0x919ea519bf05175f
fmv.d.x f16, x8
li x8, 0xf5ca8b0082d16cfb
fmv.d.x f17, x8
li x8, 0x7ebf1982911d5574
fmv.d.x f18, x8
li x8, 0x28d87e8f4f3877f1
fmv.d.x f19, x8
li x8, 0x6d1e4268c091122f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89ad31a7c053cb99
sd x10, 0(x9)
li x10, 0xd1d83ed3bc4839ab
sd x10, 8(x9)
li x10, 0xb397ae45eca82807
sd x10, 16(x9)
li x10, 0xe322c8af1b850821
sd x10, 24(x9)
li x10, 0x58c9e519b0bcfd0b
sd x10, 32(x9)
li x10, 0x2bf85e4d91c1d57c
sd x10, 40(x9)
li x10, 0x60624f4b5facf10f
sd x10, 48(x9)
li x10, 0x68785360352a2f81
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x19, f13, rtz
csrrs x13, fflags, x0
srliw x19, x18, 0
mulhu x16, x15, x16
fmv.w.x f18, x17
csrrs x20, fflags, x0
li x2, 2415919065
c.sdsp x19, 8(sp)
c.mv x15, x15
li x20, -4054262214510031965
csrrc x18, mtval2, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x14
add x19, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.lui x13, 0x1b
fcvt.d.w f19, x13
csrrs x17, fflags, x0
feq.d x13, f20, f20
csrrs x19, fflags, x0
mulhsu x17, x13, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x19
fence.i
fleq.d x15, f14, f14
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x15, fflags, x0
remw x17, x17, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x17, 38
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 3481586675679656567
csrrc x18, dscratch1, x17
li x2, 2415919052
c.sdsp x19, 8(sp)
fence.i
fence.i
fence.i
li x9, 2415919032
sd x18, 10(x9)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8610027539622314595 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8414406509533979615 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 23
fcvt.d.w f15, x15
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x15
lui x14, 901120
sra x20, x15, x16
c.li x15, 9
fsgnjn.s f16, f17, f19
csrrs x19, fflags, x0
fadd.s f19, f19, f17, rmm
csrrs x13, fflags, x0
fminm.s f15, f14, f14
csrrs x16, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 10(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fcvt.l.s x17, f13, dyn
csrrs x14, fflags, x0
fminm.d f13, f14, f14
csrrs x14, fflags, x0
fcvt.w.d x13, f19, dyn
csrrs x17, fflags, x0
fsgnjn.d f13, f14, f14
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x12, 2415919062
lb x18, 12(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x15
fsqrt.d f14, f15, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x14, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, rne
csrrs x18, fflags, x0
div x20, x15, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
xori x17, x16, 760
li x12, 2415919070
fsw f16, 1(x12)
csrrs x18, fflags, x0
fcvt.l.s x17, f15, rup
csrrs x15, fflags, x0
fence iorw, w
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 33
div x13, x17, x17
li x11, 2415919062
fsw f15, 2(x11)
csrrs x20, fflags, x0
fminm.d f13, f13, f15
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
sll x13, x17, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x14
mulhu x19, x20, x13
fleq.s x15, f16, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f14, f17, f20, rmm
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x15, fflags, x0
fcvt.s.d f20, f15, dyn
csrrs x18, fflags, x0
fnmsub.s f18, f13, f20, f17, dyn
csrrs x18, fflags, x0
fence.i
c.or x13, x15
csrrsi x16, dscratch0, 5
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 11
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x16, x18
li x19, -1977349039019949022
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x19
sub x16, x17, x16
c.lui x16, 0xfffe7
fclass.s x19, f20
csrrs x13, fflags, x0
li x10, 2415919036
fsd f14, 4(x10)
csrrs x17, fflags, x0
c.slli x14, 55
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x16, fflags, x0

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