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
li x13, 0x2a0ee9d720dd178b
li x14, 0xb4167d87830dfbf
li x15, 0xbbbd21e92e5411da
li x16, 0x370b5e3ab357ed8c
li x17, 0xb5ddf0fb1d9d45a0
li x18, 0xd1b21b94d867b9e6
li x19, 0x6c37d0623944bdb2
li x20, 0x3bed3c4e660d6133
li x8, 0xd657fd4732a5aa91
fmv.d.x f13, x8
li x8, 0x8a233463e151b976
fmv.d.x f14, x8
li x8, 0x4a92e715c1e0ba1a
fmv.d.x f15, x8
li x8, 0x93cb462b2aaefb10
fmv.d.x f16, x8
li x8, 0x5e42a3c1f28dc8bf
fmv.d.x f17, x8
li x8, 0x6986f5a5dd1911cc
fmv.d.x f18, x8
li x8, 0xdac69a7598b31a08
fmv.d.x f19, x8
li x8, 0x725cfaeda4aadf26
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb706b258f2d60873
sd x10, 0(x9)
li x10, 0x58968fd67e68a925
sd x10, 8(x9)
li x10, 0x556fc08e18be6a13
sd x10, 16(x9)
li x10, 0xba75d1c2583f2d91
sd x10, 24(x9)
li x10, 0x97a2d865631c2dc9
sd x10, 32(x9)
li x10, 0xcb3adf0c500ed413
sd x10, 40(x9)
li x10, 0x5b145f2bc030805f
sd x10, 48(x9)
li x10, 0x15d58f3773742c78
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
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x13
srlw x13, x15, x17
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, dyn
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, dyn
csrrs x13, fflags, x0
li x9, 2415919045
fld f13, 11(x9)
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x17, 52
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 8(x12)
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x17
fsgnjx.d f19, f13, f19
csrrs x19, fflags, x0
sra x19, x18, x19
remw x15, x18, x14
fence.i
c.and x15, x14
subw x18, x19, x16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x17
fmv.x.w x19, f15
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
fminm.s f17, f20, f18
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 14(x11)
fmsub.d f14, f13, f13, f17, rdn
csrrs x18, fflags, x0
mulhsu x19, x13, x20
c.andi x14, 29
div x17, x20, x19
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x20
c.addw x13, x14
lui x15, 995328
fence.i
fminm.s f13, f20, f13
csrrs x20, fflags, x0
li x15, -6990797751960281200
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, mtval2, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4767974188938430430 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5328975526158416026 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f18, f13, f16, rtz
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x18, x20, x13
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2658232857 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3336923170 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919053
c.swsp x15, 12(sp)
feq.d x20, f19, f13
csrrs x13, fflags, x0
fnmadd.d f17, f18, f19, f18, rne
csrrs x18, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x14
fle.s x19, f13, f18
csrrs x20, fflags, x0
fence.i
li x11, 2415919062
c.sd x14, 0(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x19, x18
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3033053496 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x19, 0x5
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 2(x11)
c.addw x15, x13
li x12, 2415919062
fsw f14, 0(x12)
csrrs x14, fflags, x0
fmv.d.x f19, x16
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x16, x18
sraw x19, x17, x18
c.addi x20, 2
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 25
froundnx.d f18, f18, rmm
csrrs x18, fflags, x0
flt.d x18, f15, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x19, 32
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x15, fflags, x0
fence.i
fltq.s x17, f16, f16
csrrs x13, fflags, x0
div x17, x19, x18
fence.i
slt x18, x20, x13
li x18, 1
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, frm, x18
fsqrt.d f19, f17, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f14, f18, f18, rtz
csrrs x19, fflags, x0
feq.s x16, f18, f15
csrrs x13, fflags, x0
li x2, 2415919036
c.lwsp x15, 16(sp)
li x10, 2415919060
c.sd x15, 8(x10)
fsub.d f14, f14, f20, dyn
csrrs x16, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -24
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f16, f15, f20
csrrs x15, fflags, x0
fadd.s f18, f17, f17, dyn
csrrs x16, fflags, x0
li x9, 2415919037
sd x16, 0(x9)
fminm.d f19, f17, f17
csrrs x16, fflags, x0
fli.s f15, 8.0
csrrs x16, fflags, x0
fdiv.s f15, f16, f13, rne
csrrs x18, fflags, x0
fleq.d x20, f16, f19
csrrs x17, fflags, x0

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