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
li x13, 0xadc0381fec1b50b1
li x14, 0xb690adf588471362
li x15, 0x7ad6befc226e0fc1
li x16, 0xb1963db7851e5203
li x17, 0xb6ddda020aa3f4fc
li x18, 0xf7b0a46ee474959e
li x19, 0x9b74d61a21e14c0b
li x20, 0xdd8e7c0354a0e803
li x8, 0xefcadf1aeefbe7df
fmv.d.x f13, x8
li x8, 0x3bdade760797565a
fmv.d.x f14, x8
li x8, 0xc53a74c55426a312
fmv.d.x f15, x8
li x8, 0x1f560eedb2b9bbc9
fmv.d.x f16, x8
li x8, 0x6966943b26e80d95
fmv.d.x f17, x8
li x8, 0xc7a17ed33009f06c
fmv.d.x f18, x8
li x8, 0x39a3b331be9003fb
fmv.d.x f19, x8
li x8, 0x88bfe90a7a7ebbcc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x38bf3537a8cf320
sd x10, 0(x9)
li x10, 0xf3722faa9e158403
sd x10, 8(x9)
li x10, 0x6dbde9f68a92ac81
sd x10, 16(x9)
li x10, 0x74523c2e4ffb97c0
sd x10, 24(x9)
li x10, 0xab492646bb24f3bd
sd x10, 32(x9)
li x10, 0xeea259819a0bfb5a
sd x10, 40(x9)
li x10, 0x8e80b724b1eb2a5f
sd x10, 48(x9)
li x10, 0x6b616db1bb0262b9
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
fmv.d.x f19, x20
csrrs x18, fflags, x0
divu x13, x15, x16
li x15, 15
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x15
fmin.s f14, f13, f20
csrrs x16, fflags, x0
fcvt.d.wu f15, x15
csrrs x14, fflags, x0
sub x17, x15, x17
mulhu x14, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2239670160 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
fmadd.s f13, f13, f14, f19, rtz
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x16
fence.i
addiw x14, x15, -844
li x10, 2415919039
c.ld x15, 16(x10)
fence.i
fclass.s x13, f14
csrrs x20, fflags, x0
fnmsub.s f18, f14, f18, f15, rne
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
mulw x17, x18, x17
li x19, 17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x17, fflags, x19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
feq.d x13, f14, f19
csrrs x18, fflags, x0
flt.d x15, f16, f14
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 13(x8)
c.xor x15, x15
divuw x16, x13, x15
fle.s x17, f20, f17
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 4(x10)
divuw x20, x19, x19
csrrwi x15, frm, 21
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrsi x14, mtval2, 1
fcvt.w.s x19, f14, rtz
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x18, 2
li x2, 2415919040
c.sdsp x19, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 29
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rdn
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 9(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x13, -1948
li x19, 8483584281601272165
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x19
li x12, 2415919067
fsw f15, 12(x12)
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x12, 2415919051
sd x14, 8(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3790642402568564267 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4783472247709756046 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.d x17, f16, rup
csrrs x19, fflags, x0
c.add x17, x17
fcvt.wu.s x14, f17, rne
csrrs x13, fflags, x0
fsqrt.s f13, f15, rdn
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x15, 60
mulw x14, x20, x19
fence.i
feq.s x16, f14, f18
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x18
fleq.s x20, f19, f14
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 28
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x16, x13, x15
fnmsub.d f14, f17, f18, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8666641833933933119 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8817909606136399669 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 13(x11)
li x20, 8581786195494849460
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x19, dpc, x20
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x17
slliw x17, x16, 26
addiw x14, x16, -1802
fnmsub.s f13, f20, f19, f16, rne
csrrs x15, fflags, x0
c.nop
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x15, x16, -1475
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x20
fminm.s f13, f20, f15
csrrs x16, fflags, x0
mul x18, x19, x16
fsqrt.d f16, f17, dyn
csrrs x19, fflags, x0
divu x18, x17, x18
li x12, 2415919055
sd x16, 6(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f14 # Post data-sensitive cleanup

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