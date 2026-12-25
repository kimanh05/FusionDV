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
li x13, 0x257efe992715adf4
li x14, 0x9e92bf8f95511ea8
li x15, 0x5f48d4d120f2f643
li x16, 0x6064fb211cf9444c
li x17, 0xbdeafc38582a4e8a
li x18, 0xbe43c46420096d39
li x19, 0xb4e8451ce487a0c0
li x20, 0x23802aef84f84a93
li x8, 0x1ee27115f0df20eb
fmv.d.x f13, x8
li x8, 0x8d51427f9c4725b8
fmv.d.x f14, x8
li x8, 0xcc64b6f5fad953de
fmv.d.x f15, x8
li x8, 0xf171834a0b1a3695
fmv.d.x f16, x8
li x8, 0x125525f540277f42
fmv.d.x f17, x8
li x8, 0x475fc1d7350ab66a
fmv.d.x f18, x8
li x8, 0x97e44a62f3f7f4b1
fmv.d.x f19, x8
li x8, 0x4909b184a4c5f7dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc7e17bfbc33719d
sd x10, 0(x9)
li x10, 0x2b3268ac69077a8c
sd x10, 8(x9)
li x10, 0x4f4249caf2867642
sd x10, 16(x9)
li x10, 0xedb7d5a8b08059de
sd x10, 24(x9)
li x10, 0xb8873700844b96f6
sd x10, 32(x9)
li x10, 0x40f1ecf68e24f8a3
sd x10, 40(x9)
li x10, 0x2e096e04bf00796e
sd x10, 48(x9)
li x10, 0x256ac98f1516bdcc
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
li x12, 2415919048
sd x20, 3(x12)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x13, x17, 31
fmul.d f15, f17, f15, rtz
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919053
sh x17, 3(x8)
fsub.s f20, f13, f18, dyn
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 35
and x18, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f20, f14
csrrs x16, fflags, x0
fsub.d f17, f15, f14, rne
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x14, 1538
fence.i
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x19
remuw x19, x16, x17
slliw x20, x17, 6
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
li x10, 2415919050
c.lw x15, 4(x10)
fence.i
remw x13, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f15, 1.5
csrrs x16, fflags, x0
c.mv x16, x13
fence.i
fcvt.w.s x17, f20, rne
csrrs x19, fflags, x0
fmv.x.d x16, f19
csrrs x17, fflags, x0
or x15, x13, x17
fsqrt.s f19, f20, rne
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
flt.d x17, f15, f15
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x17
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 15(x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
fmsub.s f19, f14, f17, f19, rup
csrrs x15, fflags, x0
li x2, 2415919049
c.sdsp x17, 8(sp)
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fclass.s x17, f20
csrrs x18, fflags, x0
fmin.s f14, f18, f16
csrrs x19, fflags, x0
c.addi16sp sp, 16
fltq.d x16, f15, f17
csrrs x14, fflags, x0
remw x20, x20, x15
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x20, x18
fcvt.s.wu f19, x20, rdn
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x13, fflags, x0
fleq.s x13, f13, f14
csrrs x20, fflags, x0
fmaxm.d f20, f18, f17
csrrs x15, fflags, x0
fence.tso
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x17
fcvt.s.w f18, x17, rmm
csrrs x15, fflags, x0
divuw x18, x20, x20
fcvt.d.wu f16, x15
csrrs x16, fflags, x0
fence.i
li x13, 14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, fflags, x13
li x12, 2415919041
c.ld x14, 16(x12)
csrrsi x13, time, 6
fli.d f18, 0x1.0p-8
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x18, x18
fcvt.d.l f17, x20, rne
csrrs x17, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 1(x9)
li x9, 2415919066
flw f16, 2(x9)
csrrs x16, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x20
froundnx.d f13, f18, rne
csrrs x15, fflags, x0
fround.d f18, f15, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x13, time, 27
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence.i
fnmadd.s f18, f20, f13, f18, dyn
csrrs x13, fflags, x0
li x16, 5781677647579896716
csrrc x16, dpc, x16
srai x18, x20, 11
fcvt.w.s x19, f17, rtz
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand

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