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
li x13, 0x98ec076852b2038d
li x14, 0xc639b0a0c878f3cc
li x15, 0x187275763cb8745f
li x16, 0x50e88974ea449b81
li x17, 0xdbf9fd389454c0b4
li x18, 0xced02a812c50d60e
li x19, 0x3e033386cc977246
li x20, 0x7e58fffc79690ec2
li x8, 0xbd35b0ea88c2be8f
fmv.d.x f13, x8
li x8, 0x9b79b53213a6f664
fmv.d.x f14, x8
li x8, 0x8b4bd60289bc11c7
fmv.d.x f15, x8
li x8, 0x2705043c3dc8386c
fmv.d.x f16, x8
li x8, 0xad89aa1b0e379f2c
fmv.d.x f17, x8
li x8, 0xb9889970820fa9cd
fmv.d.x f18, x8
li x8, 0x11e63b8c92cd0ccb
fmv.d.x f19, x8
li x8, 0x196ba473f36a0eda
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdc8ffaa5ca0ebb30
sd x10, 0(x9)
li x10, 0x9bd2b025f579a062
sd x10, 8(x9)
li x10, 0xb4836c2ac280166a
sd x10, 16(x9)
li x10, 0x533a99cd48882c06
sd x10, 24(x9)
li x10, 0xb08ea6f3311dc318
sd x10, 32(x9)
li x10, 0x383f68eda9a34222
sd x10, 40(x9)
li x10, 0xd43d6d30b4a0fa3b
sd x10, 48(x9)
li x10, 0x42d6061c16f556d2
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
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x20, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x17, x17
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x17, instret, 17
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, dyn
csrrs x18, fflags, x0
fence.i
li x12, 2415919043
lbu x19, 10(x12)
fence.i
fminm.s f19, f17, f20
csrrs x20, fflags, x0
fmaxm.s f20, f15, f20
csrrs x14, fflags, x0
mulw x13, x18, x16
c.add x16, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 7
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x17, x17, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x16, x17, x17
li x2, 2415919061
c.ldsp x20, 16(sp)
fmin.d f16, f16, f15
csrrs x18, fflags, x0
c.add x17, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -1487
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
flt.s x16, f20, f14
csrrs x20, fflags, x0
csrrsi x14, dpc, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
fsgnj.s f16, f18, f14
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fnmadd.s f18, f17, f18, f17, rup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rmm
csrrs x20, fflags, x0
divu x13, x13, x18
fcvt.lu.d x16, f19, rne
csrrs x20, fflags, x0
sra x15, x13, x15
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1658518247 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3387462091 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 1645
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
slti x14, x17, 1502
divu x13, x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x18
mulhsu x19, x20, x20
feq.d x13, f17, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919046
lh x19, 0(x9)
mulw x16, x19, x17
fence.i
mulh x15, x18, x19
fcvt.s.l f17, x18, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8720685919543432060 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1140923092
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, dcsr, x19
fdiv.s f16, f13, f17, dyn
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.lui x16, 0x6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x17, f20, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f17, f20, f19, f15, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -10
fround.d f15, f14, dyn
csrrs x15, fflags, x0
mul x17, x15, x14
fadd.d f18, f16, f19, rdn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 74002524 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4178372506 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x17, 0xfffe5
divw x20, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f14, f19, f18
csrrs x19, fflags, x0
li x2, 2415919041
c.sdsp x16, 8(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x17, 19
li x9, 2415919060
c.sw x13, 0(x9)
fsgnjn.d f14, f18, f18
csrrs x15, fflags, x0
fence.i
fcvt.wu.s x14, f14, rmm
csrrs x13, fflags, x0
fence.i
fence.i
fle.d x18, f16, f19
csrrs x17, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x18, x18, x13
fltq.d x16, f16, f17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x17, dcsr, 25
fmv.x.w x15, f20
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919066
sh x14, 16(x12)
fleq.d x18, f16, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x18, x18
fadd.s f18, f17, f20, rup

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