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
li x13, 0x2f9cd9f3b8ebbae6
li x14, 0x763d4ed1ff486bf
li x15, 0xa2b67fd8c736c38
li x16, 0xb8337542c813370
li x17, 0xcbe1f246b772a28d
li x18, 0xd0a073f4c113cca8
li x19, 0xe21fe21a5143b280
li x20, 0xd18210b1d90525c8
li x8, 0x19845bb6620bd871
fmv.d.x f13, x8
li x8, 0x9373df6d982951c5
fmv.d.x f14, x8
li x8, 0x4079c17e3029b428
fmv.d.x f15, x8
li x8, 0xc65228362d44a76
fmv.d.x f16, x8
li x8, 0x26aca474f58ec02e
fmv.d.x f17, x8
li x8, 0x896e007771a6bf82
fmv.d.x f18, x8
li x8, 0x3d683571d946bd6c
fmv.d.x f19, x8
li x8, 0xd95a2fbdecaba62b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfe5d35c778a42ce5
sd x10, 0(x9)
li x10, 0x9828bd51f811438e
sd x10, 8(x9)
li x10, 0x916afe55345a46c3
sd x10, 16(x9)
li x10, 0x7a3e94d3550efde6
sd x10, 24(x9)
li x10, 0xbd3cc2c43f6f1239
sd x10, 32(x9)
li x10, 0xb1e2f58bbda18283
sd x10, 40(x9)
li x10, 0xb43a5972803713c
sd x10, 48(x9)
li x10, 0x44683cd8083a3985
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f16, f16, f17, rdn
csrrs x20, fflags, x0
fmul.s f14, f19, f17, dyn
csrrs x16, fflags, x0
fnmadd.d f19, f20, f17, f13, dyn
csrrs x15, fflags, x0
ori x13, x13, 1392
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fsub.d f18, f15, f15, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x18
fsgnjn.s f15, f13, f17
csrrs x13, fflags, x0
c.lui x17, 0x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x17, -30
li x8, 2415919061
c.sw x14, 0(x8)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrwi x13, mcause, 25
remuw x19, x14, x16
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x17, x20
fcvt.d.lu f20, x16, rtz
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x14
fence.tso
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x19, f14, rtz
csrrs x15, fflags, x0
sraw x16, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x16, 12288
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x15
c.add x15, x19
fence.i
fence.i
mulh x13, x17, x15
mul x14, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -9
mulh x17, x19, x13
fence.i
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 4(x11)
csrrs x14, fflags, x0
fli.d f16, 1.25
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 19
li x9, 2415919064
sd x15, 14(x9)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 5(x11)
fence.i
divuw x18, x17, x20
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 16(x8)
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x19
fence.i
li x9, 2415919063
fsd f18, 5(x9)
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fround.s f18, f18, rup
csrrs x15, fflags, x0
c.li x17, -3
csrrwi x19, mtval, 20
fleq.d x19, f16, f14
csrrs x19, fflags, x0
fsgnjn.s f20, f15, f14
csrrs x14, fflags, x0
fle.d x15, f19, f14
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 3(x9)
csrrs x14, fflags, x0
fltq.d x17, f16, f16
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
fence.i
fround.d f16, f18, rup
csrrs x20, fflags, x0
fleq.s x17, f13, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f14, f16, f18, f15, rmm
csrrs x18, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x13
fleq.d x20, f19, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2201480731 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fminm.s f15, f17, f20
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x16, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8727442142180277873 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3922204991282425411 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 7(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 997363010 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2715935123 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f16, f20, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1656742912 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 255561428 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033
c.swsp x19, 0(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fence.i
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 15(x8)
fcvt.d.lu f14, x14, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2493364061229576526 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2508793295194212211 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup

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