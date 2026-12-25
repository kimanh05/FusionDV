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
li x13, 0xedfe835f03219e84
li x14, 0xa6fc3beea8cbd97d
li x15, 0xdccd9473dd0a4cad
li x16, 0x6034023eacc59f64
li x17, 0xb7849e2c0c11905
li x18, 0x66329b46f7d01762
li x19, 0x4ca8474eda59177f
li x20, 0x26507eee35397233
li x8, 0xac30e20258db596a
fmv.d.x f13, x8
li x8, 0xa013c7a8a73b3993
fmv.d.x f14, x8
li x8, 0xb807cd1d00a71d3c
fmv.d.x f15, x8
li x8, 0x48c1165f28968bb5
fmv.d.x f16, x8
li x8, 0x924295fb996901a6
fmv.d.x f17, x8
li x8, 0xcbb3c6063e3abab6
fmv.d.x f18, x8
li x8, 0xd54dbc2c1ae7b22c
fmv.d.x f19, x8
li x8, 0xc81f9e75381eac09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd2a9e9130eea7135
sd x10, 0(x9)
li x10, 0x177544ef903420ef
sd x10, 8(x9)
li x10, 0xd07e76fd1b73b6dd
sd x10, 16(x9)
li x10, 0xa30a39c1d1478639
sd x10, 24(x9)
li x10, 0xee557ea3b8005aaa
sd x10, 32(x9)
li x10, 0x11f0f086667aa648
sd x10, 40(x9)
li x10, 0xffedfe4b65df87db
sd x10, 48(x9)
li x10, 0x9fb14943cfb550c4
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
fmaxm.s f19, f16, f20
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x19
c.lui x19, 0xfffed
feq.d x13, f18, f19
csrrs x14, fflags, x0
fence.i
li x13, 0
csrrc x15, frm, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 16(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
and x20, x20, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addiw x19, 19
fnmsub.d f16, f15, f20, f17, rtz
csrrs x13, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 8(x8)
csrrs x20, fflags, x0
froundnx.s f13, f14, dyn
csrrs x17, fflags, x0
sll x13, x18, x13
fadd.d f18, f16, f18, rtz
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -25
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x17, 1768
fli.d f15, 0x1.0p-7
csrrs x18, fflags, x0
remu x18, x18, x14
lui x14, 708608
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2297538162 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2646405291 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x19, f19, dyn
csrrs x13, fflags, x0
fence.i
fcvt.s.lu f15, x15, rmm
csrrs x17, fflags, x0
li x16, 158
csrrc x14, fcsr, x16
c.lui x14, 0x18
fle.d x15, f14, f19
csrrs x19, fflags, x0
li x8, 2415919062
c.sd x13, 16(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, -19
li x19, 8640858568882099281
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x19, cycle, x19
csrrci x17, mtval2, 29
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x20
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x14, 1033
c.ebreak
divw x17, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f15, f13, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 781604992 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1965370328 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
li x20, 1117445854949328611
csrrw x18, time, x20
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x11)
fsub.s f19, f16, f20, rtz
csrrs x15, fflags, x0
mulw x20, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f14, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f19, f13, f20, f20, dyn
csrrs x16, fflags, x0
csrrsi x18, dcsr, 6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f13, f13, f13
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
mulw x17, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x13, f19
csrrs x18, fflags, x0
li x2, 2415919051
c.swsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x18, f20, f15
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x16, x15, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f16, f19, f17
csrrs x20, fflags, x0
fmax.d f16, f19, f16
csrrs x16, fflags, x0
mulhu x14, x16, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
c.nop
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x19
fence.i
fence.i
froundnx.s f14, f19, dyn
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup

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