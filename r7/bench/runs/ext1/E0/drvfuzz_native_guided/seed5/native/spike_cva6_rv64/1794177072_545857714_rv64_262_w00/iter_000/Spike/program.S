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
li x13, 0xa8e03468349bc716
li x14, 0x3879e28ac83ea397
li x15, 0x47b8f2878351cc58
li x16, 0xd5c5c8044bf118ae
li x17, 0xab87ee50f688751b
li x18, 0x51a71309470c9fb
li x19, 0x2225f1b14ff993b5
li x20, 0x48b7974a789aaea1
li x8, 0xd93e8d451c42191a
fmv.d.x f13, x8
li x8, 0xa3e9e0e6cbe399fc
fmv.d.x f14, x8
li x8, 0x355bae7ce65cc089
fmv.d.x f15, x8
li x8, 0xf88af498ab49af15
fmv.d.x f16, x8
li x8, 0xd844eb46d9542e6
fmv.d.x f17, x8
li x8, 0x3e5cae39c8765757
fmv.d.x f18, x8
li x8, 0xd1d264ed79ab5595
fmv.d.x f19, x8
li x8, 0x99f88ee7fc98fbf8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec483099e558b55d
sd x10, 0(x9)
li x10, 0x58dfbfac70b368f9
sd x10, 8(x9)
li x10, 0x140864b0e196f7f5
sd x10, 16(x9)
li x10, 0x99bc47e4b7554152
sd x10, 24(x9)
li x10, 0x98d40895b3898f2c
sd x10, 32(x9)
li x10, 0xdd1001c41761a5a5
sd x10, 40(x9)
li x10, 0xeee574a92605201
sd x10, 48(x9)
li x10, 0x62c1fac9e1acb1d9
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
fli.s f18, 4.0
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 10(x10)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 5(x12)
fminm.s f13, f18, f15
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
li x10, 2415919065
lw x20, 15(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x14, x13
fence.tso
fsgnjn.d f16, f17, f18
csrrs x16, fflags, x0
fence.i
fnmadd.s f15, f18, f19, f19, rup
csrrs x17, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rtz
csrrs x17, fflags, x0
mul x14, x16, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x19
fcvt.s.l f13, x14, rtz
csrrs x20, fflags, x0
rem x14, x16, x16
fltq.s x15, f15, f16
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x14, x14, x19
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 6(x12)
divu x15, x14, x20
divu x13, x18, x18
fmv.d.x f15, x14
csrrs x13, fflags, x0
fnmsub.d f20, f18, f13, f20, rup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 16
fclass.d x19, f13
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fence.i
flt.d x14, f18, f16
csrrs x18, fflags, x0
fleq.d x20, f16, f20
csrrs x20, fflags, x0
c.and x14, x14
fclass.s x20, f13
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x19, f14, f19
csrrs x17, fflags, x0
rem x18, x20, x16
fleq.s x14, f20, f14
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x18
addi x19, x17, 1594
li x9, 2415919037
lbu x14, 8(x9)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 15(x9)
li x17, 6
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrc x13, fflags, x17
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 474341254406250102 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4884768846822795860 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x16, f19
csrrs x20, fflags, x0
fsub.d f13, f17, f15, rne
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 0(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x17, x14, 942
remu x14, x20, x17
fmul.d f18, f20, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x12)
csrrs x14, fflags, x0
fround.d f15, f17, rne
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x19
fcvt.s.wu f19, x14, rmm
csrrs x14, fflags, x0
fclass.d x13, f18
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x18
c.li x15, 28
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2080192161050260612
csrrc x19, dscratch0, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x17, 1794
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
andi x19, x16, -280
slti x18, x13, 2031
mul x18, x16, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 2(x8)
fence.i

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