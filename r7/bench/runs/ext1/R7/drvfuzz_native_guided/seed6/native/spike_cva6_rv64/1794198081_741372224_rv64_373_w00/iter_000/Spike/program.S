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
li x13, 0x73a313889ef4223
li x14, 0xf742eef3ab539d81
li x15, 0xc0611871d5df670e
li x16, 0x6b2bae0d122fdf03
li x17, 0x3b44d0b323f73559
li x18, 0x75ece971c7b148ac
li x19, 0xf0692c7c4f8c1426
li x20, 0xd3bd89b9f0be2f39
li x8, 0xb53c48728eaf054d
fmv.d.x f13, x8
li x8, 0x41d7281e9a2f0edd
fmv.d.x f14, x8
li x8, 0x1c8cfddfdea84a17
fmv.d.x f15, x8
li x8, 0x3dd1c739a6896f58
fmv.d.x f16, x8
li x8, 0x4a8c4e073e81ec53
fmv.d.x f17, x8
li x8, 0x5cdeaf7153a3e7b1
fmv.d.x f18, x8
li x8, 0x4e0608100bdc13d4
fmv.d.x f19, x8
li x8, 0xe4c4893a36824b6c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b5c9243d94b6865
sd x10, 0(x9)
li x10, 0x96f1a05bce9f0479
sd x10, 8(x9)
li x10, 0x662d5a9f4d69e141
sd x10, 16(x9)
li x10, 0x881efbbd449ae032
sd x10, 24(x9)
li x10, 0xbb3bfbdc4222f13a
sd x10, 32(x9)
li x10, 0x1c056e9106762dc9
sd x10, 40(x9)
li x10, 0xffeda9f851957649
sd x10, 48(x9)
li x10, 0xc5bd3740502b23ac
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x19, x17, x16
fcvt.wu.d x13, f13, dyn
csrrs x17, fflags, x0
c.or x15, x15
mulhsu x17, x20, x15
li x18, -1225603447479378690
csrrc x15, dscratch1, x18
fcvtmod.w.d x16, f15, rtz
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rmm
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x14
c.mv x19, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x14, f19, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1674103362 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 575257482 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0x8
fence.i
fsgnjn.d f13, f18, f20
csrrs x13, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x20, dpc, 2
fsgnj.d f16, f19, f14
csrrs x20, fflags, x0
fsqrt.s f14, f16, dyn
csrrs x17, fflags, x0
fence.i
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 10(x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.s f14, 256.0
csrrs x17, fflags, x0
fence.i
fcvt.l.s x14, f15, dyn
csrrs x13, fflags, x0
fcvtmod.w.d x19, f18, rtz
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x16
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 2(x11)
mulh x19, x18, x20
fnmsub.s f16, f14, f13, f17, rdn
csrrs x17, fflags, x0
subw x18, x17, x14
fadd.d f13, f17, f13, rdn
csrrs x15, fflags, x0
mulw x16, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fsgnjx.s f15, f17, f18
csrrs x13, fflags, x0
feq.s x20, f18, f18
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -16
fmul.s f20, f15, f15, rne
csrrs x13, fflags, x0
mulw x18, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x13
fsgnjx.s f20, f18, f13
csrrs x15, fflags, x0
li x11, 2415919047
sh x19, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 61
c.slli x17, 30
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 4(x9)
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 1120
rem x16, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x17, -1401
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x13, x20
li x11, 2415919065
fld f14, 12(x11)
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fminm.d f13, f18, f17
csrrs x14, fflags, x0
fminm.d f16, f13, f15
csrrs x20, fflags, x0
fcvt.lu.d x19, f19, rdn
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 16(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -24
fdiv.s f14, f17, f15, rup
csrrs x17, fflags, x0
fminm.s f17, f17, f14
csrrs x15, fflags, x0
divu x13, x18, x19
sra x20, x14, x13
andi x20, x13, 1832
csrrsi x19, dcsr, 29
fsqrt.s f16, f15, rtz
csrrs x17, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
slti x20, x16, 1510
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
li x8, 2415919060
lbu x18, 9(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x17
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x20, x16
fence.i
fadd.d f16, f19, f17, rdn
csrrs x18, fflags, x0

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