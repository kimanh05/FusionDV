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
li x13, 0x87b90fa988067d85
li x14, 0x63a273d639aaf70d
li x15, 0x819b2c1190fba024
li x16, 0xe2f621c1252807c7
li x17, 0x3454c67abd87b3d5
li x18, 0x33cac7008da3fda2
li x19, 0x2380b7c0ccfc776
li x20, 0xe90a0c5d32a22b91
li x8, 0xb8c59c8217c43626
fmv.d.x f13, x8
li x8, 0x1b8ad9ae7e548004
fmv.d.x f14, x8
li x8, 0xb5647ea1a88b834c
fmv.d.x f15, x8
li x8, 0x57ec118f3360e746
fmv.d.x f16, x8
li x8, 0xc06698dd2801b84c
fmv.d.x f17, x8
li x8, 0x38d774e1c7473abf
fmv.d.x f18, x8
li x8, 0xdd89bf98b8cdf8bd
fmv.d.x f19, x8
li x8, 0xbce39da35ca21f24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x58efbd85a8e85a9
sd x10, 0(x9)
li x10, 0x8758a2934cb29fdb
sd x10, 8(x9)
li x10, 0x404d562ff7c4a0f2
sd x10, 16(x9)
li x10, 0x25bd7dc88c3ca0e3
sd x10, 24(x9)
li x10, 0x2d39d7ece1f2a550
sd x10, 32(x9)
li x10, 0xbad697908a9b03e9
sd x10, 40(x9)
li x10, 0x326ea7250a5a4b27
sd x10, 48(x9)
li x10, 0xdd37213acab5ca90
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
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 14(x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x14, 0x1e
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919048
sb x13, 10(x11)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f17, f19, f17
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 6
fsgnjn.d f15, f20, f16
csrrs x13, fflags, x0
c.andi x15, 18
mulw x20, x17, x19
fltq.d x16, f20, f13
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x14, x15
fltq.s x20, f14, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f16, x13, rtz
csrrs x14, fflags, x0
li x12, 2415919041
sw x20, 10(x12)
fminm.d f14, f19, f18
csrrs x19, fflags, x0
fence.i
ori x20, x13, 933
xori x20, x19, -856
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x13, x13, 1572
fmin.s f17, f15, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remu x17, x15, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x17, x17, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x18
li x13, 1073881856
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, dcsr, x13
fnmsub.d f20, f16, f17, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x20, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x18, x18
fdiv.d f14, f20, f14, rup
csrrs x20, fflags, x0
fleq.s x17, f20, f13
csrrs x17, fflags, x0
c.andi x13, -31
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rmm
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x13, x14
add x16, x19, x18
fence.i
divuw x18, x20, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
mul x13, x15, x15
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x19
fcvt.wu.s x20, f15, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x19, x17
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3538664092 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 767851187 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
remu x16, x14, x16
fence.i
c.mv x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 16(x12)
fmul.d f19, f20, f14, dyn
csrrs x13, fflags, x0
fmadd.d f14, f17, f19, f14, dyn
csrrs x17, fflags, x0
srl x16, x19, x13
froundnx.d f17, f13, rup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x19, 972
fence.i
li x13, -8346921842267266079
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch0, x13
fsgnj.d f18, f13, f19
csrrs x15, fflags, x0
and x13, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f17, 128.0
csrrs x17, fflags, x0
li x9, 2415919058
c.sd x14, 16(x9)
li x11, 2415919060
lbu x20, 8(x11)
fnmadd.s f20, f14, f13, f15, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x16, 9171247150786066997
csrrc x17, dscratch0, x16
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x14, x15, 3
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x20, 5
csrrc x20, fflags, x20
fsqrt.d f13, f17, dyn
csrrs x15, fflags, x0
csrrsi x14, cycle, 15
fmaxm.d f14, f13, f13
csrrs x16, fflags, x0
mulhsu x14, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x16, x18
mulhsu x13, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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