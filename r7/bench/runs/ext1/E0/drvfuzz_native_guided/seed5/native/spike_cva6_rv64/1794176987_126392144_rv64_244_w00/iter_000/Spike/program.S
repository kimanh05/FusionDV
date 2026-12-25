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
li x13, 0x5a3cc33997c0583d
li x14, 0x65fa54410f9f4519
li x15, 0xfcf5e5006dec63d9
li x16, 0x90609c3c1b771ea3
li x17, 0x5a4b5f5b7ddfa285
li x18, 0x7e56aef70bfc094c
li x19, 0x4a6a158b71e965f
li x20, 0xda73ef7cc3b16cb5
li x8, 0xb53244b02b77d24b
fmv.d.x f13, x8
li x8, 0x7784d1c0ad60b6cf
fmv.d.x f14, x8
li x8, 0x4362ed081d6e1f26
fmv.d.x f15, x8
li x8, 0x5f5143b007881581
fmv.d.x f16, x8
li x8, 0xddb3b48f1268d234
fmv.d.x f17, x8
li x8, 0x86297fb6ab47add5
fmv.d.x f18, x8
li x8, 0xd1414d25d141500c
fmv.d.x f19, x8
li x8, 0x9753e5e4c46319c2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1984eb67944e103
sd x10, 0(x9)
li x10, 0xfc60779470686010
sd x10, 8(x9)
li x10, 0xf5f6f1c2b5501e53
sd x10, 16(x9)
li x10, 0x560912ac06f7e223
sd x10, 24(x9)
li x10, 0x1b9b2384f4662699
sd x10, 32(x9)
li x10, 0x5f8f3c33e6a78f29
sd x10, 40(x9)
li x10, 0x6e088e496c814228
sd x10, 48(x9)
li x10, 0xce0def729a964336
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
mul x16, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x17, x16, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
and x17, x13, x13
fmv.x.d x19, f20
csrrs x19, fflags, x0
remw x18, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x17
c.xor x15, x13
fminm.d f17, f14, f16
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rne
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x15, x15
remw x16, x19, x14
fcvt.w.s x20, f20, rne
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x14
fence.i
fence.i
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 15(x8)
fmadd.s f13, f18, f18, f16, rup
csrrs x16, fflags, x0
flt.d x15, f19, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 30
fleq.d x15, f14, f15
csrrs x20, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 11(x12)
li x2, 2415919065
c.swsp x17, 4(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
flt.s x18, f17, f17
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f14, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2752745616752224859
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, cycle, x18
fmin.s f15, f18, f17
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4370702463233229139 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -6134228654291449361 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 10(x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x10, 2415919043
fld f18, 5(x10)
csrrs x13, fflags, x0
c.srli x14, 24
fltq.s x16, f18, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x17, 26
csrrc x16, mcause, x17
fnmsub.s f20, f14, f15, f15, rtz
csrrs x20, fflags, x0
li x10, 2415919049
lh x18, 12(x10)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x18
li x10, 2415919043
lh x15, 9(x10)
li x2, 2415919050
c.lwsp x15, 12(sp)
fnmadd.s f15, f17, f19, f20, rmm
csrrs x13, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 7
li x10, 2415919054
flw f20, 3(x10)
csrrs x17, fflags, x0
fsgnj.d f14, f13, f13
csrrs x13, fflags, x0
fence r, ir
xori x13, x13, 885
fmv.d.x f15, x14
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 18
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x8)
fcvt.l.s x18, f14, rmm
csrrs x18, fflags, x0
fence.i
remw x13, x15, x13
fadd.s f17, f16, f14, rup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f15, f19, f13
csrrs x13, fflags, x0
li x10, 2415919035
c.sd x14, 16(x10)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 14(x8)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x20
c.addi x19, -1
li x11, 2415919049
lb x16, 0(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x17
c.sub x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x13, x13, x14
and x19, x17, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x13, x15
fcvt.w.d x18, f15, dyn
csrrs x13, fflags, x0
fleq.s x13, f15, f14
csrrs x20, fflags, x0
fence.i
fmul.d f20, f18, f13, rup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x13
li x18, 3234778442961760655
csrrs x17, dscratch0, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 14
fence.i
fsub.d f16, f13, f14, rne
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