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
li x13, 0xfbc5c2c8399f099f
li x14, 0x790617e26f3b280
li x15, 0x11ca03a71c3bfb4f
li x16, 0x438b558804691e1
li x17, 0xea598ba2e5db89c1
li x18, 0x206fc8e694e836eb
li x19, 0xf11ec3a1e7ec6794
li x20, 0x982c3016ddd4c6e6
li x8, 0xf2e662d3611b7c0
fmv.d.x f13, x8
li x8, 0x661c2d7803b1d2ad
fmv.d.x f14, x8
li x8, 0x4aad8f577237c273
fmv.d.x f15, x8
li x8, 0xb4329f9c00c45066
fmv.d.x f16, x8
li x8, 0x68e13e3adeeddc20
fmv.d.x f17, x8
li x8, 0xc4a230641dbacb5d
fmv.d.x f18, x8
li x8, 0x5bb0abdbdda7a3c7
fmv.d.x f19, x8
li x8, 0xf033020d6736ead9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbc7a4aa8f1a1cb11
sd x10, 0(x9)
li x10, 0x4380034a56d5699e
sd x10, 8(x9)
li x10, 0x42a6b2b302a1b212
sd x10, 16(x9)
li x10, 0x13a8ead1ee97a881
sd x10, 24(x9)
li x10, 0x3df634685c3b465d
sd x10, 32(x9)
li x10, 0x4981e578851ebb0e
sd x10, 40(x9)
li x10, 0x99919e4d40f9ca5e
sd x10, 48(x9)
li x10, 0xa2f2732f34d9f397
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
rem x19, x15, x15
divuw x17, x13, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 30
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x15, x13
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x11)
fli.d f15, 128.0
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 13(x11)
fsgnjx.s f17, f15, f20
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x17, x19
fround.d f18, f14, dyn
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, dyn
csrrs x19, fflags, x0
remuw x14, x14, x13
fmsub.s f18, f18, f17, f13, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2064131668854564535 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5018702038912635185 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 36
li x10, 2415919041
fld f18, 1(x10)
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 1(x10)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f15, f15
csrrs x13, fflags, x0
li x12, 2415919067
fld f18, 12(x12)
csrrs x18, fflags, x0
xori x15, x18, -2048
fround.s f14, f16, rup
csrrs x13, fflags, x0
fence.i
li x15, 7627229583994342983
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, mscratch, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x20
fmul.d f20, f14, f18, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
fmv.w.x f13, x17
csrrs x15, fflags, x0
sraw x16, x18, x13
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 5(x11)
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x20, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x13
fnmsub.s f17, f18, f20, f16, rmm
csrrs x15, fflags, x0
fli.s f19, 0x1.0p-16
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x16, x16, 595
li x9, 2415919047
fld f18, 0(x9)
csrrs x18, fflags, x0
li x10, 2415919050
sw x16, 4(x10)
c.lui x18, 0x19
div x14, x16, x18
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 10(x11)
csrrs x15, fflags, x0
li x9, 2415919063
ld x15, 6(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraw x14, x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8332919467357712873 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1875066598086796894 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
c.xor x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
mulw x15, x16, x14
rem x18, x17, x13
li x2, 2415919060
c.swsp x20, 12(sp)
c.li x20, 20
addi x19, x15, -745
fadd.s f16, f16, f14, rmm
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x16, fflags, x0
fltq.d x19, f14, f20
csrrs x17, fflags, x0
fnmsub.s f14, f19, f19, f15, rne
csrrs x18, fflags, x0
xor x16, x15, x13
mul x18, x13, x20
feq.d x13, f14, f13
csrrs x18, fflags, x0
fence.i
fdiv.d f17, f13, f20, rup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919068
c.lw x15, 8(x12)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 7(x10)
fence.i
fence.i
c.sub x14, x13
mulhsu x18, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f17, f20, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x17, x13, x16
divu x17, x15, x20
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