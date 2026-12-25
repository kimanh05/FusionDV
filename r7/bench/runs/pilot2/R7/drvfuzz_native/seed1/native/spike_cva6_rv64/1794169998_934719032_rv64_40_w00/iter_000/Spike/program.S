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
li x13, 0xdf04aeded5cf9859
li x14, 0xe377edfb5bfe09df
li x15, 0xb54123a9fc695b49
li x16, 0xb2fd4c02c97da324
li x17, 0x2080c748bc1b9f8e
li x18, 0xd714673160284d3f
li x19, 0xe3d90177df02785e
li x20, 0xdab8bdeceb4d55a7
li x8, 0x360b278e71024032
fmv.d.x f13, x8
li x8, 0x4b818e8431b8ee8
fmv.d.x f14, x8
li x8, 0x6ce4afa2f305fd1f
fmv.d.x f15, x8
li x8, 0xdada9ee2b7d497bb
fmv.d.x f16, x8
li x8, 0xf8088e87e2d2a5e7
fmv.d.x f17, x8
li x8, 0x6e4c45ed3a3c46e2
fmv.d.x f18, x8
li x8, 0x43d19f25b0a31a4e
fmv.d.x f19, x8
li x8, 0x8f882cb3b68f2a96
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcb5537e3f71b6cdb
sd x10, 0(x9)
li x10, 0x450d0fc2fb1e737b
sd x10, 8(x9)
li x10, 0x9bd074b1c73e75ef
sd x10, 16(x9)
li x10, 0xb305d21570699fa9
sd x10, 24(x9)
li x10, 0xa8849fa292d9dcbf
sd x10, 32(x9)
li x10, 0x9ce0196e04c6ee9e
sd x10, 40(x9)
li x10, 0x1cfa82f1d0693d8f
sd x10, 48(x9)
li x10, 0x73534dfb70a2f97d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919059
c.lwsp x14, 8(sp)
slti x16, x15, -1173
li x2, 2415919052
c.swsp x13, 4(sp)
li x2, 2415919032
c.sdsp x17, 16(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x15
fnmadd.d f18, f18, f15, f17, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x14, x14
fminm.d f20, f13, f17
csrrs x14, fflags, x0
csrrsi x13, time, 2
slt x20, x14, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x14, fflags, x0
srl x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
addiw x16, x14, -243
fround.d f18, f17, rtz
csrrs x18, fflags, x0
fsgnj.s f20, f14, f16
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, 7268904305553109708
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, mscratch, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x16, f19
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x16
divuw x14, x18, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rmm
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x13, f20, rmm
csrrs x19, fflags, x0
c.addw x14, x15
xori x17, x13, 1770
fminm.d f20, f14, f15
csrrs x14, fflags, x0
fmv.d.x f18, x18
csrrs x14, fflags, x0
li x2, 2415919044
c.sdsp x13, 16(sp)
fence.i
li x11, 2415919067
fld f13, 4(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x20, 44
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x12)
mul x13, x14, x16
mulw x16, x19, x15
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x14
fmin.d f20, f14, f13
csrrs x16, fflags, x0
li x18, -3202105414842912436
csrrs x19, dpc, x18
sub x14, x13, x19
fcvt.l.s x14, f17, rup
csrrs x20, fflags, x0
li x9, 2415919036
sb x20, 5(x9)
c.nop
subw x16, x20, x19
c.lui x17, 0xfffe3
remuw x19, x19, x15
fminm.d f17, f16, f15
csrrs x18, fflags, x0
fli.s f14, 0.5
csrrs x17, fflags, x0
addw x13, x17, x17
c.addi x17, -18
c.andi x14, 27
fnmadd.s f18, f15, f14, f18, rmm
csrrs x14, fflags, x0
fcvt.s.l f19, x17, dyn
csrrs x14, fflags, x0
li x2, 2415919063
c.swsp x17, 12(sp)
fence.i
fence.i
fence.i
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x14, -1180
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x20, x17, x18
slli x19, x13, 0
fli.s f16, min
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x20, f19, f14
csrrs x19, fflags, x0
flt.s x20, f17, f14
csrrs x19, fflags, x0
fmul.s f14, f15, f13, dyn
csrrs x17, fflags, x0
fltq.s x13, f20, f14
csrrs x13, fflags, x0
li x12, 2415919071
c.sw x15, 16(x12)
fence.i
divw x18, x17, x18
fnmsub.s f13, f18, f15, f15, dyn
csrrs x18, fflags, x0
c.nop
fmin.s f17, f17, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srl x17, x19, x19
divw x19, x19, x17
div x19, x19, x17
csrrwi x13, mtval, 25
slt x13, x19, x20
c.li x17, 16
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rdn
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x18, x15, x13
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
li x17, 3233098267375329424
csrrs x17, dpc, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rtz
csrrs x14, fflags, x0
fmsub.d f17, f20, f20, f15, rtz
csrrs x16, fflags, x0
li x9, 2415919066
fsw f13, 3(x9)
csrrs x15, fflags, x0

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